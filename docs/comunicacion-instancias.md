# Comunicación entre Instancias EQI

## Arquitectura de Comunicación

### Sistema Master-Slave

**EQI Master:**
- Coordinador central
- Recibe información de todas las instancias
- Envía comandos a instancias individuales
- Mantiene registro de todas las instancias activas

**EQI Individual:**
- Se registra automáticamente al iniciar
- Envía datos periódicamente (espectro, nivel, tipo detectado)
- Recibe comandos del Master
- Responde a solicitudes del Master

## Métodos de Comunicación en Max for Live

### 1. Send/Receive (Recomendado)

**Ventajas:**
- Simple y eficiente
- Bajo overhead
- Nativo de Max
- Funciona dentro de la misma sesión de Live

**Implementación:**

**EQI Individual → Master:**
```max
// En EQI Individual
[send eqi_individual_data]

// Datos enviados:
// - ID único de instancia
// - Nombre del track/canal
// - Tipo de stem detectado
// - Espectro (datos procesados)
// - Nivel RMS
// - Estado (activo/inactivo)
```

**Master → EQI Individual:**
```max
// En EQI Master
[send eqi_master_commands]

// Comandos enviados:
// - ID de instancia destino
// - Tipo de comando (EQ, compresión, ganancia)
// - Parámetros específicos
```

**EQI Individual recibiendo:**
```max
[receive eqi_master_commands]
|
[route ID_instancia]
|
[unpack comando parametros]
```

### 2. Live.Object y Live.API

**Ventajas:**
- Acceso a información de Live (nombre de track, etc.)
- Más control sobre la sesión
- Puede leer propiedades de tracks

**Implementación:**
```max
// Obtener nombre del track actual
[live.object @path live_set tracks $1 devices $2]
|
[get name]
```

### 3. UDP (Para comunicación externa)

**Ventajas:**
- Comunicación entre diferentes sesiones
- Comunicación con aplicaciones externas
- Útil para debugging y visualización externa

**Desventajas:**
- Más complejo
- Requiere configuración de red
- Overhead mayor

## Protocolo de Comunicación Propuesto

### Registro de Instancias

**Cuando EQI Individual inicia:**

1. Genera ID único (timestamp + random)
2. Obtiene nombre del track desde Live
3. Envía mensaje de registro al Master:
```
[register ID nombre_track tipo_stem]
```

**Master responde:**
```
[registered ID posición_lista]
```

### Envío Periódico de Datos

**EQI Individual envía cada 100ms:**

```
[data ID espectro_array nivel_rms tipo_stem timestamp]
```

**Formato de espectro:**
- Array de 128 valores (magnitudes por bandas)
- Normalizado 0-1
- Logarítmico (20 Hz - 20 kHz)

### Comandos del Master

**Formato general:**
```
[command ID tipo_comando parametros...]
```

**Tipos de comandos:**

1. **EQ Adjustment:**
```
[command ID eq banda frecuencia q ganancia]
```

2. **Compression:**
```
[command ID comp threshold ratio attack release]
```

3. **Gain:**
```
[command ID gain valor_db]
```

4. **Bypass:**
```
[command ID bypass on/off]
```

### Estructura de Mensajes

**Usando pack/unpack:**
```max
// Enviar
[pack ID tipo param1 param2 param3]
|
[send eqi_commands]

// Recibir
[receive eqi_commands]
|
[unpack ID tipo param1 param2 param3]
|
[route ID]
```

## Implementación en Max Patches

### EQI Individual - Envío de Datos

```max
// Análisis espectral
[plugin~] → [fft~ 4096] → [cartopol~]
                                    ↓
                            [extract magnitudes]
                                    ↓
                            [downsample to 128 bands]
                                    ↓
                            [normalize 0-1]
                                    ↓
                            [pack ID nombre tipo espectro nivel]
                                    ↓
                            [send eqi_individual_data]
```

### EQI Master - Recepción y Procesamiento

```max
[receive eqi_individual_data]
|
[unpack ID nombre tipo espectro nivel]
|
[route ID] → [actualizar_registro]
            [actualizar_visualizacion]
            [analizar_espectro]
            [calcular_ajustes]
                    ↓
            [pack ID comando params]
                    ↓
            [send eqi_master_commands]
```

### EQI Individual - Recepción de Comandos

```max
[receive eqi_master_commands]
|
[unpack ID comando params...]
|
[route ID] → [verificar_es_mi_ID]
                    ↓
            [route comando]
                    ↓
        ┌───────────┼───────────┐
        ↓           ↓           ↓
    [eq]      [comp]      [gain]
        ↓           ↓           ↓
    [aplicar]   [aplicar]   [aplicar]
```

## Sincronización

### Timestamps

- Cada mensaje incluye timestamp
- Master puede detectar instancias inactivas
- Permite ordenamiento de datos

### Heartbeat

- EQI Individual envía heartbeat cada segundo
- Master detecta instancias desconectadas
- Timeout: 3 segundos sin heartbeat = desconectado

## Manejo de Errores

### Instancia No Responde

- Master marca como inactiva
- Continúa procesando otras instancias
- Reintento automático al recibir nuevo registro

### Master No Disponible

- EQI Individual funciona en modo standalone
- Continúa procesamiento local
- Reintenta registro periódicamente

### Mensajes Corruptos

- Validación de formato
- Descartar mensajes inválidos
- Log de errores (opcional)

## Optimización

### Throttling

- Limitar frecuencia de envío de datos
- Espectro: cada 100ms
- Niveles: cada 50ms
- Comandos: inmediato

### Compresión de Datos

- Espectro puede comprimirse (diferencial)
- Solo enviar cambios significativos
- Reducir overhead de comunicación

### Priorización

- Comandos críticos: inmediato
- Datos de visualización: throttled
- Heartbeat: baja prioridad

## Debugging

### Visualización de Comunicación

- Panel de debug en Master
- Lista de instancias conectadas
- Log de mensajes enviados/recibidos
- Estadísticas de comunicación

### Herramientas

- Contador de mensajes por segundo
- Latencia de comunicación
- Errores detectados
- Estado de cada instancia

## Ejemplo de Flujo Completo

```
1. Usuario coloca EQI Individual en track "Drums"
   → EQI Individual genera ID: "12345"
   → Obtiene nombre: "Drums"
   → Envía: [register 12345 "Drums" unknown]

2. EQI Master recibe registro
   → Agrega a lista de instancias
   → Responde: [registered 12345 0]

3. EQI Individual inicia análisis
   → Detecta tipo: "Drums"
   → Envía: [data 12345 [espectro...] -12.5 "Drums" timestamp]

4. EQI Master analiza
   → Detecta problema en 200-500 Hz
   → Calcula ajuste: -2 dB en 300 Hz
   → Envía: [command 12345 eq 300 1.0 -2.0]

5. EQI Individual recibe comando
   → Aplica ajuste EQ
   → Continúa enviando datos actualizados
```

## Próximos Pasos de Implementación

1. ✅ Diseñar protocolo de comunicación
2. ⏳ Implementar send/receive básico
3. ⏳ Sistema de registro de instancias
4. ⏳ Envío periódico de datos
5. ⏳ Recepción y procesamiento de comandos
6. ⏳ Sistema de heartbeat y detección de desconexión
7. ⏳ Optimización y throttling
8. ⏳ Panel de debugging

---

**Nota**: Este protocolo está diseñado para ser simple pero robusto, priorizando eficiencia y confiabilidad.

