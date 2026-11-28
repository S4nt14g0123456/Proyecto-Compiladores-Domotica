# Domus: DSL domótico con razonador (JetBrains MPS 2026.2)

Domus es un lenguaje para describir hogares inteligentes: habitaciones, sensores con unidad y rango, actuadores con estados finitos y reglas con prioridad. Un razonador integrado verifica el modelo mientras se edita. Además se generan un controlador Python ejecutable y un informe de verificación.

## Estructura

| Módulo | Contenido |
|---|---|
| `languages/domus` | Lenguaje: `structure` (27 conceptos, 3 interfaces, 2 enums), `editor` (con la **tabla** de escenarios), `constraints` (scoping), `typesystem` (inferencia `magnitud<u>` + reglas de verificación), `behavior`, `textGen` |
| `languages/domus.runtime` | Razonador en Java: `Logica` (FND/SAT), `Simulador` (punto fijo), `Analizador` (DOM-01…22), `Informe`, `GeneradorPython`, `TablaEscenario`, `Domus` (fachada) |
| `languages/domus.sandbox` | Modelo `domus.sandbox`, válido: CasaInteligente, Oficina, Invernadero y sus escenarios. Modelo `domus.sandbox.invalidos`: CasaErroresTipos, CasaConflictos, CasaOscilante, EventosInvalidos, TardeCalurosa, ExpectativaFalsa |
| `languages/domus.tests` | `PruebasDomus` (`jetbrains.mps.lang.test`): anotaciones *has error / has warning / has type* y métodos de prueba |
| `verificacion/` | Compilación por consola con MPS 2026.2 (`mps-make.ps1`, `build-mps.xml`) y pruebas de los controladores generados (`probar_controladores.py`) |
| `runtime/` | Fuentes Java del razonador, `probar.sh` / `probar.ps1` (19 pruebas unitarias sin abrir MPS, en macOS/Linux o en Windows) y `escalabilidad.sh` (experimento de complejidad, ver `docs/teoria.md` §7) |
| `docs/` | `hito1/propuesta.pdf` (Hito 1), `teoria.md` (mapeo con la Teoría de la Computación y análisis de complejidad, limitaciones y trabajo futuro), `Domus_como_funciona.docx` (manual con capturas) y `guion_video.md` |

## Uso

1. Abrir la carpeta en MPS 2026.2. En Windows, ábrela **fuera de OneDrive** (por ejemplo, en `C:\Users\<usuario>\MPSProjects`). La primera vez después de clonar: clic derecho en `domus.runtime` → **Rebuild Solution**, y luego **Build → Rebuild Project**. Si aparece *Check Before Generation*, pulsa *Ignore Errors*.
2. Abrir los modelos del sandbox. Los errores, advertencias e información del razonador aparecen en el editor.
3. Hacer **Make** de `domus.sandbox`. Esto genera `languages/domus.sandbox/source_gen/domus/sandbox/*.py` (controladores) y `*.md` (informes).
   ```bash
   python3 CasaInteligente.py                     # demo del primer escenario, con verificación de expectativas
   python3 CasaInteligente.py temperatura=31 movimiento=1
   python3 CasaInteligente.py -i                  # modo interactivo
   ```
4. Pruebas: clic derecho en el modelo `domus.tests@tests` → *Run tests*. Pruebas offline del razonador: `runtime/probar.sh`.

## Compilar y probar sin abrir MPS (Windows)

Sirve para comprobar el proyecto sin abrir el IDE y para que cualquier integrante reproduzca la compilación. Se probó con **MPS 2026.2** (build 262.11879.701) y **JBR 25**.

```powershell
.\verificacion\mps-make.ps1                                 # generación + TextGen + compilación (≈ 3 min)
python verificacion\probar_controladores.py .               # prueba los controladores .py generados
.\runtime\probar.ps1 -Repo .                                # pruebas unitarias del razonador + escalabilidad
```

- `mps-make.ps1` busca MPS en `%LOCALAPPDATA%\Programs\MPS-2026.2\MPS 2026.2` y un JBR en `<MPS>\jbr` o en `C:\Program Files\JetBrains\*\jbr`. Si están en otro lugar, se indican con `-MpsHome` y `-Java`.
- `probar_controladores.py` comprueba el código de salida de cada controlador (0 = expectativas OK, 1 = evento rechazado, 2 = oscilación, 3 = expectativa incumplida). También comprueba que las entradas mal escritas (`-h`, `sensor` sin `=`, valores no numéricos, líneas inválidas en `-i`) **nunca** terminen en un *traceback* de Python.
- Las pruebas `jetbrains.mps.lang.test` se ejecutan desde el IDE: clic derecho en `domus.tests@tests` → *Run tests* (verificadas en verde en MPS 2026.2: **17/17** en el IDE sin modificar `domus.runtime`, lo que confirma que el `ClassNotFoundException` de `launchtests` es propio del modo consola).

## Códigos del razonador

| Código | Severidad | Significado |
|---|---|---|
| DOM-01 | error | Condición insatisfacible (contradicción) |
| DOM-02 | advertencia | Condición tautológica |
| DOM-03 | error | Conflicto entre reglas de igual prioridad, con testigo |
| DOM-04 | info | Precedencia inferida |
| DOM-05 | error | Una regla pone un actuador en dos estados |
| DOM-06 | error | Oscilación: el sistema no alcanza punto fijo |
| DOM-07 | advertencia | Estado inalcanzable |
| DOM-08 | advertencia | Regla nunca habilitada |
| DOM-09 | advertencia | Regla siempre eclipsada |
| DOM-10 | info | Estadísticas de la verificación |
| DOM-11 | info | Estados alcanzables |
| DOM-12 | info | Ciclos de dependencias (Tarjan) |
| DOM-13 | advertencia | Exploración acotada |
| DOM-20 | error | Oscilación durante un escenario |
| DOM-21 | info | Traza paso a paso del escenario |
| DOM-22 | error | Expectativa del oráculo incumplida |

Además se comprueban: tipos (`magnitud<ppm>` ≠ `magnitud<°C>`), valores fuera de rango, rangos vacíos, nombres y estados duplicados, y referencias fuera de alcance.
