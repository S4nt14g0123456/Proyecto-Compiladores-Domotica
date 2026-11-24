#!/usr/bin/env python3
"""Prueba los controladores Python que genera el TextGen de Domus (Parte 1 de la verificacion).

Uso:
    python probar_controladores.py <repo>
donde <repo> es la carpeta del repositorio despues de compilar con mps-make.ps1
(los .py quedan en languages/domus.sandbox/source_gen/domus/sandbox).

Comprueba:
  1. Semantica: cada modelo termina con el codigo de salida que corresponde a su caso
     (0 = todas las expectativas OK, 1 = evento rechazado, 2 = oscilacion, 3 = expectativa incumplida).
  2. Robustez: entradas mal escritas nunca producen un traceback de Python.
"""
import os
import subprocess
import sys

# (archivo, argumentos, codigo de salida esperado, descripcion)
CASOS = [
    ("CasaInteligente.py", [], 0, "demo del escenario: todas las expectativas se cumplen"),
    ("Oficina.py", [], 0, "demo del escenario: todas las expectativas se cumplen"),
    ("Invernadero.py", [], 0, "demo del escenario: todas las expectativas se cumplen"),
    ("invalidos/CasaConflictos.py", [], 3, "las reglas en conflicto incumplen expectativas"),
    ("invalidos/CasaErroresTipos.py", [], 1, "evento fuera de rango rechazado"),
    ("invalidos/CasaOscilante.py", ["temperatura=32", "movimiento=0"], 2, "oscilacion detectada en ejecucion"),
    ("CasaInteligente.py", ["temperatura=31", "movimiento=1"], 0, "eventos validos por linea de comandos"),
    ("CasaInteligente.py", ["foo=3"], 1, "sensor desconocido rechazado"),
    ("CasaInteligente.py", ["temperatura=99"], 1, "valor fuera de rango rechazado"),
    # Robustez (fallaban con traceback antes de la correccion del generador)
    ("CasaInteligente.py", ["-h"], 0, "ayuda"),
    ("CasaInteligente.py", ["temperatura"], 1, "argumento sin '='"),
    ("CasaInteligente.py", ["temperatura=abc"], 1, "valor no numerico"),
]
# (archivo, texto enviado por stdin al modo -i, codigo esperado, descripcion)
INTERACTIVOS = [
    ("CasaInteligente.py", "temperatura\ntemperatura=abc\ntemperatura=99\ntemperatura=31\n", 0,
     "modo -i: lineas invalidas se informan y la sesion continua hasta EOF"),
]


def ejecutar(carpeta, archivo, args, entrada=None):
    # -X utf8: la salida del controlador en UTF-8 aunque la consola de Windows use otra codificacion
    p = subprocess.run([sys.executable, "-I", "-X", "utf8", os.path.join(carpeta, archivo)] + args,
                       input=entrada, capture_output=True, text=True, encoding="utf-8", errors="replace",
                       timeout=60)
    return p.returncode, p.stdout + p.stderr


def main():
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    carpeta = os.path.join(sys.argv[1], "languages", "domus.sandbox", "source_gen", "domus", "sandbox")
    if not os.path.isdir(carpeta):
        print("No existe %s: compile primero con mps-make.ps1" % carpeta)
        return 2
    fallos = 0
    todos = [(a, g, c, d, None) for a, g, c, d in CASOS] + [(a, ["-i"], c, d, e) for a, e, c, d in INTERACTIVOS]
    for archivo, args, esperado, desc, entrada in todos:
        codigo, salida = ejecutar(carpeta, archivo, args, entrada)
        traza = "Traceback (most recent call last)" in salida
        ok = codigo == esperado and not traza
        fallos += 0 if ok else 1
        detalle = "" if ok else "  <- obtuvo %d%s" % (codigo, ", con traceback" if traza else "")
        print("%s %-28s %-28s esperado=%d  %s%s" % ("OK   " if ok else "FALLO", archivo, " ".join(args)[:28],
                                                  esperado, desc, detalle))
    print()
    print("RESULTADO: %d de %d casos correctos" % (len(todos) - fallos, len(todos)))
    return 1 if fallos else 0


if __name__ == "__main__":
    sys.exit(main())
