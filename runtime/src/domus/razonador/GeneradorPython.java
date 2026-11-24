package domus.razonador;

import java.util.List;

/**
 * Traduce un hogar Domus a un controlador Python 3 ejecutable que implementa la misma
 * semántica operacional que el Simulador (micro-pasos hasta punto fijo, prioridades,
 * detección de oscilaciones).
 */
public class GeneradorPython {

  public static String generar(Modelo h, List<Modelo.Evento> demo) {
    StringBuilder sb = new StringBuilder();
    sb.append("#!/usr/bin/env python3\n");
    sb.append("# -*- coding: utf-8 -*-\n");
    sb.append("\"\"\"Controlador domótico generado por Domus (JetBrains MPS) para el hogar '").append(h.nombre).append("'.\n\n");
    sb.append("Uso:\n  python3 ").append(id(h.nombre)).append(".py                 # ejecuta la demostración\n");
    sb.append("  python3 ").append(id(h.nombre)).append(".py sensor=valor ...  # aplica eventos en orden\n");
    sb.append("  python3 ").append(id(h.nombre)).append(".py -i                # modo interactivo\n\"\"\"\n");
    sb.append("import sys\n\n");

    sb.append("SENSORES = {\n");
    for (Modelo.Sensor s : h.sensores) {
      sb.append("    ").append(str(s.nombre)).append(": {\"min\": ").append(s.minimo).append(", \"max\": ").append(s.maximo);
      sb.append(", \"unidad\": ").append(str(s.binario ? "binario" : s.unidad)).append("},\n");
    }
    sb.append("}\n\n");

    sb.append("ACTUADORES = {\n");
    for (Modelo.Actuador a : h.actuadores) {
      sb.append("    ").append(str(a.nombre)).append(": {\"estados\": [");
      for (int i = 0; i < a.estados.size(); i++) {
        sb.append(i > 0 ? ", " : "").append(str(a.estados.get(i)));
      }
      sb.append("], \"inicial\": ").append(str(a.inicial)).append("},\n");
    }
    sb.append("}\n\n");

    sb.append("# Cada regla: (nombre, prioridad, condición(s, a), acciones)\n");
    sb.append("REGLAS = [\n");
    for (Modelo.Regla r : h.reglas) {
      sb.append("    (").append(str(r.nombre)).append(", ").append(r.prioridad).append(",\n");
      sb.append("     lambda s, a: ").append(expr(r.cond)).append(",\n");
      sb.append("     [");
      for (int i = 0; i < r.acciones.size(); i++) {
        Modelo.Accion x = r.acciones.get(i);
        sb.append(i > 0 ? ", " : "");
        if (x.notificacion) {
          sb.append("(\"notificar\", ").append(str(x.mensaje)).append(")");
        } else {
          sb.append("(\"poner\", ").append(str(x.actuador.nombre)).append(", ").append(str(x.estado)).append(")");
        }
      }
      sb.append("]),\n");
    }
    sb.append("]\n\n");

    sb.append(MOTOR);

    sb.append("DEMO = [\n");
    for (Modelo.Evento e : demo) {
      sb.append("    (").append(str(e.sensor.nombre)).append(", ").append(e.valor).append(", {");
      for (int i = 0; i < e.esperados.size(); i++) {
        Modelo.Esperado x = e.esperados.get(i);
        sb.append(i > 0 ? ", " : "").append(str(x.actuador.nombre)).append(": ").append(str(x.estado));
      }
      sb.append("}),\n");
    }
    sb.append("]\n\n");
    sb.append(PRINCIPAL);
    return sb.toString();
  }

  private static final String MOTOR =
      "MAX_MICROPASOS = 256\n\n\n" +
      "class Oscilacion(Exception):\n" +
      "    pass\n\n\n" +
      "def ganadoras(s, a):\n" +
      "    \"\"\"Regla de mayor prioridad habilitada para cada actuador (empate: la primera).\"\"\"\n" +
      "    habilitadas = [r for r in REGLAS if r[2](s, a)]\n" +
      "    destino = {}\n" +
      "    for act in ACTUADORES:\n" +
      "        mejor = None\n" +
      "        for r in habilitadas:\n" +
      "            for acc in r[3]:\n" +
      "                if acc[0] == \"poner\" and acc[1] == act:\n" +
      "                    if mejor is None or r[1] > mejor[0][1]:\n" +
      "                        mejor = (r, acc[2])\n" +
      "                    break\n" +
      "        if mejor:\n" +
      "            destino[act] = mejor\n" +
      "    return habilitadas, destino\n\n\n" +
      "def estabilizar(s, a, avisar=print):\n" +
      "    \"\"\"Aplica micro-pasos hasta un punto fijo; lanza Oscilacion si se repite una configuración.\"\"\"\n" +
      "    visitadas = [dict(a)]\n" +
      "    previas = set()\n" +
      "    for _ in range(MAX_MICROPASOS):\n" +
      "        habilitadas, destino = ganadoras(s, a)\n" +
      "        for r in habilitadas:\n" +
      "            if r[0] not in previas:\n" +
      "                for acc in r[3]:\n" +
      "                    if acc[0] == \"notificar\":\n" +
      "                        avisar(\"  [notificación] %s: %s\" % (r[0], acc[1]))\n" +
      "        previas = {r[0] for r in habilitadas}\n" +
      "        nuevo = dict(a)\n" +
      "        cambios = []\n" +
      "        for act, (r, est) in destino.items():\n" +
      "            if a[act] != est:\n" +
      "                nuevo[act] = est\n" +
      "                cambios.append(\"%s: %s -> %s (%s)\" % (act, a[act], est, r[0]))\n" +
      "        if not cambios:\n" +
      "            return a\n" +
      "        for c in cambios:\n" +
      "            avisar(\"  \" + c)\n" +
      "        if nuevo in visitadas:\n" +
      "            raise Oscilacion(\"el sistema oscila: \" + \", \".join(cambios))\n" +
      "        visitadas.append(nuevo)\n" +
      "        a = nuevo\n" +
      "    raise Oscilacion(\"se superó el máximo de micro-pasos\")\n\n\n" +
      "def estado_inicial():\n" +
      "    s = {n: d[\"min\"] for n, d in SENSORES.items()}\n" +
      "    a = {n: d[\"inicial\"] for n, d in ACTUADORES.items()}\n" +
      "    return s, a\n\n\n" +
      "def aplicar(s, a, sensor, valor):\n" +
      "    if sensor not in SENSORES:\n" +
      "        raise ValueError(\"sensor desconocido: %s\" % sensor)\n" +
      "    d = SENSORES[sensor]\n" +
      "    if not d[\"min\"] <= valor <= d[\"max\"]:\n" +
      "        raise ValueError(\"%s fuera de rango [%d, %d]\" % (sensor, d[\"min\"], d[\"max\"]))\n" +
      "    s[sensor] = valor\n" +
      "    return estabilizar(s, a)\n\n\n" +
      "def mostrar(a):\n" +
      "    return \", \".join(\"%s=%s\" % kv for kv in a.items())\n\n\n";

  private static final String PRINCIPAL =
      "def valor(texto):\n" +
      "    t = texto.strip().lower()\n" +
      "    if t in (\"true\", \"si\", \"sí\", \"activo\", \"on\"):\n" +
      "        return 1\n" +
      "    if t in (\"false\", \"no\", \"inactivo\", \"off\"):\n" +
      "        return 0\n" +
      "    try:\n" +
      "        return int(t)\n" +
      "    except ValueError:\n" +
      "        raise ValueError(\"valor no numérico: '%s'\" % texto.strip())\n\n\n" +
      "def leer(texto):\n" +
      "    if \"=\" not in texto:\n" +
      "        raise ValueError(\"se esperaba sensor=valor y se recibió '%s'\" % texto)\n" +
      "    n, v = texto.split(\"=\", 1)\n" +
      "    return n.strip(), valor(v)\n\n\n" +
      "def main(argv):\n" +
      "    if argv and argv[0] in (\"-h\", \"--help\"):\n" +
      "        print(__doc__)\n" +
      "        return 0\n" +
      "    s, a = estado_inicial()\n" +
      "    print(\"[0] configuración inicial\")\n" +
      "    a = estabilizar(s, a)\n" +
      "    print(\"    -> \" + mostrar(a))\n" +
      "    if argv and argv[0] == \"-i\":\n" +
      "        print(\"Escriba sensor=valor (vacío para salir)\")\n" +
      "        while True:\n" +
      "            try:\n" +
      "                linea = input(\"> \").strip()\n" +
      "            except EOFError:\n" +
      "                return 0\n" +
      "            if not linea:\n" +
      "                return 0\n" +
      "            try:\n" +
      "                n, v = leer(linea)\n" +
      "                a = aplicar(s, a, n, v)\n" +
      "            except Oscilacion as e:\n" +
      "                print(\"    !! \" + str(e))\n" +
      "                return 2\n" +
      "            except ValueError as e:\n" +
      "                print(\"    !! \" + str(e))\n" +
      "                continue\n" +
      "            print(\"    -> \" + mostrar(a))\n" +
      "    try:\n" +
      "        eventos = [leer(e) + ({},) for e in argv] if argv else DEMO\n" +
      "    except ValueError as e:\n" +
      "        print(\"    !! argumento inválido: \" + str(e))\n" +
      "        return 1\n" +
      "    fallos = 0\n" +
      "    for i, (n, v, esperado) in enumerate(eventos, 1):\n" +
      "        print(\"[%d] %s := %s\" % (i, n, v))\n" +
      "        try:\n" +
      "            a = aplicar(s, a, n, v)\n" +
      "        except Oscilacion as e:\n" +
      "            print(\"    !! \" + str(e))\n" +
      "            return 2\n" +
      "        except ValueError as e:\n" +
      "            print(\"    !! evento rechazado: \" + str(e))\n" +
      "            return 1\n" +
      "        print(\"    -> \" + mostrar(a))\n" +
      "        for act, est in esperado.items():\n" +
      "            ok = a[act] == est\n" +
      "            fallos += 0 if ok else 1\n" +
      "            print(\"    %s esperado %s = %s\" % (\"OK \" if ok else \"FALLO\", act, est))\n" +
      "    return 3 if fallos else 0\n\n\n" +
      "if __name__ == \"__main__\":\n" +
      "    sys.exit(main(sys.argv[1:]))\n";

  /** Traducción de una condición a una expresión Python (homomorfismo sobre el AST). */
  public static String expr(Modelo.Cond c) {
    if (c == null) {
      return "True";
    }
    if (c.tipo == Modelo.Cond.NUM) {
      return "s[" + str(c.sensor.nombre) + "] " + c.op + " " + c.valor;
    }
    if (c.tipo == Modelo.Cond.EST) {
      return "a[" + str(c.actuador.nombre) + "] == " + str(c.estado);
    }
    if (c.tipo == Modelo.Cond.NO) {
      return "(not " + expr(c.izq) + ")";
    }
    return "(" + expr(c.izq) + (c.tipo == Modelo.Cond.Y ? " and " : " or ") + expr(c.der) + ")";
  }

  private static String str(String s) {
    return "\"" + s.replace("\\", "\\\\").replace("\"", "\\\"") + "\"";
  }

  public static String id(String s) {
    StringBuilder sb = new StringBuilder();
    for (char ch : s.toCharArray()) {
      sb.append(Character.isLetterOrDigit(ch) ? Character.toLowerCase(ch) : '_');
    }
    return sb.toString();
  }
}
