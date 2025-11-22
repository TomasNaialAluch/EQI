# SmartEQ Master - Sistema de Ecualización Inteligente Multi-Instancia

## Descripción

Plugin de audio que optimiza la curva de ecualización y niveles de LUFS mediante comunicación entre múltiples instancias:
- **Dispositivo Master**: Se coloca en el master track, analiza LUFS y curva de EQ, envía ajustes a los grupos
- **Dispositivo Grupo**: Se coloca en cada grupo/stem (drums, bass, synths, vocals), recibe ajustes del master y aplica EQ dinámico

## Concepto

El sistema funciona así:
1. El limitador está ANTES del plugin master
2. El master analiza la señal limitada: LUFS y curva de EQ
3. Compara con canciones de referencia (futuro: con AI)
4. Envía ajustes de EQ a cada grupo para optimizar antes de la limitación
5. Feedback constante mientras reproduce

## Estructura del Proyecto

```
smart-eq-master/
├── max-for-live/
│   ├── SmartEQ_Master.amxd          # Dispositivo para el master
│   ├── SmartEQ_Group.amxd           # Dispositivo para cada grupo
│   └── patches/
│       ├── master_patch.maxpat       # Patch fuente del master
│       └── group_patch.maxpat        # Patch fuente del grupo
├── docs/
│   └── guia-uso.md                  # Guía de uso
└── README.md
```

## Instalación

1. Copia los archivos `.amxd` a tu carpeta de Max for Live devices
2. En Ableton Live, arrastra `SmartEQ_Master` al master track
3. Arrastra `SmartEQ_Group` a cada grupo que quieras controlar (drums, bass, synths, vocals)

## Uso

### Configuración Inicial

1. **Master Track**: 
   - Coloca el limitador ANTES de SmartEQ_Master
   - Abre SmartEQ_Master y configura:
     - Target LUFS (ej: -14 LUFS)
     - Carga canciones de referencia (futuro)

2. **Grupos**:
   - Coloca SmartEQ_Group en cada grupo
   - Asigna un ID único a cada grupo (Drums=1, Bass=2, Synths=3, Vocals=4)
   - El master los identificará automáticamente

### Funcionamiento

- El master analiza constantemente la señal
- Detecta problemas en la curva de EQ (frecuencias que dominan)
- Envía ajustes sutiles a cada grupo
- Los grupos aplican EQ dinámico según las instrucciones
- El resultado es una mejor distribución espectral antes del limitador

## Próximos Pasos

- [ ] Integración con modelos de ML para decisiones más inteligentes
- [ ] Sistema de entrenamiento con canciones de referencia
- [ ] Visualización de curvas de EQ en tiempo real
- [ ] Presets para diferentes géneros

## Notas Técnicas

- Comunicación entre instancias usando `send`/`receive` de Max
- Análisis espectral con FFT (4096 puntos)
- Cálculo de LUFS usando algoritmo ITU-R BS.1770
- EQ dinámico con filtros IIR

