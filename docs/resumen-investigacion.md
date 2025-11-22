# Resumen de Investigación - EQI

## ✅ Completado

### 1. Estándar LUFS de Spotify - CONFIRMADO

- **Target**: **-14 dB LUFS** (oficial de Spotify)
- **True Peak máximo**: **-1 dB TP**
- **Norma**: ITU-R BS.1770-4
- **Documentación**: `docs/investigacion-lufs-percepcion.md`

### 2. Percepción de Volumen Humano - INVESTIGADO

- **Rango audible**: 20 Hz - 20,000 Hz
- **Mayor sensibilidad**: 2,000 - 5,000 Hz (rango del habla)
- **Curvas de igual sonoridad**: Fletcher-Munson (ISO 226:2003)
- **Algoritmos**: Zwicker, Moore para modelos avanzados
- **Implementación propuesta**: Métrica PLS (Perceived Loudness Score)
- **Documentación**: `docs/investigacion-lufs-percepcion.md`

### 3. Curva de Música Electrónica - DISEÑADA

- **Curva base**: Definida con valores por bandas de frecuencia
- **Características**:
  - Sub-bass: +3 dB (20-60 Hz)
  - Bass: +1-2 dB (60-200 Hz)
  - Low-mids: -0.5 dB (200-500 Hz) - reducir mudding
  - Mids: +1 dB (500-2kHz) - presencia
  - High-mids: +2 dB (2-8 kHz) - sensibilidad del oído
  - Highs: +0.5 dB (8-20 kHz) - aire
- **Variaciones por subgénero**: House, Techno, Trance, Dubstep
- **Documentación**: `docs/curva-musica-electronica.md`

### 4. Comunicación entre Instancias - DISEÑADA

- **Método**: Send/Receive de Max (recomendado)
- **Protocolo**: Master-Slave con registro automático
- **Formato de mensajes**: Pack/unpack con IDs únicos
- **Características**:
  - Registro automático de instancias
  - Envío periódico de datos (100ms)
  - Comandos del Master a Individuales
  - Sistema de heartbeat para detección de desconexión
- **Documentación**: `docs/comunicacion-instancias.md`

### 5. Detección de Stems - ALGORITMO DISEÑADO

- **Tipos detectables**: Drums, Synths, Piano, Lead, Bassline, Fx, Vocal
- **Método**: Análisis espectral + temporal + métricas
- **Características analizadas**:
  - Distribución de energía por bandas
  - Crest factor (percusivo vs sostenido)
  - Spectral centroid y rolloff
  - Zero crossing rate
  - Harmonic-to-noise ratio
  - Formantes (para vocal)
- **Clasificación**: Reglas de decisión con scores
- **Documentación**: `docs/deteccion-stems.md`

## 📋 Documentación Creada

1. **Especificaciones Técnicas**: `docs/especificaciones-tecnicas.md`
2. **Investigación LUFS y Percepción**: `docs/investigacion-lufs-percepcion.md`
3. **Curva Música Electrónica**: `docs/curva-musica-electronica.md`
4. **Comunicación Instancias**: `docs/comunicacion-instancias.md`
5. **Detección de Stems**: `docs/deteccion-stems.md`
6. **Análisis SmartEQ**: `docs/smarteq-sonible-analisis.md`
7. **Investigación EQ con IA**: `docs/ai-eq-curves-investigacion.md`

## 🎯 Próximos Pasos de Implementación

### Fase 1: Core Básico
- [ ] Implementar comunicación send/receive básica
- [ ] Sistema de registro de instancias
- [ ] Análisis espectral básico (FFT)
- [ ] Medición LUFS básica

### Fase 2: Detección y Visualización
- [ ] Extracción de características para detección
- [ ] Algoritmo de clasificación de stems
- [ ] Visualización espectral en Master
- [ ] Panel de instancias en Master

### Fase 3: Referencias y Comparación
- [ ] Generación de pink noise
- [ ] Carga de curva de música electrónica
- [ ] Sistema de importación de referencias
- [ ] Algoritmo de comparación y matching

### Fase 4: Optimización
- [ ] Medición de percepción de volumen (PLS)
- [ ] Detección de mudding
- [ ] Algoritmo de unmasking
- [ ] Optimización iterativa

## 📊 Métricas y Valores Confirmados

### LUFS
- **Spotify target**: -14 LUFS ✅
- **True Peak máximo**: -1 dB TP ✅
- **Rango configurable**: -20 a -6 LUFS

### Percepción de Volumen
- **Rango sensible**: 2-5 kHz (mayor sensibilidad)
- **Rango del habla**: 250 Hz - 6 kHz
- **Curvas de referencia**: Fletcher-Munson (ISO 226:2003)

### Curva Electrónica
- **Sub-bass boost**: +3 dB
- **Presence boost**: +2 dB (2-8 kHz)
- **Mudding reduction**: -0.5 dB (200-500 Hz)

## 🔧 Tecnologías y Métodos

### Max for Live
- `send`/`receive`: Comunicación entre instancias
- `fft~`: Análisis espectral
- `biquad~`: Filtros EQ
- `live.object`: Acceso a información de Live
- `js`: JavaScript para algoritmos complejos

### Algoritmos
- **LUFS**: ITU-R BS.1770-4
- **Percepción**: Curvas Fletcher-Munson + ponderación
- **Detección**: Reglas de decisión + características espectrales/temporales
- **Unmasking**: Redistribución espectral inteligente

## 📝 Notas Importantes

1. **Spotify LUFS**: Confirmado -14 LUFS, pero algunos dispositivos no normalizan
2. **Percepción**: No es lineal, depende de frecuencia e intensidad
3. **Detección**: Algoritmo inicial por reglas, puede mejorarse con ML
4. **Comunicación**: Send/receive es más simple que UDP para este caso
5. **Curva**: Propuesta inicial, puede refinarse con más análisis

---

**Estado**: Investigación completa. Listo para implementación.

