package domus.razonador;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.jetbrains.mps.openapi.language.SAbstractConcept;
import org.jetbrains.mps.openapi.language.SConcept;
import org.jetbrains.mps.openapi.language.SContainmentLink;
import org.jetbrains.mps.openapi.language.SInterfaceConcept;
import org.jetbrains.mps.openapi.language.SProperty;
import org.jetbrains.mps.openapi.language.SReferenceLink;
import org.jetbrains.mps.openapi.model.SNode;

/**
 * Función de interpretación AST -> Modelo semántico. Recorre los nodos MPS de un Hogar
 * (vía la API abierta de MPS) y construye el Modelo sobre el que razona el Analizador.
 */
public class Adaptador {
  public Map<SNode, Modelo.Sensor> sensores = new HashMap<SNode, Modelo.Sensor>();
  public Map<SNode, Modelo.Actuador> actuadores = new HashMap<SNode, Modelo.Actuador>();
  public Modelo modelo;

  // ------------------------------------------------------------ acceso genérico a nodos

  public static String concepto(SNode n) {
    return n.getConcept().getName();
  }

  /** ¿El concepto del nodo es (o hereda / implementa) el concepto con ese nombre? */
  public static boolean es(SNode n, String nombre) {
    return (n != null && esConcepto(n.getConcept(), nombre));
  }

  public static boolean esConcepto(SAbstractConcept c, String nombre) {
    if (c == null) {
      return false;
    }
    if (c.getName().equals(nombre)) {
      return true;
    }
    if (c instanceof SConcept) {
      SConcept cc = (SConcept) c;
      if (esConcepto(cc.getSuperConcept(), nombre)) {
        return true;
      }
      for (SInterfaceConcept i : cc.getSuperInterfaces()) {
        if (esConcepto(i, nombre)) {
          return true;
        }
      }
    }
    if (c instanceof SInterfaceConcept) {
      for (SInterfaceConcept i : ((SInterfaceConcept) c).getSuperInterfaces()) {
        if (esConcepto(i, nombre)) {
          return true;
        }
      }
    }
    return false;
  }

  public static List<SNode> hijos(SNode n, String rol) {
    List<SNode> res = new ArrayList<SNode>();
    if (n == null) {
      return res;
    }
    for (SContainmentLink l : n.getConcept().getContainmentLinks()) {
      if (l.getName().equals(rol)) {
        for (SNode h : n.getChildren(l)) {
          res.add(h);
        }
      }
    }
    return res;
  }

  public static SNode hijo(SNode n, String rol) {
    List<SNode> l = hijos(n, rol);
    return (l.isEmpty() ? null : l.get(0));
  }

  public static SNode ref(SNode n, String rol) {
    if (n == null) {
      return null;
    }
    for (SReferenceLink l : n.getConcept().getReferenceLinks()) {
      if (l.getName().equals(rol)) {
        return n.getReferenceTarget(l);
      }
    }
    return null;
  }

  public static String prop(SNode n, String nombre) {
    if (n == null) {
      return null;
    }
    for (SProperty p : n.getConcept().getProperties()) {
      if (p.getName().equals(nombre)) {
        return n.getProperty(p);
      }
    }
    return null;
  }

  /** Nombre del literal de un enumerado (MPS lo persiste como "id/nombre"). */
  public static String literal(SNode n, String nombre, String porDefecto) {
    String v = prop(n, nombre);
    if (v == null || v.length() == 0) {
      return porDefecto;
    }
    int i = v.lastIndexOf('/');
    return (i >= 0 ? v.substring(i + 1) : v);
  }

  public static int entero(SNode n, String nombre, int porDefecto) {
    String v = prop(n, nombre);
    if (v == null || v.length() == 0) {
      return porDefecto;
    }
    try {
      return Integer.parseInt(v.trim());
    } catch (NumberFormatException e) {
      return porDefecto;
    }
  }

  public static boolean booleano(SNode n, String nombre) {
    return "true".equals(prop(n, nombre));
  }

  public static String nombre(SNode n) {
    String v = prop(n, "name");
    return (v == null ? "?" : v);
  }

  public static String simboloUnidad(String literal) {
    if (literal.equals("CELSIUS")) {
      return "°C";
    }
    if (literal.equals("PORCENTAJE")) {
      return "%";
    }
    if (literal.equals("LUX")) {
      return "lx";
    }
    if (literal.equals("PPM")) {
      return "ppm";
    }
    if (literal.equals("VATIOS")) {
      return "W";
    }
    return literal;
  }

  public static String simboloOperador(String literal) {
    if (literal.equals("MENOR")) {
      return "<";
    }
    if (literal.equals("MENOR_IGUAL")) {
      return "<=";
    }
    if (literal.equals("MAYOR_IGUAL")) {
      return ">=";
    }
    if (literal.equals("IGUAL")) {
      return "==";
    }
    if (literal.equals("DISTINTO")) {
      return "!=";
    }
    return ">";
  }

  /** Raíz Hogar asociada a un nodo (su raíz, o el hogar al que se refiere un Escenario). */
  public static SNode hogarDe(SNode n) {
    if (n == null) {
      return null;
    }
    // ancestro más cercano (no la raíz: dentro de un NodesTestCase la raíz es el caso de prueba)
    SNode x = n;
    while (x != null) {
      if (es(x, "Hogar")) {
        return x;
      }
      if (es(x, "Escenario")) {
        return ref(x, "hogar");
      }
      x = x.getParent();
    }
    return null;
  }

  /** Todos los descendientes de un nodo que son instancias del concepto dado. */
  public static List<SNode> descendientes(SNode raiz, String nombreConcepto) {
    List<SNode> res = new ArrayList<SNode>();
    if (raiz != null) {
      recolectar(raiz, nombreConcepto, res);
    }
    return res;
  }

  private static void recolectar(SNode n, String nombreConcepto, List<SNode> res) {
    for (SNode h : n.getChildren()) {
      if (es(h, nombreConcepto)) {
        res.add(h);
      }
      recolectar(h, nombreConcepto, res);
    }
  }

  // ------------------------------------------------------------ interpretación

  public static Modelo construir(SNode hogar) {
    Adaptador a = new Adaptador();
    a.interpretar(hogar);
    return a.modelo;
  }

  public void interpretar(SNode hogar) {
    modelo = new Modelo(nombre(hogar), hogar);
    for (SNode hab : hijos(hogar, "habitaciones")) {
      for (SNode d : hijos(hab, "dispositivos")) {
        if (es(d, "SensorNumerico")) {
          Modelo.Sensor s = new Modelo.Sensor(nombre(d), false, simboloUnidad(literal(d, "unidad", "CELSIUS")), entero(d, "minimo", 0), entero(d, "maximo", 0), d);
          modelo.sensores.add(s);
          sensores.put(d, s);
        } else if (es(d, "SensorBinario")) {
          Modelo.Sensor s = new Modelo.Sensor(nombre(d), true, "", 0, 1, d);
          modelo.sensores.add(s);
          sensores.put(d, s);
        } else if (es(d, "Actuador")) {
          SNode ini = ref(d, "inicial");
          List<SNode> estados = hijos(d, "estados");
          if (estados.isEmpty()) {
            continue;
          }
          String inicial = (ini != null ? nombre(ini) : nombre(estados.get(0)));
          Modelo.Actuador act = new Modelo.Actuador(nombre(d), inicial, d);
          for (SNode e : estados) {
            act.agregarEstado(nombre(e), e);
          }
          if (!(act.estados.contains(inicial))) {
            act.inicial = act.estados.get(0);
          }
          modelo.actuadores.add(act);
          actuadores.put(d, act);
        }
      }
    }
    int i = 0;
    for (SNode r : hijos(hogar, "reglas")) {
      Modelo.Cond c = condicion(hijo(r, "condicion"));
      if (c == null) {
        continue;
      }
      Modelo.Regla regla = new Modelo.Regla(nombre(r), entero(r, "prioridad", 0), i, c, r);
      for (SNode x : hijos(r, "acciones")) {
        Modelo.Accion acc = accion(x);
        if (acc != null) {
          regla.acciones.add(acc);
        }
      }
      modelo.reglas.add(regla);
      i++;
    }
  }

  /** Traduce una condición; devuelve null si está incompleta (referencias sin resolver). */
  public Modelo.Cond condicion(SNode n) {
    if (n == null) {
      return null;
    }
    if (es(n, "CondicionNumerica")) {
      Modelo.Sensor s = sensores.get(ref(n, "sensor"));
      SNode cantidad = hijo(n, "valor");
      if (s == null || cantidad == null) {
        return null;
      }
      return Modelo.Cond.num(s, simboloOperador(literal(n, "operador", "MAYOR")), entero(cantidad, "valor", 0), n);
    }
    if (es(n, "CondicionBinaria")) {
      Modelo.Sensor s = sensores.get(ref(n, "sensor"));
      if (s == null) {
        return null;
      }
      return Modelo.Cond.num(s, "==", (booleano(n, "activo") ? 1 : 0), n);
    }
    if (es(n, "CondicionEstado")) {
      Modelo.Actuador a = actuadores.get(ref(n, "actuador"));
      SNode e = ref(n, "estado");
      if (a == null || e == null || !(a.estados.contains(nombre(e)))) {
        return null;
      }
      return Modelo.Cond.est(a, nombre(e), n);
    }
    if (es(n, "CondicionNo")) {
      Modelo.Cond op = condicion(hijo(n, "operando"));
      return (op == null ? null : Modelo.Cond.no(op, n));
    }
    if (es(n, "CondicionCompuesta")) {
      Modelo.Cond izq = condicion(hijo(n, "izquierda"));
      Modelo.Cond der = condicion(hijo(n, "derecha"));
      if (izq == null || der == null) {
        return null;
      }
      return Modelo.Cond.bin((es(n, "CondicionY") ? Modelo.Cond.Y : Modelo.Cond.O), izq, der, n);
    }
    return null;
  }

  public Modelo.Accion accion(SNode n) {
    if (es(n, "AccionNotificar")) {
      String m = prop(n, "mensaje");
      return Modelo.Accion.notificar((m == null ? "" : m), n);
    }
    if (es(n, "AccionCambiarEstado")) {
      Modelo.Actuador a = actuadores.get(ref(n, "actuador"));
      SNode e = ref(n, "estado");
      if (a == null || e == null || !(a.estados.contains(nombre(e)))) {
        return null;
      }
      return Modelo.Accion.poner(a, nombre(e), n);
    }
    return null;
  }

  /** Eventos de un escenario, interpretados sobre el modelo del hogar. */
  public List<Modelo.Evento> eventos(SNode escenario) {
    List<Modelo.Evento> res = new ArrayList<Modelo.Evento>();
    for (SNode ev : hijos(escenario, "eventos")) {
      Modelo.Sensor s = sensores.get(ref(ev, "sensor"));
      if (s == null) {
        continue;
      }
      Modelo.Evento e;
      if (es(ev, "EventoBinario")) {
        e = new Modelo.Evento(s, (booleano(ev, "activo") ? 1 : 0), ev);
      } else {
        e = new Modelo.Evento(s, entero(hijo(ev, "valor"), "valor", s.minimo), ev);
      }
      for (SNode x : hijos(ev, "esperados")) {
        Modelo.Actuador a = actuadores.get(ref(x, "actuador"));
        SNode est = ref(x, "estado");
        if (a != null && est != null) {
          e.esperados.add(new Modelo.Esperado(a, nombre(est), x));
        }
      }
      res.add(e);
    }
    return res;
  }
}
