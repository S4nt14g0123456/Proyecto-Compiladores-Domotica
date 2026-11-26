# Parte 2: Pruebas de inferencias y ensayo de la demo

**Fecha:** 25-nov-2026 · **Entorno:** Windows 11, Java 21.0.9, Python 3.14 · **Sin MPS instalado** en esta máquina.
Por eso: las pruebas Java se ejecutaron aquí. Las pruebas `jetbrains.mps.lang.test` (sección 3) **quedan por teclear y ejecutar en MPS**.

## 1. Resultados

| # | Prueba | Resultado |
|---|---|---|
| 1 | `runtime\probar.ps1` antes del cambio | ✅ 21 de 21 verificaciones |
| 2 | `runtime\probar.ps1` con la nueva sección **9. Inferencias** | ✅ **49 de 49** |
| 3 | Controlador `casa.py` generado por `GeneradorPython`: demo, argumentos, `-h`, `-i`, entradas inválidas | ✅ sin *tracebacks*. Códigos de salida: 0, 1 y 3 según el caso |
| 4 | Simulación en Java de `CasaInteligente` + `DiaTipico` y de las 3 ediciones de la demo (sección 4) | ✅ salidas esperadas confirmadas |
| 5 | `domus.tests@tests` dentro de MPS | ⏳ pendiente (no hay MPS en esta máquina) |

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
| 9h | DOM-13 | Con 4 sensores la exploración se acota: avisa de resultados parciales y no afirma terminación (no hay DOM-10) |

### Dos observaciones para el análisis crítico del video (minuto 12 a 15)

1. **DOM-12 no es lo mismo que DOM-06.** En la casa oscilante, Tarjan solo reporta `[ahorro]`, que es un auto-lazo porque lee y escribe `aire`. Pero la oscilación la producen `ahorro` **y** `calor`. La regla `calor` no está en el ciclo porque su condición solo lee un sensor. El ciclo de dependencias es una **condición necesaria** para oscilar, no la explicación completa. La simulación exhaustiva (DOM-06) es la que encuentra a todas las reglas implicadas.
2. **El límite de exploración se alcanza pronto.** `MAX_ENTRADAS = 4096 = 8⁴`: con solo 4 sensores de 2 umbrales ya se acota (DOM-13). El experimento de escalabilidad lo muestra en la fila n = 4. Esto ilustra el crecimiento exponencial del espacio de estados y la decisión de diseño de **avisar** en vez de dar un resultado falso.

## 3. Pruebas para teclear en MPS (`PruebasDomus`, modelo `domus.tests@tests`)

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

## 4. Guion de la demo en vivo (minuto 7 a 12)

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
