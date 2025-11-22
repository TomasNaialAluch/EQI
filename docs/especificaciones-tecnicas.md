# Especificaciones Técnicas - EQI

## Visión General del Sistema

EQI es un sistema de ecualización inteligente multi-instancia para Max for Live que optimiza automáticamente la mezcla mediante análisis espectral, detección automática de stems, y optimización de percepción de volumen manteniendo estándares de LUFS.

## Arquitectura del Sistema

### Componentes Principales

1. **EQI Individual (Stem/Group)**
   - Se coloca en cada grupo o stem del proyecto
   - Detecta automáticamente el tipo de stem
   - Aplica procesamiento dinámico (EQ, compresión, ganancia)
   - Se comunica con el EQI Master

2. **EQI Master**
   - Se coloca en el master track
   - Limita la señal del master
   - Analiza LUFS y percepción de volumen
   - Detecta problemas de enmascaramiento (mudding)
   - Coordina ajustes en todos los EQI individuales
   - Visualiza espectros en tiempo real de cada instancia

## Funcionalidades Detalladas

### EQI Individual (Stem/Group)

#### 1. Detección Automática de Tipo de Stem

**Tipos detectados:**
- Drums
- Synths
- Piano
- Lead
- Bassline
- Fx
- Vocal

**Método de detección:**
- Análisis espectral en tiempo real durante reproducción
- Características analizadas:
  - Distribución de energía por bandas de frecuencia
  - Contenido percusivo vs sostenido
  - Contenido armónico vs ruido
  - Rango dinámico característico
  - Patrones temporales (ataque, sustain, release)

**Algoritmo propuesto:**
```
1. Capturar muestra de audio (ej: 5-10 segundos)
2. Análisis FFT para obtener espectro promedio
3. Análisis de envolvente temporal
4. Extracción de características:
   - Energía en sub-bass (20-60 Hz) → Bassline
   - Energía en kick range (60-100 Hz) → Drums
   - Contenido percusivo → Drums/Fx
   - Contenido armónico rico → Piano/Synths
   - Frecuencias vocales (200-2kHz) → Vocal
   - Contenido espectral amplio → Synths/Lead
5. Clasificación usando modelo de decisión o ML
6. Confirmación visual en interfaz
```

#### 2. Procesamiento Disponible

**Ecualización:**
- Múltiples bandas paramétricas (mínimo 8 bandas)
- Filtros: Low Shelf, High Shelf, Peak/Bell, Notch
- Control dinámico por banda
- Ajustes automáticos según comandos del Master

**Compresión:**
- Compresor multibanda opcional
- Parámetros controlables:
  - Threshold
  - Ratio
  - Attack
  - Release
  - Knee

**Ganancia:**
- Control de ganancia automático y manual
- Rango: -12 dB a +12 dB
- Ajuste fino en pasos de 0.1 dB

#### 3. Comunicación con Master

**Datos enviados al Master:**
- Tipo de stem detectado
- Nombre del canal/track en Ableton
- Espectro en tiempo real (para visualización)
- Nivel RMS actual
- Estado de procesamiento activo

**Datos recibidos del Master:**
- Comandos de ajuste EQ por banda
- Comandos de compresión
- Comandos de ganancia
- Prioridad de procesamiento

### EQI Master

#### 1. Visualización de Instancias

**Panel de Instancias:**
- Lista de todos los EQI individuales detectados
- Para cada instancia muestra:
  - Nombre del canal/track
  - Tipo de stem detectado
  - Visualización espectral en tiempo real (gráfico)
  - Indicador de nivel
  - Estado (activo/inactivo)

**Visualización Espectral:**
- Gráfico de espectro en tiempo real para cada instancia
- Formato: FFT con escala logarítmica
- Rango: 20 Hz - 20 kHz
- Actualización: mínimo 30 FPS
- Opciones de visualización:
  - Espectro individual por instancia
  - Espectro combinado (overlay)
  - Comparación antes/después

#### 2. Limitación y Análisis LUFS

**Limitador:**
- Limitador de pico integrado
- Posición: ANTES del análisis (limita entrada)
- Parámetros:
  - Ceiling: -0.3 dB (estándar)
  - Release: automático o manual
  - Lookahead: opcional

**Medición LUFS:**
- Algoritmo: ITU-R BS.1770-4
- Ventana de análisis: 400ms (estándar)
- Actualización: cada 100ms
- Display: valor numérico y gráfico histórico

**Target LUFS:**
- Valor objetivo: -14 LUFS (estándar Spotify)
- Configurable: -20 a -6 LUFS
- Modo automático: ajusta limitación para alcanzar target

#### 3. Comparación con Referencias

**Tipos de Referencias:**

1. **Pink Noise:**
   - Generación interna de pink noise
   - Análisis espectral del pink noise
   - Comparación de curva espectral actual vs pink noise
   - Identificación de desviaciones

2. **Curva de Música Electrónica:**
   - Curva predefinida diseñada específicamente
   - Basada en análisis de música electrónica profesional
   - Características:
     - Énfasis en sub-bass (20-60 Hz)
     - Presencia en mid-bass (60-200 Hz)
     - Claridad en mids (200-2kHz)
     - Aire en highs (8-20 kHz)
   - Configurable y ajustable

3. **Curvas de Canciones de Referencia:**
   - Importación de archivos de audio
   - Análisis automático de espectro promedio
   - Extracción de curva objetivo
   - Múltiples referencias simultáneas
   - Promedio o selección de referencia preferida

**Proceso de Comparación:**
```
1. Análisis de señal actual (después de limitación)
2. Extracción de curva espectral (promedio temporal)
3. Comparación con cada referencia:
   - Pink Noise → Identificar desviaciones de neutralidad
   - Curva Electrónica → Comparar con estándar del género
   - Referencias → Matching con sonidos deseados
4. Cálculo de diferencias por banda de frecuencia
5. Priorización de correcciones necesarias
```

#### 4. Medición de Percepción de Volumen Humano

**Concepto:**
- LUFS mide nivel objetivo, pero no percepción subjetiva
- Dos señales con mismo LUFS pueden sonar diferente en volumen percibido
- Factores que afectan percepción:
  - Distribución espectral (más energía en frecuencias sensibles = más volumen percibido)
  - Contenido dinámico
  - Contenido armónico vs ruido

**Métricas a Implementar:**

1. **Perceived Loudness (PL):**
   - Basado en modelo psicoacústico
   - Considera sensibilidad del oído humano por frecuencia
   - Usa curvas de igual sonoridad (Fletcher-Munson)
   - Cálculo aproximado:
     ```
     PL = Σ (energía_banda × peso_frecuencia × factor_psicoacústico)
     ```

2. **Spectral Balance Score:**
   - Mide distribución de energía espectral
   - Identifica acumulaciones problemáticas
   - Score: 0-100 (100 = balance perfecto)

3. **Dynamic Range Perception:**
   - Mide cómo se percibe el rango dinámico
   - Considera micro-dinámica y macro-dinámica
   - Relación con percepción de "punch" y "presencia"

**Objetivo:**
- Maximizar percepción de volumen manteniendo -14 LUFS
- Optimizar distribución espectral para mejor percepción
- Reducir "mudding" y aumentar claridad

#### 5. Detección de Mudding (Enmascaramiento)

**Problema:**
- Acumulación de energía en mismas frecuencias
- Múltiples stems compitiendo en mismo rango
- Resultado: sonido "muddy", falta de claridad, menos percepción de volumen

**Detección:**

1. **Análisis Espectral del Master:**
   - Gráfico de espectro completo del master
   - Identificación de picos excesivos
   - Detección de acumulaciones por banda

2. **Análisis de Contribución por Stem:**
   - Para cada banda problemática:
     - Identificar qué stems contribuyen más
     - Calcular porcentaje de contribución
     - Priorizar ajustes en stems principales

3. **Métricas de Mudding:**
   - **Spectral Clarity Index (SCI):**
     - Mide separación entre componentes espectrales
     - Valores bajos = más mudding
   - **Frequency Masking Score:**
     - Detecta solapamientos entre stems
     - Identifica frecuencias problemáticas

**Corrección (Unmasking):**
- Similar a SmartEQ4 unmask
- Redistribución espectral inteligente
- Ajustes sutiles en stems individuales
- Objetivo: más "aire" y claridad sin cambiar carácter

**Algoritmo de Unmasking:**
```
1. Identificar banda problemática (ej: 200-500 Hz)
2. Analizar contribución de cada stem
3. Para stems principales:
   - Reducir ligeramente banda problemática (-1 a -3 dB)
   - Realzar bandas complementarias (+0.5 a +1.5 dB)
   - Ajustar Q para transiciones suaves
4. Verificar mejora en percepción de volumen
5. Iterar hasta optimización
```

#### 6. Optimización Iterativa

**Proceso:**

1. **Fase Inicial:**
   - Limitar a target LUFS (-14 LUFS)
   - Medir percepción de volumen inicial
   - Identificar problemas de mudding

2. **Fase de Optimización:**
   - Aplicar ajustes de unmasking
   - Re-limitar si es necesario
   - Medir nueva percepción de volumen
   - Comparar con anterior

3. **Iteración:**
   - Continuar hasta:
     - Máxima percepción de volumen alcanzada
     - LUFS se mantiene en target
     - Mudding reducido significativamente
     - O límite de iteraciones alcanzado

4. **Feedback Continuo:**
   - Durante reproducción:
     - Monitoreo constante de LUFS
     - Ajustes finos en tiempo real
     - Adaptación a cambios dinámicos

## Flujo de Trabajo Completo

### Setup Inicial

1. Colocar EQI en cada stem/grupo deseado
2. Colocar EQI Master en master track
3. Colocar limitador ANTES del EQI Master (opcional, EQI Master tiene limitador interno)
4. Iniciar reproducción

### Proceso Automático

1. **Detección (5-10 segundos):**
   - Cada EQI individual analiza su stem
   - Detecta tipo automáticamente
   - Se registra en EQI Master

2. **Análisis Master:**
   - EQI Master recibe espectros de todas las instancias
   - Limita señal a target LUFS
   - Analiza curva espectral completa
   - Compara con referencias

3. **Optimización:**
   - Detecta problemas de mudding
   - Calcula ajustes necesarios por stem
   - Envía comandos a EQI individuales
   - Mide mejora en percepción de volumen

4. **Ajuste Continuo:**
   - Monitoreo en tiempo real
   - Ajustes finos según cambios
   - Mantenimiento de target LUFS
   - Optimización continua de percepción

## Parámetros Configurables

### EQI Master

- **Target LUFS**: -20 a -6 LUFS (default: -14)
- **Limitador Ceiling**: -0.1 a -1.0 dB (default: -0.3)
- **Agresividad de Unmasking**: 0-100% (default: 50%)
- **Velocidad de Ajuste**: Lento/Medio/Rápido
- **Referencias Activas**: Selección de qué referencias usar
- **Modo**: Automático/Manual/Híbrido

### EQI Individual

- **Auto-detección**: On/Off
- **Tipo Manual**: Selección forzada de tipo de stem
- **Bypass**: On/Off
- **Ajustes Manuales**: Override de ajustes automáticos
- **Sensibilidad de Compresión**: 0-100%
- **Rango de Ganancia**: -12 a +12 dB

## Interfaz de Usuario

### EQI Master

**Panel Principal:**
- Visualización grande del espectro del master
- Medidor de LUFS (numérico + gráfico histórico)
- Indicador de percepción de volumen
- Controles principales (target LUFS, limitador, etc.)

**Panel de Instancias:**
- Lista scrollable de todas las instancias
- Para cada instancia:
  - Nombre del canal
  - Tipo detectado (con icono)
  - Mini visualización espectral
  - Indicadores de nivel
  - Botón para expandir detalles

**Panel de Referencias:**
- Selector de referencias activas
- Visualización de curvas de referencia
- Comparación visual con señal actual
- Controles de importación de referencias

**Panel de Optimización:**
- Indicadores de mudding detectado
- Gráfico de mejoras aplicadas
- Controles de agresividad
- Historial de optimizaciones

### EQI Individual

**Panel Principal:**
- Visualización espectral del stem
- Indicador de tipo detectado
- Controles básicos (bypass, ganancia)

**Panel de Procesamiento:**
- Visualización de EQ aplicado
- Controles de compresión
- Indicadores de ajustes automáticos

**Panel Avanzado:**
- Override manual de ajustes
- Parámetros detallados de EQ
- Configuración de comunicación

## Consideraciones Técnicas

### Rendimiento

- Optimización de CPU: análisis eficiente
- Latencia mínima: < 10ms total
- Uso de memoria: eficiente para múltiples instancias
- Actualización de visualizaciones: throttled para rendimiento

### Precisión

- Análisis espectral: FFT 4096 puntos mínimo
- Ventana de análisis LUFS: 400ms estándar
- Suavizado temporal: evitar cambios bruscos
- Límites de ajuste: prevenir artefactos

### Compatibilidad

- Max for Live compatible con Live 10+
- Compatible con todos los formatos de audio de Live
- No requiere plugins externos
- Funciona en Windows y Mac

## Roadmap de Implementación

### Fase 1: Core Básico
- [ ] Comunicación entre instancias
- [ ] Análisis espectral básico
- [ ] Limitador y medición LUFS
- [ ] Interfaz básica del Master

### Fase 2: Detección y Visualización
- [ ] Detección automática de tipo de stem
- [ ] Visualización espectral de instancias
- [ ] Panel de instancias en Master

### Fase 3: Referencias y Comparación
- [ ] Comparación con pink noise
- [ ] Curva de música electrónica
- [ ] Sistema de importación de referencias
- [ ] Algoritmo de matching

### Fase 4: Optimización Avanzada
- [ ] Medición de percepción de volumen
- [ ] Detección de mudding
- [ ] Algoritmo de unmasking
- [ ] Optimización iterativa

### Fase 5: Refinamiento
- [ ] Ajustes finos de algoritmos
- [ ] Mejoras de interfaz
- [ ] Optimización de rendimiento
- [ ] Documentación completa

---

**Nota**: Este documento es una especificación técnica en evolución. Los detalles de implementación pueden ajustarse durante el desarrollo.

