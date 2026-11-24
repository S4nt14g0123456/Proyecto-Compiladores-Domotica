# Parte 1: Compilación reproducible y TextGen

**Responsable:** Felipe Niño (co-responsable del TextGen)
**Fecha:** 24-nov-2026 · **Entorno:** Windows 11, MPS 2026.2 (build 262.11879.701), JBR 25.0.4, Python 3.12

## 1. Resultados

| # | Prueba | Resultado |
|---|---|---|
| 1 | Compilar desde cero (copia limpia, sin `source_gen`/`classes_gen`) con `verificacion\mps-make.ps1` | ✅ `BUILD SUCCESSFUL` en 173 s |
| 2 | Comparar los `.py`/`.md` generados aquí con los que generó Santiago | ✅ **idénticos byte a byte**: la generación es reproducible en otra máquina y otro sistema operativo |
| 3 | `runtime\probar.ps1`: pruebas unitarias del razonador | ✅ 19 de 19 |
| 4 | `verificacion\probar_controladores.py`: semántica de los controladores (códigos de salida) | ✅ 9 de 9 casos de semántica |
| 5 | `verificacion\probar_controladores.py`: robustez ante entradas mal escritas | ❌ antes: **4 de 4 fallaban con traceback** (hallazgo H1) → ✅ **después de la corrección: 13 de 13** |
| 6 | Abrir el proyecto en el IDE de MPS 2026.2 | ✅ con dos condiciones descubiertas (ver «Notas para el equipo») |

### Hallazgo H1: el controlador generado se cae ante entradas mal escritas

| Entrada | Antes (código generado actual) | Después de la corrección |
|---|---|---|
| `CasaInteligente.py -h` | `IndexError` (traceback) | muestra la ayuda, código 0 |
| `CasaInteligente.py temperatura` | `IndexError` (traceback) | `!! argumento inválido: se esperaba sensor=valor…`, código 1 |
| `CasaInteligente.py temperatura=abc` | `ValueError` (traceback) | `!! argumento inválido: valor no numérico: 'abc'`, código 1 |
| `-i` con una línea sin `=`, un valor no numérico o fuera de rango | traceback, la sesión termina | se informa el error y la sesión continúa |
| `-i` y Ctrl+Z / fin de entrada | `EOFError` (traceback) | termina limpio, código 0 |

**Causa:** la plantilla `PRINCIPAL` de `GeneradorPython` (en el modelo `domus.runtime`) hace `e.split("=")[1]` e `int(t)` sin validar, y el modo `-i` no captura excepciones.

**Corrección (hecha, 24-nov-2026):** se tecleó a mano en el editor de MPS, dentro del literal `PRINCIPAL` de `GeneradorPython` (modelo `domus.runtime`), en 6 ediciones verificadas una por una (sección 2). Se aplicó la misma corrección a la copia de referencia `runtime/src/domus/razonador/GeneradorPython.java`. Resultados:
- El literal tecleado en MPS es idéntico, carácter por carácter, al validado (2330 caracteres).
- El Java que genera MPS y `runtime/src` coinciden.
- `probar_controladores.py`: **13 de 13**. `probar.ps1`: **19 de 19**.

### Notas para el equipo (descubiertas al abrir el proyecto en el IDE)

1. **No abrir el proyecto desde una carpeta de OneDrive.** Allí MPS 2026.2 carga los módulos pero la vista lógica los muestra vacíos y *Go to Root* no encuentra nada. Copiado a `C:\Users\<usuario>\MPSProjects\Domotica`, funcionó al instante.
2. **La primera compilación después de clonar va en este orden:** clic derecho en `domus.runtime` → *Rebuild Solution*, y después *Rebuild Project*. Si se usa primero *«Rebuild and deploy listed languages»*, el lenguaje `domus` falla con 25 errores `package domus.razonador does not exist`, porque `domus.runtime` aún no está compilado.
3. En *Check Before Generation*, mientras no esté todo compilado, el *Model Checker* reporta unos 200 falsos positivos: se puede pulsar **Ignore Errors**.
4. En Windows conviene el **instalador `.exe`** de MPS. El zip multiplataforma no trae JBR ni las librerías nativas de Windows y falla al abrir la interfaz.

## 2. Guía: corregir `GeneradorPython` a mano en MPS 2026.2

El TextGen de MPS usa el modelo `domus.runtime`, no `runtime/src`. Por eso la corrección se escribe en el editor de MPS, como pidió el profesor.

**Importante:** en el modelo MPS, `PRINCIPAL` es **un único literal de texto** de unos 1550 caracteres, en una sola línea (`"def valor(texto):\n    t = …"`), no una cadena de literales unidos con `+`. La corrección consiste en **4 inserciones y 2 reemplazos dentro de ese literal**.

### Cómo moverse y escribir dentro del literal

- **Ctrl+F** abre la búsqueda del editor. Escribe el texto **sin comillas iniciales**, por ejemplo `return int(t)`, y pulsa Enter: MPS resalta la coincidencia. Haz **clic justo en el punto indicado** (o pulsa Esc y muévete con las flechas ← →).
- Dentro del literal, `\n` y `\"` se escriben **tal cual**: barra invertida y luego `n`, o barra invertida y luego comillas. Son caracteres normales del literal.
- **Fin** / **Inicio** saltan al final o al principio de la línea. Como el literal es una sola línea, mejor usa Ctrl+F para ubicarte.
- Para **reemplazar** un fragmento: clic al inicio, **Mayús + →** hasta el final del fragmento, y escribe el texto nuevo, que sustituye la selección.
- Respeta **exactamente los espacios** (4, 8, 12 o 16): en Python la indentación es parte del programa.
- Guarda con **Ctrl+S** después de cada edición y comprueba el literal antes de pasar a la siguiente.

### Las 6 ediciones (en este orden)

**E1. Insertar antes de `return int(t)`.** Busca `return int(t)`. Pon el cursor **justo antes de la `r`** de `return` (los 4 espacios previos se quedan). Escribe:
```
try:\n        
```
(son `try:`, `\n` y **8 espacios**)

**E2. Insertar después de `return int(t)\n`.** El cursor debe quedar después de `return int(t)\n`, justo antes de `\n\ndef main`. Escribe:
```
    except ValueError:\n        raise ValueError(\"valor no numérico: '%s'\" % texto.strip())\n
```

**E3. Insertar antes de `def main(argv):`.** Busca `def main(argv):` y pon el cursor **justo antes de la `d`**. Escribe:
```
def leer(texto):\n    if \"=\" not in texto:\n        raise ValueError(\"se esperaba sensor=valor y se recibió '%s'\" % texto)\n    n, v = texto.split(\"=\", 1)\n    return n.strip(), valor(v)\n\n\n
```

**E4. Insertar después de `def main(argv):\n`.** Cursor justo después de `def main(argv):\n`, antes de `    s, a = estado_inicial()`. Escribe:
```
    if argv and argv[0] in (\"-h\", \"--help\"):\n        print(__doc__)\n        return 0\n
```

**E5. Modo interactivo (tres partes).**
- E5a: busca `linea = input` y pon el cursor **justo antes de la `l`** de `linea`. Escribe `try:\n                ` (son `try:`, `\n` y **16 espacios**).
- E5b: el cursor debe quedar después de `.strip()\n` de esa misma línea, antes de `            if not linea:`. Escribe:
```
            except EOFError:\n                return 0\n
```
- E5c: busca `n, v = linea.split`. Selecciona **desde la `n`** hasta **justo después de** `valor(v))\n` (incluye la línea `a = aplicar(s, a, n.strip(), valor(v))\n` completa). Escribe en su lugar:
```
try:\n                n, v = leer(linea)\n                a = aplicar(s, a, n, v)\n            except Oscilacion as e:\n                print(\"    !! \" + str(e))\n                return 2\n            except ValueError as e:\n                print(\"    !! \" + str(e))\n                continue\n
```

**E6. Argumentos de la línea de comandos.** Busca `eventos = [(e.split`. Selecciona **desde la `e`** de `eventos` hasta **justo después de** `if argv else DEMO\n`. Escribe en su lugar:
```
try:\n        eventos = [leer(e) + ({},) for e in argv] if argv else DEMO\n    except ValueError as e:\n        print(\"    !! argumento inválido: \" + str(e))\n        return 1\n
```

### Verificar

1. **Ctrl+S** en MPS. Después de cada edición se comparó el literal `PRINCIPAL` del modelo con el resultado esperado.
2. Clic derecho en `domus.runtime` → **Rebuild Solution**, y después en `domus.sandbox` → **Rebuild Solution** (regenera los `.py`).
3. Desde la raíz del repo:
   ```powershell
   python verificacion\probar_controladores.py .
   ```
   Debe decir **RESULTADO: 13 de 13 casos correctos**.

## 3. Aporte al repo (commit de la Parte 1)

| Archivo | Cambio |
|---|---|
| `verificacion/build-mps.xml` | **nuevo**: compilación por consola con las tareas Ant de MPS 2026.2 |
| `verificacion/mps-make.ps1` | **nuevo**: lanzador para Windows; detecta MPS y el JBR |
| `verificacion/probar_controladores.py` | **nuevo**: 13 casos de semántica y robustez de los `.py` generados |
| `runtime/probar.ps1` | **nuevo**: versión Windows de `probar.sh` (19 pruebas + escalabilidad) |
| `runtime/src/domus/razonador/GeneradorPython.java` | corrección H1 (copia de referencia) |
| `languages/domus.runtime/models/domus.runtime.mps` | corrección H1, **tecleada a mano en MPS** (paso 2) |
| `README.md` | sección «Compilar y probar sin abrir MPS» y filas nuevas en la tabla de estructura |
| `.gitignore` | ignora `verificacion/reportes/` |

Mensaje de commit sugerido:

```
verificacion: compilacion por consola con MPS 2026.2 y pruebas de controladores

- build-mps.xml + mps-make.ps1: make del proyecto sin abrir el IDE
- probar_controladores.py: 13 casos (semantica y robustez) sobre los .py generados
- runtime/probar.ps1: pruebas del razonador en Windows
- GeneradorPython: el controlador generado ya no termina en traceback ante
  argumentos mal escritos (-h, sensor sin '=', valor no numerico) ni en modo -i
```
