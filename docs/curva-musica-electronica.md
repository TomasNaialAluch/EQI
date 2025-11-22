# Curva de Música Electrónica para EQI

## Objetivo

Diseñar una curva espectral de referencia específica para música electrónica que sirva como objetivo de comparación en EQI Master.

## Análisis de Música Electrónica Profesional

### Características Espectrales Típicas

**Sub-Bass (20-60 Hz):**
- Presencia fuerte y controlada
- Fundamental de kick drums y sub-bass
- Nivel: +2 a +4 dB relativo a referencia plana
- Importante para impacto y profundidad

**Bass (60-200 Hz):**
- Kick drum body y basslines
- Nivel: +1 a +3 dB
- Balance cuidadoso para evitar fango
- Transiciones suaves con sub-bass

**Low-Mids (200-500 Hz):**
- Cuerpo de instrumentos
- Nivel: -1 a 0 dB (ligera reducción)
- Evitar acumulación que cause mudding
- Área crítica para claridad

**Mids (500-2000 Hz):**
- Presencia y claridad
- Nivel: 0 a +1 dB
- Balance entre presencia y agresividad
- Importante para elementos melódicos

**High-Mids (2-8 kHz):**
- Snap de percusión, presencia vocal
- Nivel: +1 a +2 dB
- Rango de mayor sensibilidad del oído
- Crítico para percepción de volumen

**Highs (8-20 kHz):**
- Aire y brillo
- Nivel: +0.5 a +1.5 dB
- Extensión suave sin harshness
- Importante para percepción de "profesionalismo"

### Curva Propuesta (Valores Relativos)

```
Frecuencia (Hz)    Ganancia (dB)    Notas
─────────────────────────────────────────────────
20                 +3.0            Sub-bass foundation
30                 +3.5            Kick fundamental
40                 +3.0            
50                 +2.5            
60                 +2.0            Kick body start
80                 +1.5            
100                +1.0            Bass presence
150                +0.5            
200                0.0             Low-mids neutral
300                -0.5            Reduce mudding
400                -0.5            
500                0.0             Mids start
700                +0.5            
1000               +1.0            Presence
1500               +1.0            
2000               +1.5            High-mids boost
3000               +2.0            Sensibility peak
4000               +2.0            
5000               +1.5            
6000               +1.0            
8000               +0.5            Highs start
10000              +0.5            
12000              +0.5            
15000              +0.5            
20000              +0.0            Air extension
```

### Variaciones por Subgénero

#### House/Deep House
- Más énfasis en sub-bass (20-60 Hz): +4 dB
- Mids más presentes: +1.5 dB en 500-2kHz
- Highs suaves: +0.5 dB en 8-20kHz

#### Techno
- Sub-bass muy presente: +4.5 dB
- Mids más agresivos: +2 dB en 2-5kHz
- Highs controlados: +0.5 dB

#### Trance/Progressive
- Balance más uniforme
- Énfasis en presencia: +2 dB en 2-5kHz
- Highs extendidos: +1 dB en 10-20kHz

#### Dubstep/Bass Music
- Sub-bass extremo: +5 dB en 20-60 Hz
- Mids más agresivos: +2.5 dB en 2-5kHz
- Highs brillantes: +1.5 dB en 8-20kHz

## Implementación en EQI

### Formato de Datos

**Opción 1: Array de Valores**
```max
# Array de 128 puntos (logarítmico)
curva_electronica = [3.0, 3.5, 3.0, 2.5, 2.0, 1.5, 1.0, 0.5, 0.0, -0.5, ...];
```

**Opción 2: Archivo de Referencia**
- Formato: JSON o texto plano
- Estructura: frecuencia, ganancia
- Cargable en tiempo de ejecución

**Opción 3: Filtros Paramétricos**
- Definir como serie de filtros EQ
- Más flexible para ajustes
- Permite modificación interactiva

### Comparación con Señal Actual

**Proceso:**
1. Analizar espectro promedio de señal actual (ventana de 5-10 segundos)
2. Comparar con curva objetivo por bandas
3. Calcular diferencias
4. Generar ajustes necesarios

**Algoritmo:**
```python
def comparar_con_curva_electronica(espectro_actual, curva_objetivo):
    """
    Compara espectro actual con curva de música electrónica
    
    Returns:
        ajustes: Lista de ajustes necesarios por banda
    """
    diferencias = []
    for banda in range(len(espectro_actual)):
        actual_db = espectro_actual[banda]
        objetivo_db = curva_objetivo[banda]
        diferencia = objetivo_db - actual_db
        diferencias.append(diferencia)
    
    # Suavizar diferencias para evitar ajustes bruscos
    diferencias_suavizadas = suavizar(diferencias, ventana=3)
    
    return diferencias_suavizadas
```

### Ajustes Automáticos

**Estrategia:**
- Ajustes sutiles: máximo ±3 dB por banda
- Priorizar bandas críticas (sub-bass, presence)
- Suavizar transiciones entre bandas
- Considerar interacciones entre stems

**Límites de Seguridad:**
- No exceder ±6 dB en cualquier banda
- Mantener balance general
- Preservar carácter original

## Visualización

### Gráfico de Comparación

**Elementos:**
- Curva actual (línea azul)
- Curva objetivo electrónica (línea verde)
- Diferencias (área sombreada)
- Bandas críticas marcadas

### Indicadores

- **Match Score**: Porcentaje de similitud (0-100%)
- **Desviaciones**: Lista de bandas con mayor diferencia
- **Recomendaciones**: Ajustes sugeridos

## Personalización

### Parámetros Ajustables

- **Intensidad**: 0-100% (cuánto aplicar la curva)
- **Subgénero**: Selección de variación
- **Smoothness**: Suavizado de ajustes
- **Focus**: Priorizar sub-bass, presence, o balance general

### Modos

1. **Strict**: Aplicar curva exactamente
2. **Musical**: Aplicar con consideraciones musicales
3. **Gentle**: Ajustes muy sutiles
4. **Custom**: Usuario define variaciones

## Integración con Otras Referencias

### Jerarquía de Referencias

1. **Curvas de Canciones**: Máxima prioridad (si están cargadas)
2. **Curva Electrónica**: Prioridad media (si no hay referencias)
3. **Pink Noise**: Prioridad baja (neutralidad)

### Combinación

- Promedio ponderado de referencias activas
- Usuario puede ajustar pesos
- Visualización de todas las referencias simultáneamente

## Próximos Pasos

1. ✅ Definir curva base de música electrónica
2. ⏳ Crear variaciones por subgénero
3. ⏳ Implementar carga/guardado de curvas personalizadas
4. ⏳ Desarrollar algoritmo de comparación
5. ⏳ Crear visualización interactiva
6. ⏳ Validar con música electrónica profesional

---

**Nota**: Esta curva es una propuesta inicial basada en análisis de música electrónica profesional. Puede refinarse con más análisis y feedback de usuarios.

