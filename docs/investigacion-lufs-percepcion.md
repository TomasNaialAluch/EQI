# Investigación: LUFS y Percepción de Volumen

## 1. Estándar LUFS de Spotify ✅ CONFIRMADO

### Estándar Actual
- **Target LUFS**: **-14 dB LUFS** (confirmado oficialmente por Spotify)
- **Norma**: ITU-R BS.1770-4
- **True Peak máximo**: **-1 dB TP** (recomendado para evitar distorsión en transcodificación)

### Comportamiento de Spotify
- Si una canción supera -14 LUFS → Spotify la reduce automáticamente
- Si una canción está por debajo → Spotify intenta aumentarla (sin distorsión)
- **Nota importante**: El reproductor web y algunos dispositivos de terceros NO usan esta normalización

### Recomendaciones para EQI
- Target por defecto: **-14 LUFS**
- Rango configurable: -20 a -6 LUFS (para otras plataformas)
- Monitoreo de True Peak: mantener por debajo de -1 dB
- Visualización clara del target vs actual

### Referencias
- [Spotify Loudness Normalization](https://support.spotify.com/es-gl/artists/article/loudness-normalization/)

## 2. Percepción de Volumen Humano

### Características del Oído Humano

**Rango de Frecuencias:**
- Rango audible: **20 Hz - 20,000 Hz**
- Puede disminuir con la edad
- Mayor sensibilidad: **2,000 - 5,000 Hz** (rango del habla)
- Sensibilidad en rango del habla: **250 Hz - 6,000 Hz**

**Percepción No Lineal:**
- La percepción de volumen NO es lineal
- Depende de frecuencia E intensidad
- Sonidos en 3-4 kHz se perciben más fuertes que otros de igual intensidad
- Frecuencias muy bajas (< 100 Hz) y muy altas (> 15 kHz) requieren más energía para percibirse igual

### Curvas de Igual Sonoridad (Fletcher-Munson)

**Concepto:**
- Curvas que muestran cómo el oído percibe diferentes frecuencias
- A diferentes niveles de presión sonora (SPL), la percepción cambia
- A niveles bajos: menos sensibles a bajos y agudos
- A niveles altos: percepción más uniforme

**Aplicación para EQI:**
- Usar curvas de ponderación para ajustar mediciones
- Considerar sensibilidad del oído al calcular percepción de volumen
- Aplicar pesos diferentes según frecuencia al medir "percepción de volumen"

### Algoritmos de Percepción de Volumen

#### 1. Curvas de Fletcher-Munson (Equal Loudness Contours)
- Modelo clásico de percepción auditiva
- Curvas ISO 226:2003 (actualización moderna)
- Útil para entender sensibilidad relativa

#### 2. Modelo de Zwicker (Loudness Model)
- Modelo más complejo y preciso
- Considera enmascaramiento y características psicoacústicas
- Usado en mediciones de sonoridad avanzadas

#### 3. Modelo de Moore (Glasberg & Moore)
- Modelo de percepción de sonoridad
- Considera características del oído interno
- Usado en audífonos y procesamiento auditivo

### Implementación Propuesta para EQI

**Métrica de Percepción de Volumen (PL - Perceived Loudness):**

```python
# Pseudocódigo conceptual
def calcular_percepcion_volumen(espectro, nivel_spl):
    """
    Calcula percepción de volumen considerando sensibilidad del oído
    
    Args:
        espectro: Array de energía por bandas de frecuencia
        nivel_spl: Nivel de presión sonora estimado
    
    Returns:
        perceived_loudness: Valor de percepción de volumen (0-100)
    """
    # 1. Obtener curvas de igual sonoridad para nivel SPL dado
    equal_loudness_weights = obtener_curvas_fletcher_munson(nivel_spl)
    
    # 2. Aplicar pesos según sensibilidad del oído
    energia_ponderada = []
    for banda, energia in enumerate(espectro):
        frecuencia = obtener_frecuencia_banda(banda)
        peso = equal_loudness_weights[frecuencia]
        energia_ponderada.append(energia * peso)
    
    # 3. Considerar rango de mayor sensibilidad (2-5 kHz)
    rango_sensible = extraer_rango(espectro, 2000, 5000)
    boost_sensible = sum(rango_sensible) * 1.2  # 20% más peso
    
    # 4. Calcular percepción total
    energia_total = sum(energia_ponderada)
    percepcion = normalizar(energia_total + boost_sensible)
    
    return percepcion
```

**Factores a Considerar:**

1. **Distribución Espectral:**
   - Más energía en frecuencias sensibles (2-5 kHz) = más percepción de volumen
   - Acumulación en bajos puede reducir percepción si no hay balance

2. **Contenido Dinámico:**
   - Micro-dinámica afecta percepción de "punch"
   - Macro-dinámica afecta percepción de "presencia"

3. **Contenido Armónico:**
   - Sonidos con contenido armónico rico pueden percibirse más fuertes
   - Ruido puede percibirse diferente que tonos puros

### Métricas Propuestas para EQI

#### 1. Perceived Loudness Score (PLS)
- Rango: 0-100
- Considera curvas de igual sonoridad
- Ponderación por sensibilidad del oído
- Comparación relativa entre versiones

#### 2. Spectral Balance Score (SBS)
- Mide distribución de energía espectral
- Identifica acumulaciones problemáticas
- Score: 0-100 (100 = balance perfecto)

#### 3. Clarity Index (CI)
- Mide separación entre componentes espectrales
- Valores altos = más claridad
- Relacionado con reducción de mudding

### Comparación LUFS vs Percepción

**LUFS:**
- Mide nivel objetivo objetivo
- Estándar de industria
- No considera percepción subjetiva

**Percepción de Volumen:**
- Considera cómo el oído humano percibe
- Dos señales con mismo LUFS pueden percibirse diferente
- Depende de distribución espectral

**Objetivo de EQI:**
- Mantener target LUFS (-14 LUFS)
- Maximizar percepción de volumen dentro de ese LUFS
- Optimizar distribución espectral para mejor percepción

## 3. Implementación en Max for Live

### Objetos Necesarios

**Análisis:**
- `fft~`: Análisis espectral
- `cartopol~`: Conversión a magnitud/fase
- `live.analysis~`: Análisis avanzado (si disponible)

**Cálculo:**
- `expr`: Expresiones matemáticas para ponderación
- `jit.matrix`: Para almacenar curvas de referencia
- `js`: JavaScript para cálculos complejos

**Visualización:**
- `live.dial`: Controles
- `live.number`: Display de valores
- `jit.gl.gridshape`: Visualización espectral (opcional)

### Estructura Propuesta

```
[plugin~] → [fft~ 4096] → [cartopol~] → [análisis percepción]
                                              ↓
                                    [ponderación Fletcher-Munson]
                                              ↓
                                    [cálculo PLS]
                                              ↓
                                    [display + comparación]
```

## Referencias

- Spotify Loudness Normalization: https://support.spotify.com/es-gl/artists/article/loudness-normalization/
- ITU-R BS.1770-4: Estándar de medición de sonoridad
- ISO 226:2003: Curvas de igual sonoridad
- Psicoacústica: https://es.wikipedia.org/wiki/Psicoac%C3%BAstica

---

**Nota**: Esta investigación forma la base para implementar medición de percepción de volumen en EQI.

