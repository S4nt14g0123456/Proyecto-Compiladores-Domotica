# Parte 2: Pruebas de inferencias y ensayo de la demo

**Fecha:** 25-nov-2026 · **Entorno:** Windows 11, Java 21.0.9, Python 3.14 · **Sin MPS instalado** en esta máquina.
Por eso: las correcciones y las pruebas Java se hicieron y ejecutaron sobre `runtime/src`. Las mismas correcciones en el modelo `domus.runtime` (sección 3) y las pruebas `jetbrains.mps.lang.test` (sección 4) **quedan por teclear y ejecutar en MPS**.

## 1. Resultados

| # | Prueba | Resultado |
|---|---|---|
| 1 | `runtime\probar.ps1` antes del cambio | ✅ 19 de 19 verificaciones |
| 2 | `runtime\probar.ps1` con la nueva sección **9. Inferencias** y las pruebas de los dos errores de borde | ✅ **47 de 47** |
| 2b | Las mismas pruebas con el `Analizador` anterior (sin las correcciones) | ❌ 3 fallos (9i y dos de 9j): las pruebas sí detectan los errores |
| 3 | Controlador `casa.py` generado por `GeneradorPython`: demo, argumentos, `-h`, `-i`, entradas inválidas | ✅ sin *tracebacks*. Códigos de salida: 0, 1 y 3 según el caso |
| 4 | Simulación en Java de `CasaInteligente` + `DiaTipico` y de las 3 ediciones de la demo (sección 5) | ✅ salidas esperadas confirmadas |
| 5 | Correcciones tecleadas en el modelo `domus.runtime` de MPS (sección 3) | ⏳ pendiente (no hay MPS en esta máquina) |
| 6 | `domus.tests@tests` dentro de MPS (sección 4) | ⏳ pendiente; coordinar con José |

## 2. Qué cubrían las pruebas y qué se agregó

Antes, las inferencias solo se comprobaban por **presencia del código** (`tiene(a, "DOM-04")`). Faltaba verificar el contenido de lo deducido. La sección 9 de `runtime/test/PruebasRazonador.java` agrega:

| Sección | Inferencia | Qué verifica |
|---|---|---|
| 9a | DOM-11 estados alcanzables | `luz` ↦ {apagada, encendida}, `aire` ↦ {apagado, enfriando}. Un DOM-11 por actuador, con severidad INFO |
| 9b | Puntos fijos / DOM-10 | Las 4 combinaciones luz × aire son estables. Sin ciclos. "terminación garantizada" |
| 9c | DOM-04 precedencia | `'ahorroFuerte' (p=9) prevalece sobre 'calor' (p=2) para 'aire'`. No genera DOM-03. **Inferencia derivada:** `aire` solo alcanza {apagado} |
| 9d | DOM-12 Tarjan | El único ciclo es el auto-lazo {ahorro}. DOM-06 nombra a `ahorro` y a `calor`, con el testigo `temperatura=29` |
| 9e | DOM-20 | La oscilación aparece en el paso 1 de un escenario |
| 9f | DOM-21 traza | 3 pasos. `luz: apagada -> encendida`, `aire: apagado -> enfriando`, "1 expectativa(s) cumplida(s)". Sin DOM-22 |
| 9g | DOM-05 | La regla `indecisa`, que pone `luz` en dos estados, se detecta |
| 9h | DOM-13 por entradas | Con 5 sensores (8⁵ = 32768 > 4096) la exploración se acota: avisa de resultados parciales y no afirma terminación (no hay DOM-10) |
| 9i | Borde de `MAX_ENTRADAS` | Con 4 sensores (8⁴ = 4096 **exactas**) la exploración es completa: DOM-10, sin DOM-13, con 16 configuraciones estables |
| 9j | Borde de `MAX_MICROPASOS` | Contador binario de 8 bits: ciclo real de 256 configuraciones → DOM-06. De 9 bits: se agotan los 256 micro-pasos sin repetir → DOM-13 (no DOM-06), y en escenario DOM-13 en vez de DOM-20 |

### Errores de borde corregidos (`runtime/src`)

**Error 1: `Analizador.entradasRepresentativas`.** Marcaba `acotado = true` cuando había **exactamente** `MAX_ENTRADAS` combinaciones, aunque ya estuvieran todas generadas. Corrección: primero se avanza el cursor y se sale si ya no hay más combinaciones (`if (k == cursor.length) break;`). Solo después se comprueba `if (res.size() >= MAX_ENTRADAS) { acotado = true; break; }`. Efecto visible: en el experimento de escalabilidad, la fila n = 4 pasa de *acotado: sí* a *acotado: no*.

**Error 2: `Simulador.estabilizar`.** Si se agotaban los `MAX_MICROPASOS` sin repetir configuración, la corrida se marcaba como `oscila = true` y se reportaba DOM-06. Pero **no se ha demostrado** que oscile, solo que no se alcanzó a decidir. Corrección:
- `Simulador.Corrida` tiene un campo nuevo `agotado`. Al salir del bucle por límite se pone `agotado = true`, y no `oscila`.
- `Simulador.simular` detiene el escenario también si `agotado`.
- `Analizador.explorar`: si `c.agotado` → `acotado = true; continue;`. Así termina en DOM-13 y no se toma como configuración estable.
- `Analizador.analizarEscenario`: si `agotado` → advertencia DOM-13 *"se agotaron los 256 micro-pasos…"* y `continue`, en vez de DOM-20.

### Dos observaciones para el análisis crítico del video (minuto 12 a 15)

1. **DOM-12 no es lo mismo que DOM-06.** En la casa oscilante, Tarjan solo reporta `[ahorro]`, que es un auto-lazo porque lee y escribe `aire`. Pero la oscilación la producen `ahorro` **y** `calor`. La regla `calor` no está en el ciclo porque su condición solo lee un sensor. El ciclo de dependencias es una **condición necesaria** para oscilar, no la explicación completa. La simulación exhaustiva (DOM-06) es la que encuentra a todas las reglas implicadas.
2. **El límite de exploración se alcanza pronto.** Cada sensor con 2 umbrales aporta 8 puntos representativos, así que n sensores dan 8ⁿ entradas. `MAX_ENTRADAS = 4096 = 8⁴`: con 4 sensores la exploración todavía es **completa** (justo en el límite, error 1 corregido), y con 5 ya se acota (DOM-13). El experimento de escalabilidad lo muestra entre las filas n = 4 y n = 5. Esto ilustra el crecimiento exponencial del espacio de estados y la decisión de diseño de **avisar** en vez de dar un resultado falso.
3. **"No se pudo decidir" no es lo mismo que "oscila".** Con el error 2 corregido, el simulador distingue tres resultados: punto fijo, oscilación demostrada (se repitió una configuración) y no concluyente (se agotaron los micro-pasos). El contador binario lo ilustra: con 8 bits hay un ciclo de 256 configuraciones que sí se detecta, y con 9 bits el ciclo mide 512 y supera el límite. Es un ejemplo de que la exploración es decidible en teoría (el espacio es finito), pero en la práctica se acota.

## 3. Correcciones para teclear en MPS (modelo `domus.runtime`)

El TextGen y el razonador del IDE usan el modelo `domus.runtime`, no `runtime/src`. Las mismas ediciones hay que **teclearlas a mano** en el editor de MPS. Al terminar, el Java de `languages/domus.runtime/source_gen/domus/razonador/` debe coincidir con `runtime/src`.

### Antes de empezar
1. Instalar **MPS 2026.2 con el instalador `.exe` de Windows**, que trae su propio Java.
2. Abrir el proyecto **fuera de OneDrive**, por ejemplo `C:\Proyectos\ProyectoCompiladores\Proyecto-Compiladores-Domotica`, en la rama `parte2-inferencias-demo`.
3. La primera vez: clic derecho en `domus.runtime` → *Rebuild Solution*, y luego *Build → Rebuild Project*. Si aparece *Check Before Generation*, pulsar *Ignore Errors*.

### Teclas útiles del editor proyectivo
- **Ctrl+N**: *Go to Root*. Escribir `Analizador` o `Simulador` para abrir la clase.
- **Ctrl+F12**: estructura del archivo. Escribir el nombre del método para saltar a él.
- **Ctrl+W**: amplía la selección al nodo padre. Se pulsa varias veces hasta que quede resaltada **toda** la sentencia, incluido el `;` o las llaves.
- **Ctrl+Shift+↑ / ↓**: con una sentencia seleccionada, la sube o la baja una posición.
- **Enter** al final de una sentencia: crea una sentencia vacía debajo.
- **Ctrl+Espacio**: completar. Si algo sale en rojo, borrarlo y volver a escribirlo con Ctrl+Espacio.
- **Delete / Backspace** con una sentencia seleccionada: la borra. **Ctrl+Z**: deshacer.
- Guardar con **Ctrl+S** después de cada edición.

### M1. `Analizador.entradasRepresentativas`: mover la comprobación del límite
Dentro del `while (true)`, el orden actual es:
```
res.add(sigma);
if (res.size() >= MAX_ENTRADAS) { acotado = true; break; }   ← mover
int k = 0;
while (k < cursor.length) { ... }
if (k == cursor.length) { break; }
```
1. Clic sobre la palabra `if` de `if (res.size() >= MAX_ENTRADAS)`.
2. Ctrl+W hasta que quede seleccionado todo el `if` con sus llaves.
3. **Ctrl+Shift+↓ tres veces**: pasa debajo de `int k = 0;`, del `while` y del `if (k == cursor.length)`.
4. Debe quedar como **última** sentencia del `while (true)`, justo antes de su `}`.

### M2. `Simulador.Corrida`: campo nuevo
1. Ctrl+N → `Simulador`. Buscar la clase interna `Corrida` y el campo `public boolean oscila;`.
2. Cursor al final de esa línea → **Enter**.
3. Escribir `boolean`, luego un espacio y `agotado`. Si MPS lo crea como `private`, clic sobre `private`, Ctrl+Espacio → `public`.
4. Resultado: `public boolean agotado;` justo debajo de `public boolean oscila;`.

### M3. `Simulador.estabilizar`: salir por límite como "agotado"
Al final del método, después del `for`, hay:
```
c.oscila = true;
c.inicioCiclo = 0;
c.estadoFinal = alfa;
return c;
```
1. Clic sobre la palabra `oscila` de `c.oscila = true;`. Borrarla y escribir `agotado` con Ctrl+Espacio, para elegir el campo nuevo.
2. Clic en `c.inicioCiclo = 0;` → Ctrl+W hasta seleccionar la sentencia completa → **Delete**.
3. Resultado: `c.agotado = true;`, `c.estadoFinal = alfa;`, `return c;`.

**Cuidado:** solo se cambia este último bloque. El `c.oscila = true;` que está **dentro** del `if (visto >= 0)` se queda igual.

### M4. `Simulador.simular`: detener el escenario
1. Ctrl+F12 → `simular`. Buscar `if (p.corrida.oscila) {` casi al final.
2. Cursor justo después de `oscila`, dentro del paréntesis. Escribir ` ||`: MPS crea `p.corrida.oscila || ▯`.
3. En el hueco escribir `p.corrida.agotado`, usando Ctrl+Espacio en cada parte.
4. Resultado: `if (p.corrida.oscila || p.corrida.agotado) {`.

### M5. `Analizador.explorar`: tomarlo como exploración acotada
1. Ctrl+N → `Analizador`, Ctrl+F12 → `explorar`.
2. Buscar `efectivasAlguna.addAll(c.efectivas);`, cursor al final de esa línea → **Enter**.
3. Escribir `if` y Ctrl+Espacio → *if statement*. En la condición escribir `c.agotado`.
4. Dentro de las llaves: `acotado = true;` → Enter → `continue;`.
5. Resultado, justo antes de `if (c.oscila) {`:
```
if (c.agotado) {
  acotado = true;
  continue;
}
```

### M6. `Analizador.analizarEscenario`: DOM-13 en el escenario
1. Ctrl+F12 → `analizarEscenario`. Dentro del `for`, buscar `Object origen = (p.origen != null ? p.origen : origenEscenario);`.
2. Cursor al final de esa línea → **Enter** → `if` + Ctrl+Espacio. Condición: `p.corrida.agotado`.
3. Dentro de las llaves, primera sentencia (se puede copiar de la línea `res.add(new Hallazgo(Hallazgo.ERROR, "DOM-20", …` que está justo debajo y adaptarla):
```
res.add(new Hallazgo(Hallazgo.ADVERTENCIA, "DOM-13", "Paso " + p.numero + ": se agotaron los " + Simulador.MAX_MICROPASOS + " micro-pasos sin estabilizar ni repetir configuración; la simulación se detiene (resultado no concluyente).", origen));
```
   El texto entre comillas es un literal: se teclea tal cual, con los espacios, y cada `+` une las partes.
4. Enter → `continue;`.
5. El `if (p.corrida.oscila) {` que sigue debajo **no se toca**.

### Verificar
1. **Ctrl+S**, y luego clic derecho en `domus.runtime` → *Rebuild Solution*. Después, *Rebuild* de `domus.sandbox`.
2. Desde la raíz del repo, en PowerShell, comparar el Java generado con `runtime/src`:
   ```powershell
   foreach ($f in 'Analizador','Simulador') { git diff --no-index --ignore-all-space --stat "runtime/src/domus/razonador/$f.java" "languages/domus.runtime/source_gen/domus/razonador/$f.java" }
   ```
   Si no imprime nada, coinciden. Si muestra diferencias, `git diff --no-index --ignore-all-space` (sin `--stat`) indica dónde.
3. `.\runtime\probar.ps1 -Repo .` → **47 de 47**. `.\verificacion\mps-make.ps1` → `BUILD SUCCESSFUL`.
4. Guardar en git **solo** el modelo: `languages/domus.runtime/models/domus.runtime.mps`. `source_gen` está ignorado.

## 4. Pruebas para teclear en MPS (`PruebasDomus`, modelo `domus.tests@tests`)

> Coordinar con José (Parte 3, en el IDE) antes de teclearlas, para no editar el mismo modelo a la vez.

Se agregan como métodos de prueba, igual que los existentes (`test_oscilacion_detectada`, etc.). Los nodos anotados `casa`, `casaOscilante` y `escenario` **ya existen**. Los mensajes esperados se confirmaron con el razonador sobre modelos equivalentes.

En el editor: dentro de `PruebasDomus`, en la sección de métodos de prueba, *Enter* después del último método → nombre del método → cuerpo. `casa`, `casaOscilante` y `escenario` se escriben como referencias a nodo de prueba (autocompletado con Ctrl+Espacio).

```java
test_precedencia_inferida {
  int n = 0;
  foreach (Hallazgo h : Domus.hallazgos(casaOscilante)) {
    if (h.codigo.equals("DOM-04") && h.mensaje.contains("'ahorro' (p=5) prevalece sobre 'calor' (p=2) para 'aire'")) { n++; }
  }
  if (!(n == 1)) { throw new AssertionError("no se infirió la precedencia ahorro > calor"); }
}

test_estados_alcanzables {
  int n = 0;
  boolean luz = false;
  foreach (Hallazgo h : Domus.hallazgos(casa)) {
    if (h.codigo.equals("DOM-11")) {
      n++;
      if (h.mensaje.contains("'luz'") && h.mensaje.contains("apagada") && h.mensaje.contains("encendida")) { luz = true; }
    }
  }
  if (!(n == 2 && luz)) { throw new AssertionError("estados alcanzables incorrectos"); }
}

test_ciclo_dependencias_tarjan {
  boolean ciclo = false;
  foreach (Hallazgo h : Domus.hallazgos(casaOscilante)) {
    if (h.codigo.equals("DOM-12") && h.mensaje.contains("[ahorro]")) { ciclo = true; }
  }
  if (!(ciclo)) { throw new AssertionError("Tarjan no encontró el auto-lazo de 'ahorro'"); }
}

test_terminacion_inferida {
  boolean ok = false;
  foreach (Hallazgo h : Domus.hallazgos(casa)) {
    if (h.codigo.equals("DOM-10") && h.mensaje.contains("terminación garantizada")) { ok = true; }
  }
  if (!(ok)) { throw new AssertionError("no se dedujo la terminación del hogar válido"); }
}

test_traza_del_escenario {
  int pasos = 0;
  int incumplidas = 0;
  boolean enfria = false;
  foreach (Hallazgo h : Domus.hallazgosEscenario(escenario)) {
    if (h.codigo.equals("DOM-21")) { pasos++; }
    if (h.codigo.equals("DOM-22")) { incumplidas++; }
    if (h.codigo.equals("DOM-21") && h.mensaje.contains("aire: apagado -> enfriando") && h.mensaje.contains("1 expectativa(s) cumplida(s)")) { enfria = true; }
  }
  if (!(pasos == 3 && incumplidas == 1 && enfria)) { throw new AssertionError("traza del escenario incorrecta"); }
}
```

Mensajes de referencia (salida del razonador):
- `INFO [DOM-04] Precedencia inferida: 'ahorro' (p=5) prevalece sobre 'calor' (p=2) para 'aire' cuando temperatura = 29 °C, movimiento = inactivo, aire en enfriando.`
- `INFO [DOM-11] Estados alcanzables de 'luz': [apagada, encendida].`
- `INFO [DOM-12] Ciclo de dependencias entre reglas [ahorro]: se realimentan a través de los actuadores (ver oscilaciones).`
- `INFO [DOM-21] Paso 1 -> luz=apagada, aire=enfriando [aire: apagado -> enfriando]; 1 expectativa(s) cumplida(s)`
- `ERROR [DOM-22] Expectativa incumplida en el paso 2: se esperaba luz = apagada pero la semántica deja luz = encendida.`

Después: clic derecho en `domus.tests@tests` → *Run tests* (o `.\verificacion\mps-make.ps1 -Tests`). Deben pasar los 4 métodos existentes más estos 5.

## 5. Guion de la demo en vivo (minuto 7 a 12)

Todo sobre el modelo `domus.sandbox` → `CasaInteligente`. Salidas confirmadas con el razonador.

| Tiempo | Acción en la Sandbox | Qué debe mostrar |
|---|---|---|
| 7:00 | Abrir `CasaInteligente`: habitaciones, sensores con unidad, reglas con prioridad | Sin errores. Infos DOM-04 (`ahorroEnergia` p=3 > `enfriar` p=2; `incendio` p=9 > `aireLimpio` y > `ventilacionMedia`) y DOM-10: *16 configuraciones estables, 320 regiones, terminación garantizada* |
| 7:45 | **Error de tipos:** en `aireLimpio`, cambiar la unidad de `1000 ppm` a `°C` | Error de tipos `magnitud<°C>` ≠ `magnitud<ppm>`. Deshacer (Ctrl+Z) |
| 8:30 | **Conflicto:** cambiar la prioridad de `ahorroEnergia` de 3 a 2 | DOM-03 en `enfriar` y en `ahorroEnergia`, con el **testigo** *temperatura = 29 °C, movimiento = inactivo*. Explicar que es SAT con testigo. Volver a 3 |
| 9:15 | **Oscilación:** a la condición de `ahorroEnergia` agregar `y aire está en enfriando` | DOM-06: *ahorroEnergia, enfriar se disparan cíclicamente: aire: apagado -> enfriando \| aire: enfriando -> apagado*, y DOM-12 con `[ahorroEnergia]`. Deshacer |
| 10:00 | **Estado inalcanzable:** agregar el estado `turbo` a `ventilador` | Advertencia DOM-07: *ninguna regla lo establece*. Borrarlo |
| 10:30 | Abrir el escenario `DiaTipico` (proyección en **tabla**) | DOM-21 paso a paso: 9 pasos, notificaciones *CO2 elevado* y *Humo detectado*, todas las expectativas cumplidas |
| 11:00 | Cambiar una expectativa (p. ej. el último paso: `aire = enfriando`) | DOM-22 *Expectativa incumplida*. Deshacer |
| 11:20 | **Make** de `domus.sandbox` y en la terminal: | |
| | `python CasaInteligente.py` | Demo del primer escenario con `OK esperado …`. Código 0 |
| | `python CasaInteligente.py temperatura=31 movimiento=1` | `aire: apagado -> enfriando (enfriar)`, `luzSala: apagada -> encendida` |
| | `python CasaInteligente.py temperatura=abc` | `!! argumento inválido: valor no numérico: 'abc'`. Código 1, sin *traceback* |
| 11:50 | Abrir el informe `.md` generado | "MODELO CONSISTENTE" y la traza |

**Consejos para la grabación**
- Abrir el proyecto **fuera de OneDrive** y compilarlo completo **antes** de grabar (`domus.runtime` → *Rebuild Solution*, luego *Rebuild Project*).
- Tener la terminal ya ubicada en `languages\domus.sandbox\source_gen\domus\sandbox`. En Windows se usa `python`, no `python3`.
- En modo `-i`, **escribir a mano**. Si se le pasa texto por tubería (`|`) desde PowerShell 5, entra un BOM invisible y la primera línea sale como *sensor desconocido*.
- Ensayar cada edición con su Ctrl+Z: el razonador se recalcula al editar y conviene dejarle un segundo.
