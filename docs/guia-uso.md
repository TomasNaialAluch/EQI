# Guía de Uso - EQI

## Requisitos Previos

- Ableton Live (versión 10 o superior)
- Max for Live instalado y activado
- Max/MSP (para editar los patches fuente)

## Instalación

### Paso 1: Compilar los Dispositivos

1. Abre Max/MSP
2. Abre el archivo `max-for-live/patches/master_patch.maxpat`
3. Guarda el dispositivo como `EQI_Master.amxd` en la carpeta de Max for Live devices:
   - **Windows**: `C:\Users\[TuUsuario]\Documents\Ableton\User Library\Presets\Max for Live\Max Audio Effect`
   - **Mac**: `~/Music/Ableton/User Library/Presets/Max for Live/Max Audio Effect`
4. Repite el proceso con `group_patch.maxpat` guardándolo como `EQI_Group.amxd`

### Paso 2: Configurar en Ableton Live

1. Abre Ableton Live
2. En el **Master Track**, coloca:
   - Primero: Tu limitador preferido
   - Segundo: **EQI_Master**
3. En cada **Grupo/Stem** (drums, bass, synths, vocals), coloca:
   - **EQI_Group**

## Configuración

### EQI_Master (Master Track)

- **Target LUFS**: Ajusta el nivel objetivo de LUFS (recomendado: -14 LUFS para streaming)
- El dispositivo analiza automáticamente:
  - Nivel de LUFS actual
  - Curva de ecualización espectral
  - Envía comandos a los grupos

### EQI_Group (Cada Grupo)

- **Group ID**: Asigna un ID único a cada grupo:
  - Drums = 1
  - Bass = 2
  - Synths = 3
  - Vocals = 4
  - (Puedes usar hasta 8 grupos)

## Funcionamiento

1. El **EQI_Master** analiza la señal después del limitador
2. Calcula la diferencia entre el LUFS actual y el objetivo
3. Analiza la curva de EQ con FFT (4096 puntos)
4. Envía ajustes de ecualización a cada grupo según su ID
5. Los **EQI_Group** reciben los comandos y aplican EQ dinámico
6. El proceso se repite en tiempo real durante la reproducción

## Tips de Uso

- **Ajuste fino**: Los cambios son sutiles, diseñados para optimizar antes del limitador
- **Múltiples grupos**: Puedes usar hasta 8 grupos simultáneamente
- **Monitoreo**: Observa los cambios en tiempo real mientras reproduces
- **Presets**: Guarda diferentes configuraciones para diferentes géneros

## Solución de Problemas

### El dispositivo no aparece en Ableton
- Verifica que los archivos `.amxd` estén en la carpeta correcta
- Reinicia Ableton Live
- Verifica que Max for Live esté activado en las preferencias

### No hay comunicación entre master y grupos
- Verifica que los Group IDs sean únicos
- Asegúrate de que ambos dispositivos estén cargados
- Revisa que el nombre del `send`/`receive` coincida (`eqi_master_commands`)

### El análisis no funciona
- Verifica que haya señal de audio pasando
- Asegúrate de que el limitador esté ANTES del EQI_Master
- Revisa los niveles de entrada

## Próximas Mejoras

- Integración con modelos de ML para análisis más inteligente
- Sistema de referencia con canciones
- Visualización de curvas de EQ en tiempo real
- Presets preconfigurados por género

