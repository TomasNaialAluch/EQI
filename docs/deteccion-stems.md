# Algoritmo de Detección Automática de Stems

## Objetivo

Identificar automáticamente el tipo de stem (Drums, Synths, Piano, Lead, Bassline, Fx, Vocal) mediante análisis espectral y temporal del audio.

## Tipos de Stems a Detectar

1. **Drums**: Percusión (kick, snare, hi-hats, etc.)
2. **Synths**: Sintetizadores (pads, leads sintéticos, etc.)
3. **Piano**: Piano acústico o eléctrico
4. **Lead**: Melodías principales (puede ser synth o instrumento)
5. **Bassline**: Líneas de bajo (sintético o acústico)
6. **Fx**: Efectos, risers, impacts, atmosferas
7. **Vocal**: Voces (lead vocals, ad-libs, etc.)

## Características para Detección

### 1. Análisis Espectral

**Distribución de Energía por Bandas:**

```
Sub-Bass (20-60 Hz):
  - Bassline: Muy alta (> 40% de energía total)
  - Drums: Alta (kick fundamental)
  - Otros: Baja

Bass (60-200 Hz):
  - Bassline: Muy alta
  - Drums: Alta (kick body)
  - Piano: Media
  - Otros: Baja

Low-Mids (200-500 Hz):
  - Piano: Alta
  - Synths: Media
  - Drums: Media (snare body)
  - Vocal: Media

Mids (500-2000 Hz):
  - Vocal: Muy alta
  - Piano: Alta
  - Lead: Alta
  - Synths: Media-Alta

High-Mids (2-8 kHz):
  - Vocal: Muy alta
  - Lead: Alta
  - Drums: Alta (snare snap, hi-hats)
  - Fx: Variable

Highs (8-20 kHz):
  - Fx: Muy alta (risers, impacts)
  - Drums: Alta (hi-hats, cymbals)
  - Synths: Media-Alta
  - Otros: Variable
```

### 2. Análisis Temporal

**Características Temporales:**

**Drums:**
- Contenido muy percusivo
- Ataques rápidos (< 10ms)
- Decaimiento rápido
- Patrones rítmicos repetitivos
- Crest factor alto

**Bassline:**
- Contenido sostenido
- Envolvente más lenta
- Menos percusivo
- Frecuencias muy bajas presentes

**Vocal:**
- Contenido melódico
- Formantes característicos (200-2kHz)
- Dinámica variable
- Menos percusivo que drums

**Piano:**
- Ataques percusivos pero sostenidos
- Contenido armónico rico
- Rango amplio de frecuencias
- Decaimiento natural

**Synths:**
- Contenido sintético (menos natural)
- Puede ser percusivo o sostenido
- Armónicos más limpios
- Rango variable

**Lead:**
- Melodía principal
- Puede ser synth o instrumento
- Generalmente en mids-highs
- Menos percusivo que drums

**Fx:**
- Contenido muy variable
- Puede tener risers (sweeps de frecuencia)
- Impacts (transientes muy cortos)
- Atmosferas (contenido sostenido amplio)

### 3. Métricas Calculadas

**Crest Factor:**
- Ratio pico/RMS
- Alto = contenido percusivo (Drums, Fx)
- Bajo = contenido sostenido (Bassline, Synths)

**Spectral Centroid:**
- Centro de gravedad espectral
- Alto = contenido brillante (Fx, Hi-hats)
- Medio = balance (Piano, Synths)
- Bajo = contenido oscuro (Bassline)

**Spectral Rolloff:**
- Frecuencia donde se acumula 85% de energía
- Alto = contenido de alta frecuencia (Fx, Drums)
- Bajo = contenido de baja frecuencia (Bassline)

**Zero Crossing Rate:**
- Frecuencia de cruces por cero
- Alto = contenido ruidoso o percusivo
- Bajo = contenido tonal

**Harmonic-to-Noise Ratio:**
- Ratio contenido armónico vs ruido
- Alto = contenido tonal (Piano, Vocal, Lead)
- Bajo = contenido percusivo o ruidoso (Drums, Fx)

## Algoritmo de Clasificación

### Fase 1: Extracción de Características (5-10 segundos)

```python
def extraer_caracteristicas(audio, sample_rate):
    """
    Extrae características para clasificación
    
    Returns:
        features: Diccionario con características
    """
    # 1. Análisis espectral
    espectro = calcular_espectro_promedio(audio, sample_rate)
    
    # 2. Distribución de energía por bandas
    energia_sub_bass = calcular_energia(espectro, 20, 60)
    energia_bass = calcular_energia(espectro, 60, 200)
    energia_low_mids = calcular_energia(espectro, 200, 500)
    energia_mids = calcular_energia(espectro, 500, 2000)
    energia_high_mids = calcular_energia(espectro, 2000, 8000)
    energia_highs = calcular_energia(espectro, 8000, 20000)
    
    # 3. Análisis temporal
    envolvente = calcular_envolvente(audio)
    ataques = detectar_ataques(audio, threshold=0.3)
    
    # 4. Métricas
    crest_factor = calcular_crest_factor(audio)
    spectral_centroid = calcular_spectral_centroid(espectro)
    spectral_rolloff = calcular_spectral_rolloff(espectro)
    zcr = calcular_zero_crossing_rate(audio)
    hnr = calcular_harmonic_noise_ratio(audio)
    
    # 5. Detección de formantes (para vocal)
    formantes = detectar_formantes(audio, sample_rate)
    
    return {
        'energia_bandas': {
            'sub_bass': energia_sub_bass,
            'bass': energia_bass,
            'low_mids': energia_low_mids,
            'mids': energia_mids,
            'high_mids': energia_high_mids,
            'highs': energia_highs
        },
        'temporal': {
            'crest_factor': crest_factor,
            'num_ataques': len(ataques),
            'attack_rate': len(ataques) / len(audio) * sample_rate
        },
        'espectral': {
            'centroid': spectral_centroid,
            'rolloff': spectral_rolloff,
            'zcr': zcr,
            'hnr': hnr
        },
        'formantes': formantes
    }
```

### Fase 2: Clasificación por Reglas

```python
def clasificar_stem(features):
    """
    Clasifica stem usando reglas de decisión
    
    Returns:
        tipo: String con tipo detectado
        confianza: Float 0-1
    """
    scores = {
        'Drums': 0.0,
        'Bassline': 0.0,
        'Vocal': 0.0,
        'Piano': 0.0,
        'Synths': 0.0,
        'Lead': 0.0,
        'Fx': 0.0
    }
    
    # Reglas para Bassline
    if features['energia_bandas']['sub_bass'] > 0.4:
        scores['Bassline'] += 0.4
    if features['energia_bandas']['bass'] > 0.3:
        scores['Bassline'] += 0.3
    if features['temporal']['crest_factor'] < 3.0:
        scores['Bassline'] += 0.2
    if features['espectral']['centroid'] < 500:
        scores['Bassline'] += 0.1
    
    # Reglas para Drums
    if features['temporal']['crest_factor'] > 5.0:
        scores['Drums'] += 0.3
    if features['temporal']['attack_rate'] > 2.0:
        scores['Drums'] += 0.3
    if features['energia_bandas']['high_mids'] > 0.2:
        scores['Drums'] += 0.2
    if features['espectral']['zcr'] > 0.1:
        scores['Drums'] += 0.2
    
    # Reglas para Vocal
    if features['formantes'] and len(features['formantes']) > 0:
        scores['Vocal'] += 0.4
    if 0.2 < features['energia_bandas']['mids'] < 0.5:
        scores['Vocal'] += 0.3
    if features['espectral']['hnr'] > 10:
        scores['Vocal'] += 0.2
    if 1000 < features['espectral']['centroid'] < 3000:
        scores['Vocal'] += 0.1
    
    # Reglas para Piano
    if 0.15 < features['energia_bandas']['low_mids'] < 0.3:
        scores['Piano'] += 0.3
    if features['temporal']['crest_factor'] > 4.0:
        scores['Piano'] += 0.2
    if features['espectral']['hnr'] > 8:
        scores['Piano'] += 0.3
    if 500 < features['espectral']['centroid'] < 2000:
        scores['Piano'] += 0.2
    
    # Reglas para Synths
    if features['espectral']['hnr'] > 5:
        scores['Synths'] += 0.3
    if features['energia_bandas']['mids'] > 0.2:
        scores['Synths'] += 0.2
    if 500 < features['espectral']['centroid'] < 4000:
        scores['Synths'] += 0.2
    # Si no es claramente otro tipo
    if max(scores.values()) < 0.5:
        scores['Synths'] += 0.3
    
    # Reglas para Lead
    if features['energia_bandas']['high_mids'] > 0.25:
        scores['Lead'] += 0.3
    if features['espectral']['centroid'] > 1500:
        scores['Lead'] += 0.3
    if features['espectral']['hnr'] > 6:
        scores['Lead'] += 0.2
    if features['temporal']['crest_factor'] < 4.0:
        scores['Lead'] += 0.2
    
    # Reglas para Fx
    if features['energia_bandas']['highs'] > 0.3:
        scores['Fx'] += 0.3
    if features['temporal']['attack_rate'] < 0.5:
        scores['Fx'] += 0.2
    if features['espectral']['centroid'] > 5000:
        scores['Fx'] += 0.3
    if features['espectral']['zcr'] > 0.15:
        scores['Fx'] += 0.2
    
    # Encontrar tipo con mayor score
    tipo = max(scores, key=scores.get)
    confianza = scores[tipo]
    
    # Si confianza es muy baja, usar "Synths" como default
    if confianza < 0.3:
        tipo = 'Synths'
        confianza = 0.5
    
    return tipo, confianza
```

## Implementación en Max for Live

### Objetos Necesarios

**Análisis:**
- `fft~`: Análisis espectral
- `cartopol~`: Conversión a magnitud/fase
- `env~`: Envolvente temporal
- `peakamp~`: Detección de picos

**Cálculo:**
- `expr`: Expresiones matemáticas
- `js`: JavaScript para algoritmos complejos
- `jit.matrix`: Almacenamiento de datos

**Detección:**
- `bonk~`: Detección de transientes (opcional)
- `fiddle~`: Análisis de pitch (para vocal/piano)

### Estructura del Patch

```
[plugin~] → [fft~ 4096] → [cartopol~] → [extraer características]
                ↓
        [análisis temporal]
                ↓
        [calcular métricas]
                ↓
        [clasificar]
                ↓
        [display tipo + confianza]
```

## Refinamiento y Mejora

### Aprendizaje con Ejemplos

- Recolectar ejemplos de cada tipo
- Ajustar umbrales y pesos
- Validar con música real

### Machine Learning (Futuro)

- Entrenar modelo de clasificación
- Usar características extraídas como features
- Mejorar precisión con más datos

### Feedback del Usuario

- Permitir corrección manual
- Aprender de correcciones
- Mejorar algoritmo con el tiempo

## Próximos Pasos

1. ✅ Diseñar algoritmo de clasificación
2. ⏳ Implementar extracción de características básica
3. ⏳ Implementar clasificación por reglas
4. ⏳ Probar con ejemplos reales
5. ⏳ Ajustar umbrales y pesos
6. ⏳ Agregar detección de formantes (vocal)
7. ⏳ Integrar con comunicación Master
8. ⏳ Validar con música electrónica variada

---

**Nota**: Este algoritmo es una primera aproximación. Se puede refinar con más análisis y datos reales.

