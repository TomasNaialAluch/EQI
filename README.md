# EQI - Sistema de Ecualización Inteligente Multi-Instancia

## Descripción

Sistema avanzado de ecualización inteligente para Max for Live que optimiza automáticamente la mezcla mediante análisis espectral, detección automática de stems, y optimización de percepción de volumen manteniendo estándares de LUFS.

**Componentes:**
- **EQI Individual**: Se coloca en cada grupo/stem, detecta automáticamente el tipo (Drums, Synths, Piano, Lead, Bassline, Fx, Vocal) y aplica procesamiento dinámico
- **EQI Master**: Se coloca en el master track, limita señal, analiza LUFS, detecta problemas de enmascaramiento (mudding), y coordina ajustes en todos los stems

## Concepto Principal

El sistema optimiza la percepción de volumen manteniendo el target de LUFS (ej: -14 LUFS estándar Spotify) mediante:

1. **Detección Automática**: Cada EQI identifica qué tipo de stem es durante la reproducción
2. **Análisis Master**: El EQI Master visualiza todos los stems, limita señal, mide LUFS y percepción de volumen
3. **Comparación con Referencias**: Compara con pink noise, curva de música electrónica, y curvas extraídas de canciones de referencia
4. **Detección de Mudding**: Identifica frecuencias que causan enmascaramiento y falta de claridad
5. **Unmasking Inteligente**: Redistribuye energía espectral (similar a SmartEQ4) para más "aire" y claridad
6. **Optimización Iterativa**: Maximiza percepción de volumen manteniendo target LUFS mediante ajustes continuos
7. **Ajustes en Stems**: Cada EQI individual puede comprimir, ajustar ganancia y aplicar EQ según comandos del Master

## Estructura del Proyecto

```
EQI/
├── max-for-live/
│   ├── EQI_Master.amxd              # Dispositivo para el master
│   ├── EQI_Individual.amxd          # Dispositivo para cada stem/grupo
│   └── patches/
│       ├── master_patch.maxpat       # Patch fuente del master
│       └── individual_patch.maxpat   # Patch fuente individual
├── docs/
│   ├── guia-uso.md                  # Guía de uso
│   ├── especificaciones-tecnicas.md  # Especificaciones detalladas
│   ├── smarteq-sonible-analisis.md   # Análisis de SmartEQ de Sonible
│   └── ai-eq-curves-investigacion.md  # Investigación sobre EQ con IA
└── README.md
```

## Instalación

1. Copia los archivos `.amxd` a tu carpeta de Max for Live devices
2. En Ableton Live, arrastra `EQI_Individual` a cada grupo/stem que quieras optimizar
3. Arrastra `EQI_Master` al master track
4. Inicia la reproducción - el sistema detectará automáticamente cada stem

## Uso

### Configuración Inicial

1. **Stems/Grupos**: 
   - Coloca `EQI_Individual` en cada stem/grupo (Drums, Synths, Piano, Lead, Bassline, Fx, Vocal)
   - El sistema detectará automáticamente el tipo durante la reproducción
   - Puedes forzar manualmente el tipo si es necesario

2. **Master Track**: 
   - Coloca `EQI_Master` en el master track
   - El limitador está integrado (puedes usar uno externo antes si prefieres)
   - Configura:
     - Target LUFS (default: -14 LUFS para Spotify)
     - Referencias activas (Pink Noise, Curva Electrónica, Canciones de referencia)
     - Agresividad de unmasking

### Funcionamiento Automático

1. **Detección (5-10 segundos)**:
   - Cada EQI Individual analiza su stem y detecta el tipo automáticamente
   - Se registra en el EQI Master con nombre del canal y visualización espectral

2. **Análisis Master**:
   - Limita señal a target LUFS (-14 LUFS)
   - Analiza curva espectral completa
   - Compara con referencias (pink noise, curva electrónica, canciones)
   - Mide percepción de volumen humano

3. **Detección de Mudding**:
   - Identifica frecuencias que causan enmascaramiento
   - Analiza contribución de cada stem a problemas espectrales
   - Visualiza espectro completo del master

4. **Optimización (Unmasking)**:
   - Redistribuye energía espectral inteligentemente
   - Envía ajustes a stems individuales (EQ, compresión, ganancia)
   - Maximiza percepción de volumen manteniendo target LUFS
   - Iteración continua hasta optimización

5. **Monitoreo Continuo**:
   - Ajustes finos en tiempo real durante reproducción
   - Mantenimiento de target LUFS
   - Optimización continua de percepción de volumen

## Características Principales

### EQI Master
- ✅ Limitador integrado con target LUFS configurable
- ✅ Visualización espectral en tiempo real de todos los stems
- ✅ Detección automática de instancias con nombre de canal
- ✅ Comparación con múltiples referencias (Pink Noise, Curva Electrónica, Canciones)
- ✅ Medición de percepción de volumen humano
- ✅ Detección de mudding (enmascaramiento espectral)
- ✅ Algoritmo de unmasking para más claridad y "aire"
- ✅ Optimización iterativa para máxima percepción de volumen

### EQI Individual
- ✅ Detección automática de tipo de stem (Drums, Synths, Piano, Lead, Bassline, Fx, Vocal)
- ✅ Procesamiento dinámico: EQ multibanda, compresión, ganancia
- ✅ Comunicación bidireccional con Master
- ✅ Visualización espectral individual
- ✅ Ajustes automáticos según comandos del Master

## Estado del Proyecto

### ✅ Investigación Completada

- **LUFS Spotify**: Confirmado -14 LUFS estándar ✅
- **Percepción de Volumen**: Algoritmos y métricas diseñados ✅
- **Curva Música Electrónica**: Diseñada con valores específicos ✅
- **Comunicación Instancias**: Protocolo completo diseñado ✅
- **Detección de Stems**: Algoritmo de clasificación diseñado ✅

### 📋 Próximos Pasos de Implementación

**Fase 1: Core Básico**
- [ ] Implementar comunicación send/receive básica
- [ ] Sistema de registro de instancias
- [ ] Análisis espectral básico (FFT)
- [ ] Medición LUFS básica

**Fase 2: Detección y Visualización**
- [ ] Extracción de características para detección
- [ ] Algoritmo de clasificación de stems
- [ ] Visualización espectral en Master
- [ ] Panel de instancias en Master

**Fase 3: Referencias y Comparación**
- [ ] Generación de pink noise
- [ ] Carga de curva de música electrónica
- [ ] Sistema de importación de referencias
- [ ] Algoritmo de comparación y matching

**Fase 4: Optimización**
- [ ] Medición de percepción de volumen (PLS)
- [ ] Detección de mudding
- [ ] Algoritmo de unmasking
- [ ] Optimización iterativa

## Notas Técnicas

- Comunicación entre instancias usando `send`/`receive` de Max
- Análisis espectral con FFT (4096 puntos mínimo)
- Cálculo de LUFS usando algoritmo ITU-R BS.1770-4
- EQ dinámico con filtros IIR (biquad~)
- Limitador integrado con lookahead opcional
- Detección de stems mediante análisis espectral y temporal
- Algoritmos psicoacústicos para percepción de volumen

## Documentación Adicional

### Especificaciones y Diseño
- **[Especificaciones Técnicas Detalladas](docs/especificaciones-tecnicas.md)**: Documento completo con todos los detalles técnicos
- **[Resumen de Investigación](docs/resumen-investigacion.md)**: Resumen ejecutivo de toda la investigación

### Investigaciones Específicas
- **[LUFS y Percepción de Volumen](docs/investigacion-lufs-percepcion.md)**: Estándares LUFS y algoritmos de percepción
- **[Curva de Música Electrónica](docs/curva-musica-electronica.md)**: Diseño de curva objetivo para música electrónica
- **[Comunicación entre Instancias](docs/comunicacion-instancias.md)**: Protocolo de comunicación Master-Slave
- **[Detección de Stems](docs/deteccion-stems.md)**: Algoritmo de clasificación automática

### Referencias
- **[Análisis SmartEQ](docs/smarteq-sonible-analisis.md)**: Referencia de SmartEQ de Sonible
- **[Investigación EQ con IA](docs/ai-eq-curves-investigacion.md)**: Investigación sobre técnicas de EQ asistido por IA

### Guías
- **[Guía de Uso](docs/guia-uso.md)**: Instrucciones paso a paso (pendiente actualización)

