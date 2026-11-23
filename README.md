# Domus: DSL domótico con razonador (JetBrains MPS 2026.2)

Domus es un lenguaje para describir hogares inteligentes: habitaciones, sensores con unidad y rango, actuadores con estados finitos y reglas con prioridad. Un razonador integrado verifica el modelo mientras se edita. Además se generan un controlador Python ejecutable y un informe de verificación.

## Estructura

| Módulo | Contenido |
|---|---|
| `languages/domus` | Lenguaje: `structure` (27 conceptos, 3 interfaces, 2 enums), `editor` (con la **tabla** de escenarios), `constraints` (scoping), `typesystem` (inferencia `magnitud<u>` + reglas de verificación), `behavior`, `textGen` |
| `languages/domus.runtime` | Razonador en Java: `Logica` (FND/SAT), `Simulador` (punto fijo), `Analizador` (DOM-01…22), `Informe`, `GeneradorPython`, `TablaEscenario`, `Domus` (fachada) |
| `languages/domus.sandbox` | Modelo `domus.sandbox`, válido: CasaInteligente, Oficina, Invernadero y sus escenarios. Modelo `domus.sandbox.invalidos`: CasaErroresTipos, CasaConflictos, CasaOscilante, EventosInvalidos, TardeCalurosa, ExpectativaFalsa |
| `languages/domus.tests` | `PruebasDomus` (`jetbrains.mps.lang.test`): anotaciones *has error / has warning / has type* y métodos de prueba |
| `runtime/` | Fuentes Java del razonador, `probar.sh` (19 pruebas unitarias sin abrir MPS) y `escalabilidad.sh` (experimento de complejidad, ver `docs/teoria.md` §7) |
| `docs/` | `hito1/propuesta.pdf` (Hito 1), `teoria.md` (mapeo con la Teoría de la Computación y análisis de complejidad, limitaciones y trabajo futuro), `Domus_como_funciona.docx` (manual con capturas) y `guion_video.md` |

## Uso

1. Abrir la carpeta en MPS 2026.2 y ejecutar **Build → Rebuild Project**.
2. Abrir los modelos del sandbox. Los errores, advertencias e información del razonador aparecen en el editor.
3. Hacer **Make** de `domus.sandbox`. Esto genera `languages/domus.sandbox/source_gen/domus/sandbox/*.py` (controladores) y `*.md` (informes).
   ```bash
   python3 CasaInteligente.py                     # demo del primer escenario, con verificación de expectativas
   python3 CasaInteligente.py temperatura=31 movimiento=1
   python3 CasaInteligente.py -i                  # modo interactivo
   ```
4. Pruebas: clic derecho en el modelo `domus.tests@tests` → *Run tests*. Pruebas offline del razonador: `runtime/probar.sh`.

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
