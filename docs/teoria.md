# Domus y la Teoría de la Computación

Este documento relaciona cada parte de Domus con un concepto del curso. Para cada concepto indica **dónde está en el código**.

## 1. Lenguajes formales y gramáticas

| Concepto | En Domus | Dónde |
|---|---|---|
| Gramática libre de contexto / sintaxis abstracta | Los 27 conceptos MPS forman la gramática abstracta. El BNF está en el Hito 1, §3. | `languages/domus/models/domus.structure.mps` |
| Árbol de sintaxis abstracta (AST) | MPS es **proyeccional**: se edita el AST directamente y no hay *parser*. El texto o la tabla son proyecciones del árbol. | Editores `domus.editor` |
| Derivación y recursión | `Condicion ::= Condicion y Condicion \| …` es recursiva, así que las condiciones forman árboles de profundidad arbitraria. | `CondicionCompuesta`, `CondicionNo` |
| Herencia y polimorfismo de no terminales | `SensorNumerico ⊑ Sensor ⊑ Dispositivo`. Las interfaces `ICondicionAtomica`, `IEstadoDeActuador` e `IElementoHogar` funcionan como categorías sintácticas compartidas. | estructura |
| Sensibilidad al contexto (*scoping*) | Una referencia `estado` sólo es válida si pertenece al actuador elegido. Esta restricción **no es libre de contexto**, y se resuelve con *constraints* de alcance. | `domus.constraints` + `Domus.estados()` |

## 2. Autómatas y sistemas de transición

| Concepto | En Domus |
|---|---|
| Autómata finito | Cada **actuador** es un AF con estados `Q_a` y estado inicial `q_0`. Las reglas definen su función de transición, que depende de la entrada σ (sensores). |
| Producto de autómatas | El hogar completo es el **producto síncrono** de los actuadores. Su configuración es α ∈ ∏ Q_a. |
| Alcanzabilidad (BFS sobre el grafo de estados) | Detecta **estados inalcanzables** (DOM-07), reglas que nunca se habilitan (DOM-08) y reglas eclipsadas (DOM-09). Está en `Analizador.explorar`. |
| Equivalencia de entradas / partición en clases | **Abstracción por regiones**: cada sensor numérico se reduce a los puntos {min, max, v−1, v, v+1}, con v cada constante de las reglas. Dos entradas de la misma región son indistinguibles para todas las condiciones, igual que las clases de equivalencia de Myhill–Nerode. Gracias a esto el espacio infinito de entradas queda finito y la verificación es **exhaustiva**. |
| Grafos y componentes fuertemente conexas | Tarjan sobre el grafo de dependencias entre reglas (DOM-12). Una oscilación sólo puede ocurrir dentro de una CFC. |

## 3. Computabilidad y decidibilidad

* **Problema de la parada**: es indecidible en general. Domus restringe el modelo para que la no-terminación sea **decidible**. Con estados finitos, la sucesión α₀ → α₁ → … es eventualmente periódica (principio del palomar), así que basta detectar una configuración repetida (DOM-06, `Simulador.estabilizar`).
* **Teorema de Rice**: no se puede decidir ninguna propiedad semántica no trivial de programas Turing-completos. Domus **no** es Turing-completo, porque no tiene variables no acotadas ni recursión en tiempo de ejecución, y por eso propiedades como "esta regla nunca tiene efecto" sí son decidibles.
* **Punto fijo**: la semántica de un macro-paso es el menor punto fijo de la función de transición. Esto se relaciona con el teorema de Knaster–Tarski y con la semántica de punto fijo de lenguajes recursivos.

## 4. Lógica y satisfacibilidad

| Concepto | En Domus | Dónde |
|---|---|---|
| Forma normal disyuntiva | Toda condición se normaliza a FND. Los literales numéricos se representan como intervalos y `¬` se empuja a los literales (De Morgan). | `Logica.dnf` |
| SAT con testigo | Una conjunción es satisfacible si todos sus intervalos son no vacíos. En ese caso se construye un testigo (σ, α) concreto, que el error DOM-03 muestra al usuario. | `Logica.testigo` |
| Validez / tautología | `c` es válida si y sólo si `¬c` es insatisfacible (DOM-02). | `Logica.esTautologia` |
| Contradicción | La condición es insatisfacible (DOM-01). | `Analizador` |
| Conflicto | SAT(c₁ ∧ c₂), con igual prioridad y efectos distintos (DOM-03). | `Analizador` |
| Inferencia de conocimiento | Precedencia "r₁ domina a r₂" (DOM-04) y estados alcanzables por actuador (DOM-11). | `Analizador` |

## 5. Semántica de lenguajes de programación

* **Denotacional**: ⟦c⟧(σ, α) ∈ {0,1} se define por inducción estructural sobre el AST (`Logica.evaluar`).
* **Operacional de paso pequeño**: un micro-paso aplica, por cada actuador, la regla ganadora. Un macro-paso itera micro-pasos hasta el punto fijo (`Simulador`).
* **Compilación como homomorfismo**: `GeneradorPython.expr` traduce cada nodo del AST de condiciones a una expresión Python, compositivamente: `expr(c₁ y c₂) = (expr(c₁) and expr(c₂))`. El controlador generado implementa **la misma** semántica operacional.
* **Oráculo de pruebas**: las columnas `espera a = q` de la tabla del escenario son aserciones sobre la traza de la semántica operacional (DOM-22).

## 6. Sistemas de tipos

* **Juicios de tipo**: `Γ ⊢ cantidad : magnitud<u>`.
* **Inferencia por unificación**: cada regla de inferencia genera ecuaciones `typeof(x) :==: magnitud<u>` que el motor de MPS resuelve por unificación. Dos constructores distintos (`magnitud<ppm>` ≠ `magnitud<°C>`) producen un error de tipo.
* El tipo `TipoUnidad` es un **tipo dependiente de un valor de enumeración**, una forma simple de *análisis dimensional*.

Reglas: `typeof_Cantidad`, `typeof_SensorNumerico`, `typeof_CondicionNumerica` y `typeof_EventoNumerico`, en `domus.typesystem`.

## 7. Análisis crítico: complejidad, limitaciones y trabajo futuro

### 7.1 Complejidad computacional del razonador

Notación:

| Símbolo | Significado |
|---|---|
| *S* | número de sensores que aparecen en las reglas |
| *k* | número máximo de constantes distintas por sensor |
| *A* | número de actuadores |
| *q* | número máximo de estados por actuador |
| *R* | número de reglas |
| *\|c\|* | tamaño (número de nodos) de una condición |

| Fase | Algoritmo | Coste | Dónde |
|---|---|---|---|
| Scoping | Recorrer el hogar y filtrar sensores, actuadores o estados | O(n) por referencia | `domus.constraints`, `Domus.estados()` |
| Tipos | Unificación de `magnitud<u>` (sin variables de tipo anidadas) | casi lineal en el tamaño del modelo | `domus.typesystem` |
| Normalizar a FND | Distribuir `y` sobre `o` y empujar `¬` (De Morgan) | **O(2^\|c\|)** en el peor caso | `Logica.dnf` |
| SAT / tautología / contradicción | Intersección de intervalos por conjunción | lineal en el tamaño de la FND | `Logica.testigo`, `esTautologia` |
| Conflictos (DOM-03) | SAT(c₁ ∧ c₂) para cada par de reglas | O(R² · coste FND) | `Analizador.verificarConflictos` |
| Ciclos de dependencias (DOM-12) | Tarjan | O(R + E), con E ≤ R² | `Analizador` |
| Regiones de entrada | Producto de los puntos {min, max, v−1, v, v+1} de cada sensor | **∏ₛ (3kₛ + 2) = O((3k+2)^S)** | `entradasRepresentativas` |
| Configuraciones | Producto síncrono de los actuadores | **∏ₐ \|Qₐ\| = O(q^A)** | `explorar` |
| Exploración (DOM-06/07/08/09/10/11) | BFS sobre configuraciones × regiones; en cada par, simulación hasta el punto fijo | O(q^A · (3k+2)^S · L · R · \|c\|) | `explorar`, `Simulador.estabilizar` |

La longitud *L* de una ejecución está acotada por el **principio del palomar**: después de como mucho ∏|Qₐ| micro-pasos se repite una configuración. Por eso la detección de oscilaciones siempre termina.

**El peor caso exponencial es inherente al problema, no un defecto de la implementación:**

* La satisfacibilidad de condiciones contiene a SAT proposicional, porque los sensores binarios son variables booleanas. Por lo tanto es **NP-completa**, y la detección de tautologías es **coNP-completa**.
* La alcanzabilidad en un producto de autómatas finitos es **PSPACE-completa** (Kozen, 1977). El número de configuraciones crece exponencialmente con el número de actuadores: es la *explosión de estados*.

Domus convierte un problema *indecidible* en uno *decidible*, aunque exponencial. Las estrategias que lo mantienen interactivo son:

1. La abstracción por regiones, que sólo distingue entradas que alguna condición distingue.
2. Visitar cada configuración una sola vez.
3. Límites explícitos: 4096 regiones, 4096 configuraciones, 300 000 ejecuciones, 256 micro-pasos y 4096 conjunciones en la FND.

Cuando se alcanza un límite, el razonador **no afirma nada falso**. Emite **DOM-13 «Exploración acotada»** y omite las conclusiones que requieren exhaustividad (DOM-08/09/10/11). Los errores que sí encuentra (oscilaciones, conflictos) siguen siendo correctos, porque cada uno trae su testigo.

### 7.2 Medición experimental

`runtime/escalabilidad.sh` (`runtime/test/Escalabilidad.java`) genera hogares sintéticos con *n* sensores y *n* actuadores de 2 estados. Cada par tiene dos reglas con histéresis (`> u+5 → on`, `< u → off`), es decir, 2 constantes y 8 puntos por sensor:

| n sensores/actuadores | reglas | regiones de entrada | configuraciones estables | ejecuciones | tiempo (ms) | acotado |
|---|---|---|---|---|---|---|
| 1 | 2 | 8 | 2 | 16 | 3 | no |
| 2 | 4 | 64 | 4 | 256 | 12 | no |
| 3 | 6 | 512 | 8 | 4096 | 38 | no |
| 4 | 8 | 4096 | 16 | 65536 | 249 | sí |
| 5 | 10 | 4096 | 16 | 65536 | 289 | sí |
| 6 | 12 | 4096 | 16 | 65536 | 310 | sí |

Las regiones crecen como 8ⁿ y las configuraciones como 2ⁿ, exactamente como predice la tabla anterior. Con n ≥ 4 se alcanza el límite de 4096 regiones y el razonador lo declara con DOM-13. Los tiempos dependen de la máquina. Para comparar, el modelo realista `CasaInteligente` (320 regiones, 16 configuraciones estables, 5120 ejecuciones) se verifica en unos 100 ms, lo bastante rápido para hacerlo en cada edición.

### 7.3 Limitaciones

* **Explosión de estados.** Con más de unos 4 sensores con varios umbrales, la verificación pasa a ser acotada (DOM-13): es correcta en lo que reporta, pero ya no es completa.
* **Sin tiempo.** No hay temporizadores («si no hay movimiento durante 10 min»), horas del día ni retardos. Cada evento es instantáneo y se asume la **hipótesis de sincronía**: los sensores no cambian mientras el sistema se estabiliza.
* **Sin modelo del entorno.** Las oscilaciones se detectan para una entrada fija. Las que nacen de la realimentación física (el aire enfría, la temperatura baja y la regla se apaga) no se modelan, porque el razonador no sabe cómo los actuadores afectan a los sensores.
* **Aritmética limitada.** Sólo hay comparaciones de un sensor con una constante entera. No se admiten expresiones como `temperatura > humedad + 3` ni valores reales.
* **Desempate.** Entre reglas de igual prioridad, el entorno de ejecución usa el orden de declaración. El razonador avisa del conflicto (DOM-03), pero el lenguaje no obliga a resolverlo.
* **Despliegue.** El controlador Python generado lee los sensores por línea de órdenes o en modo interactivo. No está conectado a hardware real ni a buses como MQTT o Zigbee.

### 7.4 Trabajo futuro

* **Verificación composicional.** Los actuadores que no comparten reglas forman componentes independientes, que ya se calculan con Tarjan. Analizarlos por separado convertiría el producto ∏ en una suma Σ. En el experimento anterior el coste pasaría de exponencial a lineal en *n*.
* **SMT y representación simbólica.** Delegar la satisfacibilidad a un solver SMT (Z3, aritmética lineal) evitaría la explosión de la FND y permitiría aritmética entre sensores. Explorar con BDD o *model checking* simbólico mitigaría la explosión de estados.
* **Tiempo.** Extender la semántica a **autómatas temporizados** (al estilo de UPPAAL) para tener temporizadores y ventanas horarias.
* **Propiedades temporales.** Que el usuario escriba propiedades en LTL o CTL, como «siempre que haya humo, eventualmente la alarma suena» (`G(humo → F alarma)`), y verificarlas por *model checking*.
* **Modelo del entorno.** Usar sistemas híbridos con dinámica simple de los sensores para detectar oscilaciones en lazo cerrado.
* **Más generadores.** Generar configuración para Home Assistant (YAML) o para un controlador MQTT, reutilizando el mismo AST.

### 7.5 Respuesta a la pregunta de investigación

Sí, es posible garantizar automáticamente, mientras se edita, que un conjunto de reglas domóticas está libre de contradicciones, conflictos, estados inalcanzables y oscilaciones. La condición es restringir el lenguaje a:

* actuadores con estados finitos;
* comparaciones de un sensor con una constante.

Con esa restricción, el espacio de entradas se reduce a un número finito de regiones y el problema pasa a ser decidible. El precio es un peor caso exponencial, que es inevitable según la teoría (NP/PSPACE). En la práctica no se nota en hogares de tamaño realista, y cuando aparece se declara explícitamente.
