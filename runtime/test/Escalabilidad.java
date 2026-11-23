import domus.razonador.*;
import java.util.*;

/**
 * Experimento de escalabilidad del razonador (análisis de complejidad, docs/teoria.md §7).
 * Hogar sintético con n sensores numéricos (k umbrales cada uno) y n actuadores de 2 estados;
 * por cada par (s_i, a_i) hay dos reglas con histéresis. Ejecutar: runtime/escalabilidad.sh
 */
public class Escalabilidad {
  static Modelo hogar(int n, int k) {
    Modelo h = new Modelo("Sintetico" + n, null);
    for (int i = 0; i < n; i++) {
      Modelo.Sensor s = new Modelo.Sensor("s" + i, false, "°C", 0, 100, null);
      Modelo.Actuador a = new Modelo.Actuador("a" + i, "off", null);
      a.agregarEstado("off", null); a.agregarEstado("on", null);
      h.sensores.add(s); h.actuadores.add(a);
      for (int j = 0; j < k; j++) {
        int u = 20 + j * (60 / Math.max(1, k));
        Modelo.Regla on = new Modelo.Regla("on" + i + "_" + j, 1 + j, h.reglas.size(), Modelo.Cond.num(s, ">", u + 5, null), null);
        on.acciones.add(Modelo.Accion.poner(a, "on", null)); h.reglas.add(on);
        Modelo.Regla off = new Modelo.Regla("off" + i + "_" + j, 1 + j, h.reglas.size(), Modelo.Cond.num(s, "<", u, null), null);
        off.acciones.add(Modelo.Accion.poner(a, "off", null)); h.reglas.add(off);
      }
    }
    return h;
  }

  public static void main(String[] args) {
    System.out.println("| n sensores/actuadores | reglas | regiones de entrada | configuraciones estables | ejecuciones | tiempo (ms) | acotado |");
    System.out.println("|---|---|---|---|---|---|---|");
    for (int n = 1; n <= 6; n++) {
      Modelo h = hogar(n, 1);
      Analizador.ejecutar(h); // calentamiento JIT
      Analizador a = Analizador.ejecutar(h);
      System.out.println("| " + n + " | " + h.reglas.size() + " | " + a.numEntradas + " | " + a.estables.size() + " | " + a.numCorridas + " | " + a.milisegundos + " | " + (a.acotado ? "sí" : "no") + " |");
    }
  }
}
