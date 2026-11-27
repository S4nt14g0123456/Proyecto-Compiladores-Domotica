# Guion del video (12 min + margen hasta 15)

El guion sigue la **estructura obligatoria** del enunciado. Hay **cuatro partes de 3 minutos**, una por integrante y cada una presentada por una sola persona:

| Parte | Tiempo | Presenta |
|---|---|---|
| 1. Planteamiento y teoría | 0:00 – 3:00 | Santiago Arciniegas |
| 2. Arquitectura en MPS | 3:00 – 6:00 | José Castellanos |
| 3. Demostración en vivo | 6:00 – 9:00 | Andrés Giral |
| 4. Pruebas, análisis crítico y conclusiones | 9:00 – 12:00 | Felipe Niño |

El mínimo del video es 12 minutos, así que ninguna parte debe quedar por debajo de 3:00. Si alguien se alarga hasta unos 3:30–3:45, el total sigue por debajo de 15.

**Equipo y roles (Hito 1):**
* **Santiago Arciniegas**: arquitectura del lenguaje
* **Andrés Giral**: razonador
* **José Castellanos**: tipos y generación
* **Felipe Niño**: validación y documentación

**Antes de grabar:**
1. Abrir `~/Domus-DSL` en MPS y ejecutar *Build → Rebuild Project*.
2. Dejar abiertos:
   * `domus.structure`, `domus.editor` (`Escenario_Editor`), `domus.constraints`, `domus.typesystem` (`typeof_CondicionNumerica`, `check_Hogar_razonador`);
   * el modelo `domus.runtime` (`Analizador`, `Logica`, `Simulador`);
   * `CasaInteligente`, `DiaTipico`, `CasaOscilante` y `PruebasDomus`.
3. Tener `docs/hito1/propuesta.pdf` y `docs/teoria.md` a mano.
4. Abrir una terminal en `languages/domus.sandbox/source_gen/domus/sandbox/`.

---

## 0:00 – 3:00 · Parte 1: Planteamiento y teoría (Santiago)

| Tiempo | Pantalla | Qué se dice |
|---|---|---|
| 0:00 | PDF del Hito 1, página 1 | Presentar al equipo, la materia (Compiladores, prof. Helio Ramírez) y el dominio. "Domus es un DSL para programar hogares inteligentes que **verifica** las reglas antes de desplegarlas". Problema: las plataformas actuales (Home Assistant, IFTTT) aceptan reglas en conflicto, imposibles o que **oscilan**, y el fallo sólo se descubre en casa. |
| 0:45 | PDF §1, «¿Por qué un DSL?» | Primero, vocabulario del dominio. Segundo, y es la idea central: en Python, «¿este programa oscila?» es el **problema de la parada** (Rice), pero con estados finitos y comparaciones sensor–constante pasa a ser **decidible**. Tercero, los errores se señalan sobre la regla culpable, con contraejemplo. |
| 1:30 | PDF §2 | Leer la **pregunta de investigación** y la hipótesis: actuadores = autómatas finitos, y sensores abstraídos en regiones (clases de equivalencia), así que el espacio es finito y la verificación exhaustiva. |
| 2:10 | Tabla de `docs/teoria.md` (o diapositiva) | Mapeo MPS ↔ teoría: **Structure** = gramática abstracta / AST (BNF en PDF §3); **Editor** = sintaxis concreta proyeccional, sin parser ni ambigüedad; **Constraints** = sensibilidad al contexto (scoping); **Typesystem** = juicios de tipo y unificación; **Razonador** = lógica proposicional (FND/SAT), producto de autómatas, BFS, Tarjan, punto fijo; **Generator** = semántica operacional y compilación como homomorfismo. Dar paso a José. |

## 3:00 – 6:00 · Parte 2: Arquitectura en MPS, recorrido por el código (José)

| Tiempo | Pantalla | Qué se dice / hace |
|---|---|---|
| 3:00 | Árbol del proyecto | Módulos: `domus` (lenguaje), `domus.runtime` (razonador en Java), `domus.sandbox` (modelos válidos e inválidos) y `domus.tests`. |
| 3:10 | `domus.structure`: `Dispositivo`, `SensorNumerico`, `Regla`, `CondicionBinaria` | 27 conceptos y 3 interfaces. **Herencia**: `SensorNumerico ⊑ Sensor ⊑ Dispositivo`. **Interfaces**: `ICondicionAtomica`, `IEstadoDeActuador`. **Composición** (Habitación ⊃ dispositivos) frente a **referencia** (la regla *apunta* al sensor). Condiciones recursivas: `Condicion ::= Condicion y Condicion`. |
| 3:40 | `domus.editor`: `Regla_Editor` y luego `Escenario_Editor` | Proyección textual de la regla y **proyección tabular** del escenario (`jetbrains.mps.lang.editor.table`: fila = evento, columnas = expectativas). No hay parser: se edita el AST directamente. |
| 4:05 | `domus.constraints` (scope de `CondicionEstado.estado`) | **Scoping**: la referencia `estado` sólo ofrece los estados del actuador elegido, y los sensores sólo los del mismo hogar. Esta restricción no es libre de contexto. |
| 4:25 | `domus.typesystem`: `typeof_Cantidad`, `typeof_CondicionNumerica`, `check_CondicionNumerica_rango` | Regla de inferencia: `typeof(cantidad) :==: magnitud<u>` y unificación con el tipo del sensor; si `magnitud<ppm>` ≠ `magnitud<°C>`, hay error. Comprobación de rango físico. |
| 4:55 | `check_Hogar_razonador` | El puente: la regla de comprobación invoca al razonador y convierte cada hallazgo DOM-xx en error, advertencia o info sobre el nodo culpable. |
| 5:10 | `domus.runtime` → `Logica.dnf`, `Analizador.explorar`, `Simulador.estabilizar` | FND con De Morgan; los literales son **intervalos**, así que una conjunción es SAT si y sólo si sus intervalos son no vacíos, y de ahí sale el **testigo**. Abstracción por regiones {min, max, v−1, v, v+1} y BFS. Punto fijo: gana la mayor prioridad y, si una configuración se repite, hay oscilación (palomar). |
| 5:45 | Generator / TextGen | `Hogar` → controlador Python y `Escenario` → informe Markdown. Dar paso a Andrés. |

## 6:00 – 9:00 · Parte 3: Demostración en vivo en la Sandbox (Andrés)

Se edita `CasaInteligente` **en tiempo real**. Antes de grabar, copiar el modelo (o deshacer al final con Ctrl+Z).

| Tiempo | Pantalla | Qué se hace / dice |
|---|---|---|
| 6:00 | `CasaInteligente` sin errores | Recorrer rápido el modelo. Pasar el ratón por el nombre del hogar para ver el **conocimiento inferido**: DOM-10 (configuraciones estables; terminación garantizada), DOM-11 (estados alcanzables) y DOM-04 (precedencias). |
| 6:25 | Añadir `regla prueba prioridad 2 si comparar temperatura > 30 ppm …` | Ctrl+Espacio sólo ofrece sensores del hogar (**scoping**). Aparece **`incompatible types: magnitud<ppm> and magnitud<°C>`**. Corregir a °C. |
| 6:55 | Completar `… entonces poner aire en apagado` | Misma prioridad que `enfriar`: **DOM-03 Conflicto** con **testigo concreto** (`temperatura = 31 °C, …`). Subir la prioridad a 4: aparece **DOM-04** «'prueba' prevalece sobre 'enfriar' cuando …». Borrar la regla. |
| 7:30 | Añadir `regla ahorro prioridad 5 si aire está enfriando entonces poner aire en apagado` | **DOM-06 Oscilación**: ciclo `apagado → enfriando → apagado` con `temperatura > 28`. Es decidible porque los estados son finitos. Borrar la regla. |
| 8:05 | `DiaTipico` (tabla) | Traza DOM-21 evento a evento. Cambiar una expectativa por un estado incorrecto: **DOM-22**, el oráculo no se cumple. Deshacer. |
| 8:30 | *Make* de `domus.sandbox`, luego la terminal | `python3 CasaInteligente.py` imprime `OK esperado …` (código 0); `python3 invalidos/CasaOscilante.py temperatura=32 movimiento=0` detecta la oscilación (código 2). Dar paso a Felipe. |

## 9:00 – 12:00 · Parte 4: Pruebas, análisis crítico y conclusiones (Felipe)

Contenido en `docs/teoria.md` §7.

| Tiempo | Pantalla | Qué se dice / hace |
|---|---|---|
| 9:00 | `PruebasDomus` → *Run tests*; terminal `runtime/probar.sh`; `DiaTipico.md` | 17/17 pruebas `jetbrains.mps.lang.test` (*has error*, *has warning*, *has type*) y 19 pruebas offline del razonador. Mostrar el informe generado con la columna Oráculo ✔. |
| 9:30 | Tabla de complejidad (§7.1) | Regiones O((3k+2)^S), configuraciones O(q^A), FND O(2^\|c\|), conflictos O(R²), Tarjan O(R+E). **El exponencial es inherente**: SAT es NP-completo y la alcanzabilidad en productos de autómatas es PSPACE-completa. |
| 10:05 | Terminal: `runtime/escalabilidad.sh` (§7.2) | Regiones crecen como 8ⁿ y configuraciones como 2ⁿ. Con n = 4 se alcanza el límite y el razonador lo **declara** (DOM-13). `CasaInteligente` tarda unos 100 ms. |
| 10:35 | §7.3 Limitaciones | Explosión de estados; sin temporizadores (hipótesis de sincronía); sin modelo físico del entorno; sólo comparaciones sensor–constante enteras; el controlador no está conectado a hardware real. |
| 11:05 | §7.4 Trabajo futuro | Verificación **composicional** por componentes de Tarjan, SMT/Z3 y BDD, **autómatas temporizados**, propiedades **LTL/CTL** (`G(humo → F alarma)`), generación para Home Assistant/MQTT. |
| 11:35 | PDF §2 | **Respuesta a la pregunta:** sí. Con estados finitos y umbrales, la verificación es decidible, exhaustiva e interactiva en modelos realistas; el coste exponencial es inevitable, pero queda acotado y se declara. Cierre y agradecimiento en nombre del equipo. |
