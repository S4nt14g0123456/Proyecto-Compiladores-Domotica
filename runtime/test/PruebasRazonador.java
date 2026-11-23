import domus.razonador.*;
import java.util.*;

/** Pruebas del razonador independientes de MPS (ejecutar con runtime/probar.sh). */
public class PruebasRazonador {
  static int fallos = 0;

  static void verificar(boolean c, String m) {
    System.out.println((c ? "  ok   " : "  FALLO ") + m);
    if (!c) fallos++;
  }

  static boolean tiene(Analizador a, String codigo) {
    for (Hallazgo h : a.hallazgos) if (h.codigo.equals(codigo)) return true;
    return false;
  }

  static Modelo casaBase() {
    Modelo h = new Modelo("Casa", null);
    Modelo.Sensor t = new Modelo.Sensor("temperatura", false, "°C", 0, 50, "temperatura");
    Modelo.Sensor m = new Modelo.Sensor("movimiento", true, "", 0, 1, "movimiento");
    h.sensores.add(t); h.sensores.add(m);
    Modelo.Actuador luz = new Modelo.Actuador("luz", "apagada", "luz");
    luz.agregarEstado("apagada", "luz.apagada"); luz.agregarEstado("encendida", "luz.encendida");
    Modelo.Actuador aire = new Modelo.Actuador("aire", "apagado", "aire");
    aire.agregarEstado("apagado", "aire.apagado"); aire.agregarEstado("enfriando", "aire.enfriando");
    h.actuadores.add(luz); h.actuadores.add(aire);
    regla(h, "luzOn", 1, Modelo.Cond.num(m, "==", 1, null), Modelo.Accion.poner(luz, "encendida", null));
    regla(h, "luzOff", 1, Modelo.Cond.num(m, "==", 0, null), Modelo.Accion.poner(luz, "apagada", null));
    regla(h, "calor", 2, Modelo.Cond.num(t, ">", 28, null), Modelo.Accion.poner(aire, "enfriando", null));
    regla(h, "fresco", 2, Modelo.Cond.num(t, "<=", 24, null), Modelo.Accion.poner(aire, "apagado", null));
    return h;
  }

  static Modelo.Regla regla(Modelo h, String n, int p, Modelo.Cond c, Modelo.Accion... acc) {
    Modelo.Regla r = new Modelo.Regla(n, p, h.reglas.size(), c, n);
    r.acciones.addAll(Arrays.asList(acc));
    h.reglas.add(r);
    return r;
  }

  public static void main(String[] args) {
    System.out.println("1. Modelo válido");
    Modelo h = casaBase();
    Analizador a = Analizador.ejecutar(h);
    for (Hallazgo x : a.hallazgos) System.out.println("     " + x);
    verificar(!tiene(a, "DOM-01") && !tiene(a, "DOM-03") && !tiene(a, "DOM-06") && !tiene(a, "DOM-07"), "sin errores ni estados inalcanzables");
    verificar(tiene(a, "DOM-10"), "resumen de verificación exhaustiva");
    verificar(a.estables.size() == 4, "4 configuraciones estables (2x2) -> " + a.estables.size());

    System.out.println("2. Contradicción");
    h = casaBase();
    Modelo.Sensor t = h.sensor("temperatura");
    regla(h, "imposible", 1, Modelo.Cond.bin(Modelo.Cond.Y, Modelo.Cond.num(t, ">", 30, null), Modelo.Cond.num(t, "<", 20, null), null), Modelo.Accion.notificar("x", null));
    a = Analizador.ejecutar(h);
    verificar(tiene(a, "DOM-01"), "detecta condición insatisfacible");

    System.out.println("3. Conflicto de igual prioridad");
    h = casaBase();
    t = h.sensor("temperatura");
    regla(h, "ahorro", 2, Modelo.Cond.num(t, ">", 26, null), Modelo.Accion.poner(h.actuador("aire"), "apagado", null));
    a = Analizador.ejecutar(h);
    for (Hallazgo x : a.hallazgos) if (x.esError()) System.out.println("     " + x);
    verificar(tiene(a, "DOM-03"), "detecta conflicto calor/ahorro con testigo");

    System.out.println("4. Precedencia (prioridad distinta) y regla eclipsada");
    h = casaBase();
    t = h.sensor("temperatura");
    regla(h, "ahorroFuerte", 9, Modelo.Cond.num(t, ">=", 0, null), Modelo.Accion.poner(h.actuador("aire"), "apagado", null));
    a = Analizador.ejecutar(h);
    verificar(tiene(a, "DOM-04"), "infiere precedencia");
    verificar(tiene(a, "DOM-02"), "detecta tautología");
    verificar(tiene(a, "DOM-09"), "detecta regla 'calor' eclipsada");
    verificar(tiene(a, "DOM-07"), "estado 'enfriando' inalcanzable");

    System.out.println("5. Oscilación");
    h = casaBase();
    Modelo.Actuador aire = h.actuador("aire");
    Modelo.Sensor mov = h.sensor("movimiento");
    regla(h, "ahorro", 5, Modelo.Cond.bin(Modelo.Cond.Y, Modelo.Cond.num(mov, "==", 0, null), Modelo.Cond.est(aire, "enfriando", null), null), Modelo.Accion.poner(aire, "apagado", null));
    a = Analizador.ejecutar(h);
    for (Hallazgo x : a.hallazgos) if (x.esError()) System.out.println("     " + x);
    verificar(tiene(a, "DOM-06"), "detecta oscilación calor/ahorro");
    verificar(!a.ciclosDependencia.isEmpty(), "Tarjan encuentra el ciclo de dependencias");

    System.out.println("6. Estado inalcanzable");
    h = casaBase();
    h.actuador("luz").agregarEstado("tenue", "luz.tenue");
    a = Analizador.ejecutar(h);
    verificar(tiene(a, "DOM-07"), "detecta 'tenue' inalcanzable");

    System.out.println("7. Simulación de escenario");
    h = casaBase();
    List<Modelo.Evento> ev = new ArrayList<Modelo.Evento>();
    ev.add(new Modelo.Evento(h.sensor("movimiento"), 1, null));
    ev.add(new Modelo.Evento(h.sensor("temperatura"), 31, null));
    ev.add(new Modelo.Evento(h.sensor("temperatura"), 26, null));
    ev.add(new Modelo.Evento(h.sensor("temperatura"), 20, null));
    List<Simulador.PasoTraza> traza = Simulador.simular(h, ev);
    Map<Modelo.Actuador, String> fin = traza.get(traza.size() - 1).corrida.estadoFinal;
    verificar(traza.size() == 5, "5 pasos (inicial + 4 eventos)");
    verificar("enfriando".equals(traza.get(2).corrida.estadoFinal.get(h.actuador("aire"))), "aire enfriando tras 31 °C");
    verificar("enfriando".equals(traza.get(3).corrida.estadoFinal.get(h.actuador("aire"))), "histéresis: sigue enfriando a 26 °C");
    verificar("apagado".equals(fin.get(h.actuador("aire"))) && "encendida".equals(fin.get(h.actuador("luz"))), "estado final correcto");

    System.out.println("7b. Oráculo de expectativas");
    ev.get(1).esperados.add(new Modelo.Esperado(h.actuador("aire"), "enfriando", null));
    ev.get(3).esperados.add(new Modelo.Esperado(h.actuador("luz"), "apagada", null));
    List<Hallazgo> res = Analizador.analizarEscenario(h, ev, null);
    int incumplidas = 0;
    for (Hallazgo x : res) {
      if (x.codigo.equals("DOM-22")) {
        incumplidas++;
      }
    }
    verificar(incumplidas == 1, "una expectativa incumplida (luz sigue encendida)");

    System.out.println("8. Generación");
    String py = GeneradorPython.generar(h, ev);
    verificar(py.contains("def estabilizar") && py.contains("s[\"temperatura\"] > 28") && py.contains("{\"aire\": \"enfriando\"}"), "Python generado con condiciones compiladas");
    String inf = Informe.generar(h, "Prueba", ev);
    verificar(inf.contains("MODELO CONSISTENTE"), "informe declara modelo consistente");
    if (args.length > 0) {
      try {
        java.nio.file.Files.write(java.nio.file.Paths.get(args[0], "casa.py"), py.getBytes("UTF-8"));
        java.nio.file.Files.write(java.nio.file.Paths.get(args[0], "informe.md"), inf.getBytes("UTF-8"));
      } catch (Exception e) { throw new RuntimeException(e); }
    }
    System.out.println(fallos == 0 ? "TODAS LAS PRUEBAS PASARON" : fallos + " FALLOS");
    System.exit(fallos == 0 ? 0 : 1);
  }
}
