# Parte 3: Verificación en MPS 2026.2 y pruebas en el IDE

**Responsable:** José Castellanos (co-responsable de Constraints y Typesystem)  
**Fecha:** 2026-11-27  
**Entorno:** Windows 11 · MPS 2026.2 (build `MPS-262.11879.701`) · JBR 25

## 1. Resumen de verificación

| # | Prueba | Resultado | Evidencia |
|---|---|---|---|
| 1 | Abrir proyecto en MPS 2026.2 y migraciones | ✅ Aprobado (sin migraciones) | Sección 2 |
| 2 | `domus.runtime` → Rebuild Solution + Build → Rebuild Project | ✅ Aprobado (`0` errores, `0` advertencias, `21` infos) | `capturas/01_rebuild.png` |
| 3 | `domus.sandbox.invalidos` → `CasaErroresTipos` | ✅ Aprobado (`7` errores en Model Checker) | `capturas/02_erroresTipos.png` |
| 4 | `domus.sandbox.invalidos` → `CasaConflictos` | ✅ Aprobado (`DOM-01`, `DOM-02`, `DOM-03`, `DOM-05`) | `capturas/03_conflictos.png` |
| 5 | `domus.sandbox.invalidos` → `CasaOscilante` | ✅ Aprobado (`DOM-06`, `DOM-07`) | `capturas/04_oscilante.png` |
| 6 | `domus.sandbox.invalidos` → `ExpectativaFalsa` | ✅ Aprobado (`2` errores `DOM-22` en paso 2) | `capturas/05_expectativaFalsa.png` |
| 7 | Scoping (`Ctrl+Espacio` en `poner aire en …`) | ✅ Aprobado (`apagado`, `enfriando`) | `capturas/06_Scoping.png` |
| 8 | Proyección en tabla de un escenario (`DiaTipico`) | ✅ Aprobado (escenario completo en tabla) | `capturas/07_tablaEscenario_P1.png`, `capturas/07_tablaEscenario_P2.png` |
| 9 | `domus.tests@tests` → *Run tests* en el IDE | ✅ Aprobado (**17 de 17** en `1,137 s`) | `capturas/08_runTests.png` |

## 2. Apertura en MPS 2026.2 y compilación

- **Ruta local usada (fuera de OneDrive):** `C:\Users\eljos\Desktop\ProyectoCompiladores`
- **Migraciones ofrecidas por MPS:** Ninguna tras ejecutar `domus.runtime` → *Rebuild Solution* y luego *Build → Rebuild Project* (ignorando los falsos positivos iniciales en *Check Before Generation*).
- **Resultado de Rebuild:** `Make: --/--/21 infos`, **0 errores**, **0 advertencias** en *Messages*.

![Rebuild exitoso en MPS 2026.2](capturas/01_rebuild.png)

## 3. Verificación de `domus.sandbox.invalidos`

### `CasaErroresTipos`
7 errores confirmados en *Model Checker*:
- Error de tipos `magnitud<ppm>` contra `magnitud<°C>`: ✅ Confirmado
- `DOM-01` en `fueraDeRango`: ✅ Confirmado
- Valor `9000` fuera de rango `[300, 5000]`: ✅ Confirmado
- Rango vacío `[100 .. 10]`: ✅ Confirmado
- Nombre duplicado `temperatura`: ✅ Confirmado
- Referencia `abierta` fuera de alcance: ✅ Confirmado

![Errores de tipos y restricciones en CasaErroresTipos](capturas/02_erroresTipos.png)

### `CasaConflictos`
- `DOM-01` (condición insatisfacible): ✅ Confirmado (error)
- `DOM-02` (condición tautológica): ✅ Confirmado (advertencia)
- `DOM-03` (conflicto con testigo): ✅ Confirmado (error con testigo `temperatura = 29 °C, movimiento = inactivo`)
- `DOM-05` (actuador en dos estados en una misma regla): ✅ Confirmado (error)

![Conflictos detectados en CasaConflictos](capturas/03_conflictos.png)

### `CasaOscilante`
- `DOM-06` (oscilación): ✅ Confirmado (ciclo `ahorro, calor`, testigo `temperatura=29 °C, movimiento=inactivo`)
- `DOM-07` (estado inalcanzable): ✅ Confirmado (advertencia en estado `intermitente`)

![Oscilación y estado inalcanzable en CasaOscilante](capturas/04_oscilante.png)

### `ExpectativaFalsa`
- `DOM-22` en celda de la tabla: ✅ Confirmado (`2` errores `DOM-22` en paso 2 sobre la proyección en tabla)

![Errores DOM-22 en ExpectativaFalsa](capturas/05_expectativaFalsa.png)

## 4. Scoping y proyección tabular

- **Scoping:** al invocar `Ctrl+Espacio` en `poner aire en …`, el autocompletado restringe las opciones únicamente a los estados definidos para `aire` (`apagado` y `enfriando`).

![Autocompletado restringido por scoping en poner aire en](capturas/06_Scoping.png)

- **Proyección en tabla:** el escenario `DiaTipico` completo se visualiza correctamente en formato tabular con evaluación de expectativas.

![Proyección tabular de DiaTipico - Parte 1](capturas/07_tablaEscenario_P1.png)

![Proyección tabular de DiaTipico - Parte 2](capturas/07_tablaEscenario_P2.png)

## 5. Ejecución de `domus.tests@tests` en el IDE

- **Resultado inicial:** ✅ **17 de 17 pruebas en verde** (`PruebasDomus_Test`: 4 métodos de prueba + 13 chequeos de anotación) en `1,137 s`.
- **Ajuste aplicado:** Ninguno (no fue necesario cambiar `Solution Kind` en `domus.runtime`).
- **Conclusión sobre el modo consola:** El fallo `ClassNotFoundException` de `launchtests` es únicamente una limitación del lanzador de consola; en el IDE la suite completa pasa en verde sin modificar el módulo.
- **Pruebas ejecutadas:** **17 de 17** (`PruebasDomus_Test`).

![Ejecución en verde de domus.tests@tests en MPS 2026.2](capturas/08_runTests.png)

## 6. Verificación por consola (referencia en esta máquina)

### Resumen de comandos ejecutados

| Comando | Estado | Resultado registrado |
|---|---|---|
| `.\verificacion\mps-make.ps1 -MpsHome "C:\Program Files\JetBrains\MPS 2026.2"` *(con `idea.system.path`/`idea.log.path` en `%TEMP%`)* | ✅ `BUILD SUCCESSFUL` (`exit 0`) | `MPS-262.11879.701` · JBR 25. Tiempo total: **20 s** (`generate`: `7669 ms`, `textGen`: `699 ms`, `compile`: `203 ms`). 12 artefactos generados (6 `.py`, 6 `.md`). |
| `python verificacion\probar_controladores.py .` | ✅ Aprobado (`exit 0`) | `RESULTADO: 13 de 13 casos correctos` (códigos de salida `0`, `1`, `2`, `3` y modo `-i` sin *tracebacks*). |
| `.\runtime\probar.ps1 -Repo .` | ✅ Aprobado (`exit 0`) | `TODAS LAS PRUEBAS PASARON`: **19 bloques / 47 de 47 aserciones (`ok`)** + escalabilidad (`n=1..6`, sin acotar hasta `n=4` con `4096` regiones, acotado desde `n=5`). |

> **Nota sobre `mps-make.ps1` en `Program Files`:** al estar instalado MPS en `C:\Program Files\JetBrains\MPS 2026.2` (solo lectura para usuarios sin elevación), se invocó sin modificar los scripts redirigiendo `idea.system.path`, `idea.log.path` e `idea.config.path` a `%TEMP%` mediante `JAVA_TOOL_OPTIONS`.

### Artefactos generados por `mps-make.ps1` (`TextGen`)

- `CasaInteligente.py`, `Oficina.py`, `Invernadero.py`
- `DiaTipico.md`, `Jornada.md`, `Temporada.md`
- `invalidos\CasaConflictos.py`, `invalidos\CasaErroresTipos.py`, `invalidos\CasaOscilante.py`
- `invalidos\EventosInvalidos.md`, `invalidos\ExpectativaFalsa.md`, `invalidos\TardeCalurosa.md`

### Detalle de `.\runtime\probar.ps1 -Repo .`

- **Pruebas unitarias (`PruebasRazonador`):** 19 casos (`1`–`8`, `7b`, `9a`–`9j`) — **47 de 47 aserciones `ok`** (`TODAS LAS PRUEBAS PASARON`).
- **Resumen del modelo válido:** 4 configuraciones estables alcanzables, 16 regiones de entrada, 64 ejecuciones simuladas en 17 ms (terminación garantizada).
- **Experimento de escalabilidad (`Escalabilidad`):**

| n sensores/actuadores | reglas | regiones de entrada | configuraciones estables | ejecuciones | tiempo (ms) | acotado |
|---|---|---|---|---|---|---|
| 1 | 2 | 8 | 2 | 16 | 0 | no |
| 2 | 4 | 64 | 4 | 256 | 2 | no |
| 3 | 6 | 512 | 8 | 4096 | 13 | no |
| 4 | 8 | 4096 | 16 | 65536 | 70 | no |
| 5 | 10 | 4096 | 16 | 65536 | 116 | sí |
| 6 | 12 | 4096 | 16 | 65536 | 75 | sí |
