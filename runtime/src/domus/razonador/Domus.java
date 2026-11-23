package domus.razonador;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import jetbrains.mps.scope.ListScope;
import jetbrains.mps.scope.Scope;
import org.jetbrains.mps.openapi.model.SNode;

/**
 * Fachada que usan los aspectos del lenguaje (constraints, typesystem, textGen).
 * Todos los métodos son estáticos y reciben nodos MPS.
 */
public class Domus {
  private static final Map<SNode, Object[]> CACHE = new WeakHashMap<SNode, Object[]>();

  // ------------------------------------------------------------ razonador

  /** Hallazgos del razonador sobre un hogar (con caché por firma del modelo). */
  public static List<Hallazgo> hallazgos(SNode hogar) {
    try {
      Modelo m = Adaptador.construir(hogar);
      String firma = firma(m);
      synchronized (CACHE) {
        Object[] previo = CACHE.get(hogar);
        if (previo != null && previo[0].equals(firma)) {
          return (List<Hallazgo>) previo[1];
        }
      }
      List<Hallazgo> res = Analizador.ejecutar(m).hallazgos;
      synchronized (CACHE) {
        CACHE.put(hogar, new Object[]{firma, res});
      }
      return res;
    } catch (RuntimeException e) {
      List<Hallazgo> res = new ArrayList<Hallazgo>();
      res.add(new Hallazgo(Hallazgo.ADVERTENCIA, "DOM-99", "El razonador no pudo analizar el modelo: " + e, hogar));
      return res;
    }
  }

  /** Hallazgos de la simulación de un escenario (estado tras cada evento, oscilaciones). */
  public static List<Hallazgo> hallazgosEscenario(SNode escenario) {
    List<Hallazgo> res = new ArrayList<Hallazgo>();
    SNode hogar = Adaptador.ref(escenario, "hogar");
    if (hogar == null) {
      return res;
    }
    try {
      Adaptador a = new Adaptador();
      a.interpretar(hogar);
      return Analizador.analizarEscenario(a.modelo, a.eventos(escenario), escenario);
    } catch (RuntimeException e) {
      res.add(new Hallazgo(Hallazgo.ADVERTENCIA, "DOM-99", "El simulador no pudo ejecutar el escenario: " + e, escenario));
      return res;
    }
  }

  /** Nodo MPS donde se debe mostrar el hallazgo. */
  public static SNode nodo(Hallazgo h) {
    return (SNode) h.origen;
  }

  /** Huella del modelo semántico + identidades de nodos (invalida la caché al editar). */
  public static String firma(Modelo m) {
    StringBuilder sb = new StringBuilder();
    for (Modelo.Sensor s : m.sensores) {
      sb.append(s.nombre).append(s.minimo).append(':').append(s.maximo).append(s.unidad).append(id(s.origen)).append(';');
    }
    for (Modelo.Actuador a : m.actuadores) {
      sb.append(a.nombre).append(a.estados).append(a.inicial).append(id(a.origen));
      for (Object o : a.origenEstados.values()) {
        sb.append(id(o));
      }
      sb.append(';');
    }
    for (Modelo.Regla r : m.reglas) {
      sb.append(r.nombre).append(r.prioridad).append(r.cond).append(r.acciones).append(id(r.origen));
      for (Modelo.Accion x : r.acciones) {
        sb.append(id(x.origen));
      }
      sb.append(';');
    }
    return sb.toString();
  }

  private static String id(Object o) {
    return (o instanceof SNode ? String.valueOf(((SNode) o).getNodeId()) : "");
  }

  // ------------------------------------------------------------ generación

  /** Informe Markdown (deducciones + traza) para un escenario. */
  public static String informe(SNode escenario) {
    SNode hogar = Adaptador.ref(escenario, "hogar");
    if (hogar == null) {
      return "# Escenario sin hogar\n";
    }
    Adaptador a = new Adaptador();
    a.interpretar(hogar);
    return Informe.generar(a.modelo, Adaptador.nombre(escenario), a.eventos(escenario));
  }

  /** Controlador Python ejecutable; usa como demostración el primer escenario del modelo. */
  public static String python(SNode hogar) {
    Adaptador a = new Adaptador();
    a.interpretar(hogar);
    List<Modelo.Evento> demo = new ArrayList<Modelo.Evento>();
    if (hogar.getModel() != null) {
      for (SNode raiz : hogar.getModel().getRootNodes()) {
        if (Adaptador.es(raiz, "Escenario") && Adaptador.ref(raiz, "hogar") == hogar) {
          demo = a.eventos(raiz);
          break;
        }
      }
    }
    return GeneradorPython.generar(a.modelo, demo);
  }

  /** Nombre del archivo Python generado para un hogar. */
  public static String archivoPython(SNode hogar) {
    return GeneradorPython.id(Adaptador.nombre(hogar));
  }

  // ------------------------------------------------------------ alcances (scoping)

  /** Estados válidos para la referencia 'estado' / 'inicial': los del actuador en contexto. */
  public static Scope estados(SNode contexto) {
    SNode n = contexto;
    while (n != null) {
      if (Adaptador.es(n, "Actuador")) {
        return ListScope.forNamedElements(Adaptador.hijos(n, "estados"));
      }
      if (Adaptador.es(n, "IEstadoDeActuador")) {
        SNode act = Adaptador.ref(n, "actuador");
        return ListScope.forNamedElements(Adaptador.hijos(act, "estados"));
      }
      n = n.getParent();
    }
    return ListScope.forNamedElements(new ArrayList<SNode>());
  }

  /** Dispositivos de un concepto dado declarados en el hogar del contexto. */
  public static Scope dispositivos(SNode contexto, String concepto) {
    return ListScope.forNamedElements(Adaptador.descendientes(Adaptador.hogarDe(contexto), concepto));
  }

  public static Scope sensoresNumericos(SNode contexto) {
    return dispositivos(contexto, "SensorNumerico");
  }

  public static Scope sensoresBinarios(SNode contexto) {
    return dispositivos(contexto, "SensorBinario");
  }

  public static Scope actuadores(SNode contexto) {
    return dispositivos(contexto, "Actuador");
  }

  /** Presentación de un tipo del dominio, p. ej. "magnitud<°C>" (usada en errores de tipo). */
  public static String presentacionTipo(SNode tipo) {
    return "magnitud<" + Adaptador.simboloUnidad(Adaptador.literal(tipo, "unidad", "CELSIUS")) + ">";
  }

  // ------------------------------------------------------------ validaciones estáticas

  /** Error si la cantidad de una comparación o evento está fuera del rango del sensor. */
  public static String errorRango(SNode nodo) {
    SNode sensor = Adaptador.ref(nodo, "sensor");
    SNode cantidad = Adaptador.hijo(nodo, "valor");
    if (sensor == null || cantidad == null || !(Adaptador.es(sensor, "SensorNumerico"))) {
      return null;
    }
    int v = Adaptador.entero(cantidad, "valor", 0);
    int lo = Adaptador.entero(sensor, "minimo", 0);
    int hi = Adaptador.entero(sensor, "maximo", 0);
    if (v < lo || v > hi) {
      return "Valor fuera de dominio: " + v + " no pertenece al rango [" + lo + ", " + hi + "] del sensor '" + Adaptador.nombre(sensor) + "'.";
    }
    return null;
  }

  /** Error si el rango de un sensor numérico está vacío. */
  public static String errorRangoSensor(SNode sensor) {
    int lo = Adaptador.entero(sensor, "minimo", 0);
    int hi = Adaptador.entero(sensor, "maximo", 0);
    if (lo > hi) {
      return "Rango vacío: el mínimo (" + lo + ") es mayor que el máximo (" + hi + ").";
    }
    return null;
  }

  /** Error si otro elemento del mismo hogar tiene el mismo nombre. */
  public static String errorNombreDuplicado(SNode elemento) {
    SNode raiz = Adaptador.hogarDe(elemento);
    if (raiz == null) {
      return null;
    }
    String nombre = Adaptador.nombre(elemento);
    for (SNode otro : Adaptador.descendientes(raiz, "IElementoHogar")) {
      if (otro != elemento && Adaptador.nombre(otro).equals(nombre)) {
        return "Nombre duplicado: ya existe otro elemento llamado '" + nombre + "' en este hogar.";
      }
    }
    return null;
  }

  /** Error si un actuador declara dos estados con el mismo nombre. */
  public static String errorEstadoDuplicado(SNode estado) {
    SNode actuador = estado.getParent();
    for (SNode otro : Adaptador.hijos(actuador, "estados")) {
      if (otro != estado && Adaptador.nombre(otro).equals(Adaptador.nombre(estado))) {
        return "Estado duplicado: '" + Adaptador.nombre(estado) + "' ya está declarado en este actuador.";
      }
    }
    return null;
  }
}
