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

  static Set<String> conjunto(String... xs) {
    return new HashSet<String>(Arrays.asList(xs));
  }

  static int cuenta(List<Hallazgo> hs, String codigo) {
    int n = 0;
    for (Hallazgo h : hs) if (h.codigo.equals(codigo)) n++;
    return n;
  }

  static int contarSeveridad(List<Hallazgo> hs, String codigo, int severidad) {
    int n = 0;
    for (Hallazgo h : hs) if (h.codigo.equals(codigo) && h.severidad == severidad) n++;
    return n;
  }

  static String mensajeDe(List<Hallazgo> hs, String codigo) {
    for (Hallazgo h : hs) if (h.codigo.equals(codigo)) return h.mensaje;
    return "";
  }

  static boolean algunMensaje(List<Hallazgo> hs, String codigo, String texto) {
    for (Hallazgo h : hs) if (h.codigo.equals(codigo) && h.mensaje.contains(texto)) return true;
    return false;
  }

  static boolean contiene(List<String> xs, String texto) {
    for (String x : xs) if (x.contains(texto)) return true;
    return false;
  }

  static boolean hayEstable(Analizador a, Modelo h, String luz, String aire) {
    for (Map<Modelo.Actuador, String> c : a.estables) {
      if (luz.equals(c.get(h.actuador("luz"))) && aire.equals(c.get(h.actuador("aire")))) return true;
    }
    return false;
  }

  static boolean hayCiclo(Analizador a, String... reglas) {
    Set<String> esperado = conjunto(reglas);
    for (List<Modelo.Regla> comp : a.ciclosDependencia) {
      Set<String> nombres = new HashSet<String>();
      for (Modelo.Regla r : comp) nombres.add(r.nombre);
      if (nombres.equals(esperado)) return true;
    }
    return false;
  }

  /** n sensores independientes, cada uno con un actuador de 2 estados y dos reglas con histéresis. */
  static Modelo hogarSensores(int n) {
    Modelo h = new Modelo("Sensores" + n, null);
    for (int i = 0; i < n; i++) {
      Modelo.Sensor s = new Modelo.Sensor("s" + i, false, "°C", 0, 100, null);
      Modelo.Actuador ac = new Modelo.Actuador("a" + i, "off", null);
      ac.agregarEstado("off", null); ac.agregarEstado("on", null);
      h.sensores.add(s); h.actuadores.add(ac);
      regla(h, "on" + i, 1, Modelo.Cond.num(s, ">", 25, null), Modelo.Accion.poner(ac, "on", null));
      regla(h, "off" + i, 1, Modelo.Cond.num(s, "<", 20, null), Modelo.Accion.poner(ac, "off", null));
    }
    return h;
  }

  /** Contador binario de n bits: cada micro-paso suma 1, así que recorre las 2^n configuraciones antes de repetir. */
  static Modelo contador(int n) {
    Modelo h = new Modelo("Contador" + n, null);
    List<Modelo.Actuador> bits = new ArrayList<Modelo.Actuador>();
    for (int i = 0; i < n; i++) {
      Modelo.Actuador b = new Modelo.Actuador("b" + i, "0", null);
      b.agregarEstado("0", null); b.agregarEstado("1", null);
      h.actuadores.add(b); bits.add(b);
    }
    for (int i = 0; i < n; i++) {
      Modelo.Cond acarreo = null; // todos los bits inferiores valen 1
      for (int j = 0; j < i; j++) {
        Modelo.Cond c = Modelo.Cond.est(bits.get(j), "1", null);
        acarreo = (acarreo == null ? c : Modelo.Cond.bin(Modelo.Cond.Y, acarreo, c, null));
      }
      for (String desde : new String[]{"0", "1"}) {
        Modelo.Cond c = Modelo.Cond.est(bits.get(i), desde, null);
        if (acarreo != null) c = Modelo.Cond.bin(Modelo.Cond.Y, acarreo, c, null);
        regla(h, "b" + i + "_" + desde, 1, c, Modelo.Accion.poner(bits.get(i), desde.equals("0") ? "1" : "0", null));
      }
    }
    return h;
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

    // ------------------------------------------------------------------
    // 9. Inferencias: se comprueba el CONTENIDO de lo deducido, no solo el código.
    System.out.println("9. Inferencias");

    System.out.println("9a. DOM-11 estados alcanzables (modelo válido)");
    h = casaBase();
    a = Analizador.ejecutar(h);
    verificar(a.alcanzables.get(h.actuador("luz")).equals(conjunto("apagada", "encendida")), "luz alcanza {apagada, encendida} -> " + a.alcanzables.get(h.actuador("luz")));
    verificar(a.alcanzables.get(h.actuador("aire")).equals(conjunto("apagado", "enfriando")), "aire alcanza {apagado, enfriando} -> " + a.alcanzables.get(h.actuador("aire")));
    verificar(cuenta(a.hallazgos, "DOM-11") == 2, "un DOM-11 por actuador");
    verificar(cuenta(a.hallazgos, "DOM-11") == contarSeveridad(a.hallazgos, "DOM-11", Hallazgo.INFO), "DOM-11 es información, no error");

    System.out.println("9b. Configuraciones estables (punto fijo)");
    verificar(hayEstable(a, h, "encendida", "enfriando") && hayEstable(a, h, "apagada", "apagado")
        && hayEstable(a, h, "encendida", "apagado") && hayEstable(a, h, "apagada", "enfriando"), "las 4 combinaciones luz x aire son estables");
    verificar(a.ciclosDependencia.isEmpty() && !tiene(a, "DOM-12"), "sin ciclos de dependencia en el modelo válido");
    verificar(mensajeDe(a.hallazgos, "DOM-10").contains("terminación garantizada"), "DOM-10 concluye terminación garantizada");

    System.out.println("9c. DOM-04 precedencia inferida (contenido)");
    h = casaBase();
    t = h.sensor("temperatura");
    regla(h, "ahorroFuerte", 9, Modelo.Cond.num(t, ">=", 0, null), Modelo.Accion.poner(h.actuador("aire"), "apagado", null));
    a = Analizador.ejecutar(h);
    verificar(contiene(a.precedencias, "'ahorroFuerte' (p=9) prevalece sobre 'calor' (p=2) para 'aire'"), "ahorroFuerte prevalece sobre calor para aire");
    verificar(!tiene(a, "DOM-03"), "prioridades distintas: no es conflicto (DOM-03)");
    verificar(a.alcanzables.get(h.actuador("aire")).equals(conjunto("apagado")), "inferencia derivada: aire solo alcanza {apagado} -> " + a.alcanzables.get(h.actuador("aire")));

    System.out.println("9d. DOM-12 ciclo de dependencias (Tarjan, contenido)");
    h = casaBase();
    aire = h.actuador("aire");
    mov = h.sensor("movimiento");
    regla(h, "ahorro", 5, Modelo.Cond.bin(Modelo.Cond.Y, Modelo.Cond.num(mov, "==", 0, null), Modelo.Cond.est(aire, "enfriando", null), null), Modelo.Accion.poner(aire, "apagado", null));
    a = Analizador.ejecutar(h);
    // 'ahorro' lee el estado de 'aire' y lo escribe: auto-lazo en el grafo de dependencias.
    // 'calor' solo lee un sensor, así que no está en ningún ciclo (aunque participe en la oscilación DOM-06).
    verificar(hayCiclo(a, "ahorro") && a.ciclosDependencia.size() == 1, "Tarjan: único ciclo = auto-lazo {ahorro} -> " + mensajeDe(a.hallazgos, "DOM-12"));
    verificar(mensajeDe(a.hallazgos, "DOM-06").contains("ahorro") && mensajeDe(a.hallazgos, "DOM-06").contains("calor"), "DOM-06 sí nombra a ambas reglas de la oscilación");
    verificar(mensajeDe(a.hallazgos, "DOM-12").contains("ver oscilaciones"), "DOM-12 remite a la oscilación detectada");
    verificar(mensajeDe(a.hallazgos, "DOM-06").contains("temperatura=29"), "DOM-06 da un testigo concreto (temperatura=29)");

    System.out.println("9e. DOM-20 oscilación durante un escenario");
    List<Modelo.Evento> evOsc = new ArrayList<Modelo.Evento>();
    evOsc.add(new Modelo.Evento(h.sensor("temperatura"), 29, null));
    List<Hallazgo> resOsc = Analizador.analizarEscenario(h, evOsc, null);
    verificar(cuenta(resOsc, "DOM-20") == 1 && mensajeDe(resOsc, "DOM-20").contains("Paso 1"), "la simulación detecta la oscilación en el paso 1");

    System.out.println("9f. DOM-21 traza paso a paso");
    h = casaBase();
    ev = new ArrayList<Modelo.Evento>();
    ev.add(new Modelo.Evento(h.sensor("movimiento"), 1, null));
    ev.add(new Modelo.Evento(h.sensor("temperatura"), 31, null));
    ev.get(1).esperados.add(new Modelo.Esperado(h.actuador("aire"), "enfriando", null));
    res = Analizador.analizarEscenario(h, ev, null);
    verificar(cuenta(res, "DOM-21") == 3, "3 pasos en la traza (inicial + 2 eventos) -> " + cuenta(res, "DOM-21"));
    verificar(algunMensaje(res, "DOM-21", "luz: apagada -> encendida"), "paso con movimiento: luz apagada -> encendida");
    verificar(algunMensaje(res, "DOM-21", "aire: apagado -> enfriando") && algunMensaje(res, "DOM-21", "1 expectativa(s) cumplida(s)"), "paso con 31 °C: aire enfría y cumple la expectativa");
    verificar(cuenta(res, "DOM-22") == 0, "sin expectativas incumplidas");

    System.out.println("9g. DOM-05 acciones contradictorias");
    h = casaBase();
    regla(h, "indecisa", 1, Modelo.Cond.num(h.sensor("movimiento"), "==", 1, null),
        Modelo.Accion.poner(h.actuador("luz"), "encendida", null), Modelo.Accion.poner(h.actuador("luz"), "apagada", null));
    a = Analizador.ejecutar(h);
    verificar(tiene(a, "DOM-05") && mensajeDe(a.hallazgos, "DOM-05").contains("indecisa"), "detecta que 'indecisa' pone luz en dos estados");

    // Cada sensor tiene 8 puntos representativos {0, 19, 20, 21, 24, 25, 26, 100}: n sensores -> 8^n entradas.
    System.out.println("9h. DOM-13 exploración acotada por entradas (5 sensores: 8^5 = 32768 > 4096)");
    h = hogarSensores(5);
    a = Analizador.ejecutar(h);
    verificar(a.acotado && tiene(a, "DOM-13") && !tiene(a, "DOM-10") && a.numEntradas == Analizador.MAX_ENTRADAS, "avisa exploración parcial en vez de afirmar terminación -> " + a.numEntradas + " entradas");

    System.out.println("9i. Borde de MAX_ENTRADAS (4 sensores: 8^4 = 4096 exactas)");
    h = hogarSensores(4);
    a = Analizador.ejecutar(h);
    verificar(!a.acotado && tiene(a, "DOM-10") && !tiene(a, "DOM-13"), "con exactamente MAX_ENTRADAS la exploración es completa (DOM-10, sin DOM-13)");
    verificar(a.numEntradas == 4096 && a.estables.size() == 16, "4096 entradas y 16 configuraciones estables -> " + a.numEntradas + ", " + a.estables.size());

    System.out.println("9j. Borde de MAX_MICROPASOS (contador binario)");
    h = contador(8); // recorre 2^8 = 256 configuraciones y vuelve a la inicial: oscilación real
    Simulador.Corrida cor = Simulador.estabilizar(h, h.entradaInicial(), h.estadoInicial());
    verificar(cor.oscila && !cor.agotado && cor.trayectoria.size() == 257, "8 bits: ciclo de 256 configuraciones = oscilación real");
    a = Analizador.ejecutar(h);
    verificar(tiene(a, "DOM-06") && !tiene(a, "DOM-13"), "8 bits: el razonador reporta DOM-06");
    h = contador(9); // necesitaría 512 micro-pasos: se agotan los 256 sin repetir configuración
    cor = Simulador.estabilizar(h, h.entradaInicial(), h.estadoInicial());
    verificar(cor.agotado && !cor.oscila && cor.trayectoria.size() == Simulador.MAX_MICROPASOS + 1, "9 bits: se agotan los micro-pasos sin repetir configuración");
    a = Analizador.ejecutar(h);
    verificar(a.acotado && tiene(a, "DOM-13") && !tiene(a, "DOM-06") && !tiene(a, "DOM-10"), "9 bits: exploración acotada (DOM-13), no oscilación (DOM-06)");
    res = Analizador.analizarEscenario(h, new ArrayList<Modelo.Evento>(), null);
    verificar(cuenta(res, "DOM-13") == 1 && cuenta(res, "DOM-20") == 0 && cuenta(res, "DOM-21") == 0, "9 bits en escenario: DOM-13 en vez de DOM-20");

    System.out.println(fallos == 0 ? "TODAS LAS PRUEBAS PASARON" : fallos + " FALLOS");
    System.exit(fallos == 0 ? 0 : 1);
  }
}
