package domus.razonador;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Lógica de condiciones: forma normal disyuntiva (DNF) sobre literales de intervalo,
 * satisfacibilidad con testigo y evaluación (semántica denotacional de las condiciones).
 *
 * Cada literal restringe un sensor a un intervalo entero [lo, hi] o un actuador a un
 * subconjunto de sus estados. Una conjunción es satisfacible si y solo si todos sus
 * intervalos y conjuntos son no vacíos (teoría de intervalos sobre enteros: decidible en
 * tiempo lineal). La DNF puede crecer exponencialmente con el número de disyunciones,
 * por lo que se acota con LIMITE.
 */
public class Logica {
  public static final int LIMITE = 4096;
  public static final int MENOS_INF = Integer.MIN_VALUE / 4;
  public static final int MAS_INF = Integer.MAX_VALUE / 4;

  /** Indica si la última construcción de DNF se truncó por exceder LIMITE. */
  public static boolean truncado = false;

  /** Conjunción de literales (un "cubo" de la DNF). */
  public static class Conjuncion {
    public Map<Modelo.Sensor, int[]> rangos = new LinkedHashMap<Modelo.Sensor, int[]>();
    public Map<Modelo.Actuador, Set<String>> permitidos = new LinkedHashMap<Modelo.Actuador, Set<String>>();

    public Logica.Conjuncion copia() {
      Logica.Conjuncion c = new Logica.Conjuncion();
      for (Map.Entry<Modelo.Sensor, int[]> e : rangos.entrySet()) {
        c.rangos.put(e.getKey(), new int[]{e.getValue()[0], e.getValue()[1]});
      }
      for (Map.Entry<Modelo.Actuador, Set<String>> e : permitidos.entrySet()) {
        c.permitidos.put(e.getKey(), new LinkedHashSet<String>(e.getValue()));
      }
      return c;
    }

    /** Intersecta el rango del sensor con [lo, hi]; devuelve false si queda vacío. */
    public boolean restringir(Modelo.Sensor s, int lo, int hi) {
      int[] r = rangos.get(s);
      int a = (r == null ? s.minimo : r[0]);
      int b = (r == null ? s.maximo : r[1]);
      a = Math.max(a, lo);
      b = Math.min(b, hi);
      rangos.put(s, new int[]{a, b});
      return a <= b;
    }

    /** Intersecta los estados permitidos del actuador; devuelve false si queda vacío. */
    public boolean restringirEstado(Modelo.Actuador act, Set<String> estados) {
      Set<String> actual = permitidos.get(act);
      Set<String> nuevo = new LinkedHashSet<String>();
      for (String e : (actual == null ? act.estados : actual)) {
        if (estados.contains(e)) {
          nuevo.add(e);
        }
      }
      permitidos.put(act, nuevo);
      return !(nuevo.isEmpty());
    }

    /** Conjunción de dos cubos, o null si es insatisfacible. */
    public Logica.Conjuncion unir(Logica.Conjuncion otra) {
      Logica.Conjuncion c = copia();
      for (Map.Entry<Modelo.Sensor, int[]> e : otra.rangos.entrySet()) {
        if (!(c.restringir(e.getKey(), e.getValue()[0], e.getValue()[1]))) {
          return null;
        }
      }
      for (Map.Entry<Modelo.Actuador, Set<String>> e : otra.permitidos.entrySet()) {
        if (!(c.restringirEstado(e.getKey(), e.getValue()))) {
          return null;
        }
      }
      return c;
    }

    /** Un modelo concreto (testigo) de esta conjunción para los sensores. */
    public Map<Modelo.Sensor, Integer> testigoSensores(Modelo h) {
      Map<Modelo.Sensor, Integer> sigma = new LinkedHashMap<Modelo.Sensor, Integer>();
      for (Modelo.Sensor s : h.sensores) {
        int[] r = rangos.get(s);
        sigma.put(s, (r == null ? s.minimo : r[0]));
      }
      return sigma;
    }

    /** Un modelo concreto (testigo) de esta conjunción para los actuadores. */
    public Map<Modelo.Actuador, String> testigoEstados(Modelo h) {
      Map<Modelo.Actuador, String> alfa = new LinkedHashMap<Modelo.Actuador, String>();
      for (Modelo.Actuador a : h.actuadores) {
        Set<String> p = permitidos.get(a);
        if (p == null || p.contains(a.inicial)) {
          alfa.put(a, a.inicial);
        } else {
          alfa.put(a, p.iterator().next());
        }
      }
      return alfa;
    }

    /** Descripción legible del testigo restringida a las variables mencionadas. */
    public String describir() {
      StringBuilder sb = new StringBuilder();
      for (Map.Entry<Modelo.Sensor, int[]> e : rangos.entrySet()) {
        if (sb.length() > 0) {
          sb.append(", ");
        }
        sb.append(e.getKey().nombre).append(" = ").append(e.getKey().formatear(e.getValue()[0]));
      }
      for (Map.Entry<Modelo.Actuador, Set<String>> e : permitidos.entrySet()) {
        if (sb.length() > 0) {
          sb.append(", ");
        }
        Modelo.Actuador a = e.getKey();
        String est = (e.getValue().contains(a.inicial) ? a.inicial : e.getValue().iterator().next());
        sb.append(a.nombre).append(" en ").append(est);
      }
      return (sb.length() == 0 ? "cualquier entrada" : sb.toString());
    }
  }

  /** Niega un operador relacional. */
  public static String negar(String op) {
    if (op.equals("<")) {
      return ">=";
    }
    if (op.equals("<=")) {
      return ">";
    }
    if (op.equals(">")) {
      return "<=";
    }
    if (op.equals(">=")) {
      return "<";
    }
    if (op.equals("==")) {
      return "!=";
    }
    return "==";
  }

  /** DNF de la condición (negada si neg = true). Lista vacía = insatisfacible. */
  public static List<Logica.Conjuncion> dnf(Modelo.Cond c, boolean neg) {
    List<Logica.Conjuncion> res = new ArrayList<Logica.Conjuncion>();
    if (c == null) {
      if (!(neg)) {
        res.add(new Logica.Conjuncion());
      }
      return res;
    }
    if (c.tipo == Modelo.Cond.NUM) {
      String op = (neg ? negar(c.op) : c.op);
      int v = c.valor;
      if (op.equals("!=")) {
        agregarRango(res, c.sensor, MENOS_INF, v - 1);
        agregarRango(res, c.sensor, v + 1, MAS_INF);
      } else if (op.equals("<")) {
        agregarRango(res, c.sensor, MENOS_INF, v - 1);
      } else if (op.equals("<=")) {
        agregarRango(res, c.sensor, MENOS_INF, v);
      } else if (op.equals(">")) {
        agregarRango(res, c.sensor, v + 1, MAS_INF);
      } else if (op.equals(">=")) {
        agregarRango(res, c.sensor, v, MAS_INF);
      } else {
        agregarRango(res, c.sensor, v, v);
      }
      return res;
    }
    if (c.tipo == Modelo.Cond.EST) {
      Set<String> estados = new LinkedHashSet<String>();
      for (String e : c.actuador.estados) {
        if (e.equals(c.estado) != neg) {
          estados.add(e);
        }
      }
      Logica.Conjuncion k = new Logica.Conjuncion();
      if (k.restringirEstado(c.actuador, estados)) {
        res.add(k);
      }
      return res;
    }
    if (c.tipo == Modelo.Cond.NO) {
      return dnf(c.izq, !(neg));
    }
    boolean conjuntiva = (c.tipo == Modelo.Cond.Y) != neg;
    List<Logica.Conjuncion> a = dnf(c.izq, neg);
    List<Logica.Conjuncion> b = dnf(c.der, neg);
    if (!(conjuntiva)) {
      res.addAll(a);
      for (Logica.Conjuncion k : b) {
        if (res.size() >= LIMITE) {
          truncado = true;
          break;
        }
        res.add(k);
      }
      return res;
    }
    return producto(a, b);
  }

  /** Producto distributivo de dos DNF descartando cubos insatisfacibles. */
  public static List<Logica.Conjuncion> producto(List<Logica.Conjuncion> a, List<Logica.Conjuncion> b) {
    List<Logica.Conjuncion> res = new ArrayList<Logica.Conjuncion>();
    for (Logica.Conjuncion x : a) {
      for (Logica.Conjuncion y : b) {
        Logica.Conjuncion z = x.unir(y);
        if (z != null) {
          if (res.size() >= LIMITE) {
            truncado = true;
            return res;
          }
          res.add(z);
        }
      }
    }
    return res;
  }

  private static void agregarRango(List<Logica.Conjuncion> res, Modelo.Sensor s, int lo, int hi) {
    Logica.Conjuncion k = new Logica.Conjuncion();
    if (k.restringir(s, lo, hi)) {
      res.add(k);
    }
  }

  /** Testigo de satisfacibilidad de c, o null si c es una contradicción. */
  public static Logica.Conjuncion testigo(Modelo.Cond c) {
    List<Logica.Conjuncion> d = dnf(c, false);
    return (d.isEmpty() ? null : d.get(0));
  }

  /** Testigo de que c1 y c2 pueden ser verdaderas a la vez, o null. */
  public static Logica.Conjuncion testigoConjunto(Modelo.Cond c1, Modelo.Cond c2) {
    List<Logica.Conjuncion> a = dnf(c1, false);
    List<Logica.Conjuncion> b = dnf(c2, false);
    for (Logica.Conjuncion x : a) {
      for (Logica.Conjuncion y : b) {
        Logica.Conjuncion z = x.unir(y);
        if (z != null) {
          return z;
        }
      }
    }
    return null;
  }

  /** c es tautología si su negación es insatisfacible. */
  public static boolean esTautologia(Modelo.Cond c) {
    return dnf(c, true).isEmpty();
  }

  /** Semántica denotacional: [[c]](sigma, alfa) en {verdadero, falso}. */
  public static boolean evaluar(Modelo.Cond c, Map<Modelo.Sensor, Integer> sigma, Map<Modelo.Actuador, String> alfa) {
    if (c == null) {
      return true;
    }
    if (c.tipo == Modelo.Cond.NUM) {
      Integer valorSensor = sigma.get(c.sensor);
      int x = (valorSensor == null ? c.sensor.minimo : valorSensor.intValue());
      if (c.op.equals("<")) {
        return x < c.valor;
      }
      if (c.op.equals("<=")) {
        return x <= c.valor;
      }
      if (c.op.equals(">")) {
        return x > c.valor;
      }
      if (c.op.equals(">=")) {
        return x >= c.valor;
      }
      if (c.op.equals("==")) {
        return x == c.valor;
      }
      return x != c.valor;
    }
    if (c.tipo == Modelo.Cond.EST) {
      return c.estado.equals(alfa.get(c.actuador));
    }
    if (c.tipo == Modelo.Cond.Y) {
      return evaluar(c.izq, sigma, alfa) && evaluar(c.der, sigma, alfa);
    }
    if (c.tipo == Modelo.Cond.O) {
      return evaluar(c.izq, sigma, alfa) || evaluar(c.der, sigma, alfa);
    }
    return !(evaluar(c.izq, sigma, alfa));
  }

  /** Constantes con las que se compara cada sensor (para la abstracción por regiones). */
  public static void constantes(Modelo.Cond c, Map<Modelo.Sensor, Set<Integer>> acc) {
    if (c == null) {
      return;
    }
    if (c.tipo == Modelo.Cond.NUM) {
      Set<Integer> s = acc.get(c.sensor);
      if (s == null) {
        s = new LinkedHashSet<Integer>();
        acc.put(c.sensor, s);
      }
      s.add(c.valor);
    } else if (c.tipo != Modelo.Cond.EST) {
      constantes(c.izq, acc);
      constantes(c.der, acc);
    }
  }

  /** Actuadores leídos por la condición (para el grafo de dependencias). */
  public static void actuadoresLeidos(Modelo.Cond c, Set<Modelo.Actuador> acc) {
    if (c == null) {
      return;
    }
    if (c.tipo == Modelo.Cond.EST) {
      acc.add(c.actuador);
    } else if (c.tipo != Modelo.Cond.NUM) {
      actuadoresLeidos(c.izq, acc);
      actuadoresLeidos(c.der, acc);
    }
  }
}
