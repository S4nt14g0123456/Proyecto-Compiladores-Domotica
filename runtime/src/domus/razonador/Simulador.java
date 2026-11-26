package domus.razonador;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Semántica operacional (de pasos pequeños) de un hogar Domus.
 *
 * Configuración: (sigma, alfa) con sigma: Sensores -> Z y alfa: Actuadores -> Estados.
 * Micro-paso:  (sigma, alfa) -> (sigma, alfa') donde, para cada actuador a, alfa'(a) es el
 * estado indicado por la regla habilitada de mayor prioridad que actúa sobre a (empate:
 * la declarada primero); si ninguna lo toca, alfa'(a) = alfa(a).
 * Macro-paso: tras un evento externo se aplican micro-pasos hasta un punto fijo
 * (alfa' = alfa). Como el conjunto de alfas es finito, o se alcanza un punto fijo o se
 * repite una configuración: en ese caso hay una OSCILACIÓN (ciclo infinito).
 */
public class Simulador {
  public static final int MAX_MICROPASOS = 256;

  /** Resultado de estabilizar el sistema a partir de una configuración. */
  public static class Corrida {
    public Map<Modelo.Actuador, String> estadoFinal;
    public boolean oscila;
    /** Se agotaron los MAX_MICROPASOS sin punto fijo ni configuración repetida: no se sabe si oscila. */
    public boolean agotado;
    /** Secuencia de configuraciones visitadas (la primera es la de partida). */
    public List<Map<Modelo.Actuador, String>> trayectoria = new ArrayList<Map<Modelo.Actuador, String>>();
    /** Reglas que produjeron un cambio en cada micro-paso. */
    public List<List<Modelo.Regla>> disparos = new ArrayList<List<Modelo.Regla>>();
    /** Índice de la trayectoria donde empieza el ciclo (si oscila). */
    public int inicioCiclo = -1;
    public Set<Modelo.Regla> habilitadas = new LinkedHashSet<Modelo.Regla>();
    public Set<Modelo.Regla> efectivas = new LinkedHashSet<Modelo.Regla>();
    public List<String> notificaciones = new ArrayList<String>();

    /** Reglas que intervienen en el ciclo de oscilación. */
    public Set<Modelo.Regla> reglasDelCiclo() {
      Set<Modelo.Regla> r = new LinkedHashSet<Modelo.Regla>();
      if (oscila) {
        for (int i = inicioCiclo; i < disparos.size(); i++) {
          r.addAll(disparos.get(i));
        }
      }
      return r;
    }
  }

  /** Reglas habilitadas en (sigma, alfa). */
  public static List<Modelo.Regla> habilitadas(Modelo h, Map<Modelo.Sensor, Integer> sigma, Map<Modelo.Actuador, String> alfa) {
    List<Modelo.Regla> res = new ArrayList<Modelo.Regla>();
    for (Modelo.Regla r : h.reglas) {
      if (Logica.evaluar(r.cond, sigma, alfa)) {
        res.add(r);
      }
    }
    return res;
  }

  /** Regla ganadora para cada actuador entre las habilitadas (resolución por prioridad). */
  public static Map<Modelo.Actuador, Modelo.Regla> ganadoras(Modelo h, List<Modelo.Regla> habilitadas) {
    Map<Modelo.Actuador, Modelo.Regla> g = new LinkedHashMap<Modelo.Actuador, Modelo.Regla>();
    for (Modelo.Actuador a : h.actuadores) {
      Modelo.Regla mejor = null;
      for (Modelo.Regla r : habilitadas) {
        if (r.estadoPara(a) != null) {
          if (mejor == null || r.prioridad > mejor.prioridad) {
            mejor = r;
          }
        }
      }
      if (mejor != null) {
        g.put(a, mejor);
      }
    }
    return g;
  }

  /** Aplica micro-pasos hasta un punto fijo o hasta detectar una oscilación. */
  public static Simulador.Corrida estabilizar(Modelo h, Map<Modelo.Sensor, Integer> sigma, Map<Modelo.Actuador, String> alfaInicial) {
    Simulador.Corrida c = new Simulador.Corrida();
    Map<Modelo.Actuador, String> alfa = new LinkedHashMap<Modelo.Actuador, String>(alfaInicial);
    c.trayectoria.add(alfa);
    Set<Modelo.Regla> habilitadasAntes = new LinkedHashSet<Modelo.Regla>();
    for (int paso = 0; paso < MAX_MICROPASOS; paso++) {
      List<Modelo.Regla> hab = habilitadas(h, sigma, alfa);
      c.habilitadas.addAll(hab);
      for (Modelo.Regla r : hab) {
        if (r.notifica() && !(habilitadasAntes.contains(r))) {
          for (Modelo.Accion x : r.acciones) {
            if (x.notificacion) {
              c.notificaciones.add(r.nombre + ": " + x.mensaje);
            }
          }
          c.efectivas.add(r);
        }
      }
      habilitadasAntes = new LinkedHashSet<Modelo.Regla>(hab);
      Map<Modelo.Actuador, Modelo.Regla> g = ganadoras(h, hab);
      Map<Modelo.Actuador, String> nuevo = new LinkedHashMap<Modelo.Actuador, String>(alfa);
      List<Modelo.Regla> cambios = new ArrayList<Modelo.Regla>();
      for (Map.Entry<Modelo.Actuador, Modelo.Regla> e : g.entrySet()) {
        c.efectivas.add(e.getValue());
        String destino = e.getValue().estadoPara(e.getKey());
        if (!(destino.equals(alfa.get(e.getKey())))) {
          nuevo.put(e.getKey(), destino);
          if (!(cambios.contains(e.getValue()))) {
            cambios.add(e.getValue());
          }
        }
      }
      if (cambios.isEmpty()) {
        c.estadoFinal = alfa;
        return c;
      }
      c.disparos.add(cambios);
      int visto = c.trayectoria.indexOf(nuevo);
      c.trayectoria.add(nuevo);
      if (visto >= 0) {
        c.oscila = true;
        c.inicioCiclo = visto;
        c.estadoFinal = nuevo;
        return c;
      }
      alfa = nuevo;
    }
    c.agotado = true;
    c.estadoFinal = alfa;
    return c;
  }

  /** Describe una configuración de actuadores, p. ej. "luz=encendida, aire=apagado". */
  public static String describir(Map<Modelo.Actuador, String> alfa) {
    StringBuilder sb = new StringBuilder();
    for (Map.Entry<Modelo.Actuador, String> e : alfa.entrySet()) {
      if (sb.length() > 0) {
        sb.append(", ");
      }
      sb.append(e.getKey().nombre).append("=").append(e.getValue());
    }
    return sb.toString();
  }

  /** Describe una entrada de sensores. */
  public static String describirEntrada(Map<Modelo.Sensor, Integer> sigma) {
    StringBuilder sb = new StringBuilder();
    for (Map.Entry<Modelo.Sensor, Integer> e : sigma.entrySet()) {
      if (sb.length() > 0) {
        sb.append(", ");
      }
      sb.append(e.getKey().nombre).append("=").append(e.getKey().formatear(e.getValue()));
    }
    return sb.toString();
  }

  /** Cambios entre dos configuraciones, p. ej. "luz: apagada -> encendida". */
  public static String diferencias(Map<Modelo.Actuador, String> antes, Map<Modelo.Actuador, String> despues) {
    StringBuilder sb = new StringBuilder();
    for (Map.Entry<Modelo.Actuador, String> e : despues.entrySet()) {
      String previo = antes.get(e.getKey());
      if (!(e.getValue().equals(previo))) {
        if (sb.length() > 0) {
          sb.append("; ");
        }
        sb.append(e.getKey().nombre).append(": ").append(previo).append(" -> ").append(e.getValue());
      }
    }
    return sb.toString();
  }

  /** Un paso registrado de la simulación de un escenario. */
  public static class PasoTraza {
    public int numero;
    public String evento;
    public Modelo.Evento ev;
    public Map<Modelo.Sensor, Integer> entrada;
    public Simulador.Corrida corrida;
    public Map<Modelo.Actuador, String> antes;
    public Object origen;
  }

  /** Ejecuta un escenario completo: estabilización inicial y un macro-paso por evento. */
  public static List<Simulador.PasoTraza> simular(Modelo h, List<Modelo.Evento> eventos) {
    List<Simulador.PasoTraza> traza = new ArrayList<Simulador.PasoTraza>();
    Map<Modelo.Sensor, Integer> sigma = h.entradaInicial();
    Map<Modelo.Actuador, String> alfa = h.estadoInicial();
    for (int i = 0; i <= eventos.size(); i++) {
      Simulador.PasoTraza p = new Simulador.PasoTraza();
      p.numero = i;
      if (i == 0) {
        p.evento = "(configuración inicial)";
      } else {
        Modelo.Evento ev = eventos.get(i - 1);
        sigma.put(ev.sensor, ev.valor);
        p.evento = ev.toString();
        p.origen = ev.origen;
        p.ev = ev;
      }
      p.entrada = new LinkedHashMap<Modelo.Sensor, Integer>(sigma);
      p.antes = alfa;
      p.corrida = estabilizar(h, sigma, alfa);
      traza.add(p);
      alfa = p.corrida.estadoFinal;
      if (p.corrida.oscila || p.corrida.agotado) {
        break;
      }
    }
    return traza;
  }
}
