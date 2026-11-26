package domus.razonador;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/**
 * Razonador de Domus. Verifica propiedades formales de un hogar:
 *  DOM-01 contradicción (condición insatisfacible)       DOM-02 tautología
 *  DOM-03 conflicto entre reglas de igual prioridad      DOM-04 precedencia inferida
 *  DOM-05 acciones contradictorias en una misma regla    DOM-06 oscilación (no terminación)
 *  DOM-07 estado inalcanzable                            DOM-08 regla nunca habilitada
 *  DOM-09 regla eclipsada                                DOM-10 resumen de la verificación
 *  DOM-11 estados alcanzables (inferencia)               DOM-12 ciclo de dependencias
 *  DOM-13 exploración acotada
 * y simula escenarios (DOM-20 oscilación en escenario, DOM-21 estado tras cada evento).
 */
public class Analizador {
  public static final int MAX_ENTRADAS = 4096;
  public static final int MAX_CONFIGURACIONES = 4096;
  public static final int MAX_CORRIDAS = 300000;

  public Modelo h;
  public List<Hallazgo> hallazgos = new ArrayList<Hallazgo>();
  public Map<Modelo.Actuador, Set<String>> alcanzables = new LinkedHashMap<Modelo.Actuador, Set<String>>();
  public Set<Modelo.Regla> habilitadasAlguna = new LinkedHashSet<Modelo.Regla>();
  public Set<Modelo.Regla> efectivasAlguna = new LinkedHashSet<Modelo.Regla>();
  public Map<Modelo.Regla, List<Modelo.Regla>> dependencias = new LinkedHashMap<Modelo.Regla, List<Modelo.Regla>>();
  public List<List<Modelo.Regla>> ciclosDependencia = new ArrayList<List<Modelo.Regla>>();
  public List<String> precedencias = new ArrayList<String>();
  public List<String> conflictos = new ArrayList<String>();
  public List<String> oscilaciones = new ArrayList<String>();
  public List<Map<Modelo.Actuador, String>> estables = new ArrayList<Map<Modelo.Actuador, String>>();
  public int numEntradas;
  public long numCorridas;
  public boolean acotado;
  public long milisegundos;

  public Analizador(Modelo h) {
    this.h = h;
  }

  public static Analizador ejecutar(Modelo h) {
    Analizador a = new Analizador(h);
    a.analizar();
    return a;
  }

  public void analizar() {
    long t0 = System.currentTimeMillis();
    Logica.truncado = false;
    verificarCondiciones();
    verificarAccionesInternas();
    verificarConflictos();
    construirDependencias();
    explorar();
    verificarAlcanzabilidad();
    if (Logica.truncado) {
      acotado = true;
    }
    milisegundos = System.currentTimeMillis() - t0;
    resumir();
  }

  private void reportar(int severidad, String codigo, String mensaje, Object origen) {
    hallazgos.add(new Hallazgo(severidad, codigo, mensaje, (origen != null ? origen : h.origen)));
  }

  // ---------------------------------------------------------------- lógica proposicional

  private void verificarCondiciones() {
    for (Modelo.Regla r : h.reglas) {
      if (Logica.testigo(r.cond) == null) {
        reportar(Hallazgo.ERROR, "DOM-01", "Contradicción: la condición de la regla '" + r.nombre + "' es insatisfacible (" + r.cond + "), por lo que la regla nunca se activará.", r.origen);
      } else if (Logica.esTautologia(r.cond)) {
        reportar(Hallazgo.ADVERTENCIA, "DOM-02", "Tautología: la condición de la regla '" + r.nombre + "' es siempre verdadera; la regla está permanentemente activa.", r.origen);
      }
    }
  }

  private void verificarAccionesInternas() {
    for (Modelo.Regla r : h.reglas) {
      Map<Modelo.Actuador, String> vistos = new HashMap<Modelo.Actuador, String>();
      for (Modelo.Accion x : r.acciones) {
        if (x.notificacion) {
          continue;
        }
        String previo = vistos.get(x.actuador);
        if (previo != null && !(previo.equals(x.estado))) {
          reportar(Hallazgo.ERROR, "DOM-05", "La regla '" + r.nombre + "' lleva el actuador '" + x.actuador.nombre + "' a dos estados distintos a la vez ('" + previo + "' y '" + x.estado + "').", x.origen);
        }
        vistos.put(x.actuador, x.estado);
      }
    }
  }

  private void verificarConflictos() {
    for (int i = 0; i < h.reglas.size(); i++) {
      for (int j = i + 1; j < h.reglas.size(); j++) {
        Modelo.Regla r1 = h.reglas.get(i);
        Modelo.Regla r2 = h.reglas.get(j);
        for (Modelo.Actuador a : h.actuadores) {
          String e1 = r1.estadoPara(a);
          String e2 = r2.estadoPara(a);
          if (e1 == null || e2 == null || e1.equals(e2)) {
            continue;
          }
          Logica.Conjuncion t = Logica.testigoConjunto(r1.cond, r2.cond);
          if (t == null) {
            continue;
          }
          String cuando = t.describir();
          if (r1.prioridad == r2.prioridad) {
            String m = "Conflicto no determinista entre '" + r1.nombre + "' y '" + r2.nombre + "' (prioridad " + r1.prioridad + "): con " + cuando + " ambas están activas y llevan '" + a.nombre + "' a '" + e1 + "' y a '" + e2 + "'.";
            conflictos.add(m);
            reportar(Hallazgo.ERROR, "DOM-03", m, r1.origen);
            reportar(Hallazgo.ERROR, "DOM-03", m, r2.origen);
          } else {
            Modelo.Regla fuerte = (r1.prioridad > r2.prioridad ? r1 : r2);
            Modelo.Regla debil = (fuerte == r1 ? r2 : r1);
            String m = "Precedencia inferida: '" + fuerte.nombre + "' (p=" + fuerte.prioridad + ") prevalece sobre '" + debil.nombre + "' (p=" + debil.prioridad + ") para '" + a.nombre + "' cuando " + cuando + ".";
            precedencias.add(m);
            reportar(Hallazgo.INFO, "DOM-04", m, debil.origen);
          }
        }
      }
    }
  }

  // ---------------------------------------------------------------- grafo de dependencias

  private void construirDependencias() {
    for (Modelo.Regla r : h.reglas) {
      List<Modelo.Regla> sucesores = new ArrayList<Modelo.Regla>();
      for (Modelo.Regla s : h.reglas) {
        Set<Modelo.Actuador> leidos = new HashSet<Modelo.Actuador>();
        Logica.actuadoresLeidos(s.cond, leidos);
        for (Modelo.Actuador a : leidos) {
          if (r.estadoPara(a) != null && !(sucesores.contains(s))) {
            sucesores.add(s);
          }
        }
      }
      dependencias.put(r, sucesores);
    }
    tarjan();
  }

  private int indiceTarjan;
  private Map<Modelo.Regla, Integer> indice = new HashMap<Modelo.Regla, Integer>();
  private Map<Modelo.Regla, Integer> bajo = new HashMap<Modelo.Regla, Integer>();
  private Deque<Modelo.Regla> pila = new ArrayDeque<Modelo.Regla>();
  private Set<Modelo.Regla> enPila = new HashSet<Modelo.Regla>();

  /** Componentes fuertemente conexas (algoritmo de Tarjan, O(V + E)). */
  private void tarjan() {
    indiceTarjan = 0;
    for (Modelo.Regla r : h.reglas) {
      if (!(indice.containsKey(r))) {
        visitar(r);
      }
    }
  }

  private void visitar(Modelo.Regla v) {
    indice.put(v, indiceTarjan);
    bajo.put(v, indiceTarjan);
    indiceTarjan++;
    pila.push(v);
    enPila.add(v);
    for (Modelo.Regla w : dependencias.get(v)) {
      if (!(indice.containsKey(w))) {
        visitar(w);
        bajo.put(v, Math.min(bajo.get(v), bajo.get(w)));
      } else if (enPila.contains(w)) {
        bajo.put(v, Math.min(bajo.get(v), indice.get(w)));
      }
    }
    if (bajo.get(v).intValue() == indice.get(v).intValue()) {
      List<Modelo.Regla> componente = new ArrayList<Modelo.Regla>();
      Modelo.Regla w = null;
      do {
        w = pila.pop();
        enPila.remove(w);
        componente.add(w);
      } while (w != v);
      if (componente.size() > 1 || dependencias.get(v).contains(v)) {
        Collections.reverse(componente);
        ciclosDependencia.add(componente);
      }
    }
  }

  // ---------------------------------------------------------------- exploración del espacio de estados

  /** Puntos representativos de cada región de entrada (abstracción por umbrales). */
  public List<Map<Modelo.Sensor, Integer>> entradasRepresentativas() {
    Map<Modelo.Sensor, Set<Integer>> constantes = new LinkedHashMap<Modelo.Sensor, Set<Integer>>();
    for (Modelo.Regla r : h.reglas) {
      Logica.constantes(r.cond, constantes);
    }
    List<Modelo.Sensor> relevantes = new ArrayList<Modelo.Sensor>();
    List<List<Integer>> puntos = new ArrayList<List<Integer>>();
    for (Modelo.Sensor s : h.sensores) {
      Set<Integer> cs = constantes.get(s);
      if (cs == null) {
        continue;
      }
      TreeSet<Integer> p = new TreeSet<Integer>();
      p.add(s.minimo);
      p.add(s.maximo);
      for (Integer v : cs) {
        for (int d = -1; d <= 1; d++) {
          int x = v.intValue() + d;
          if (x >= s.minimo && x <= s.maximo) {
            p.add(x);
          }
        }
      }
      relevantes.add(s);
      puntos.add(new ArrayList<Integer>(p));
    }
    List<Map<Modelo.Sensor, Integer>> res = new ArrayList<Map<Modelo.Sensor, Integer>>();
    int[] cursor = new int[relevantes.size()];
    while (true) {
      Map<Modelo.Sensor, Integer> sigma = h.entradaInicial();
      for (int k = 0; k < relevantes.size(); k++) {
        sigma.put(relevantes.get(k), puntos.get(k).get(cursor[k]));
      }
      res.add(sigma);
      int k = 0;
      while (k < cursor.length) {
        cursor[k]++;
        if (cursor[k] < puntos.get(k).size()) {
          break;
        }
        cursor[k] = 0;
        k++;
      }
      if (k == cursor.length) {
        break;
      }
      if (res.size() >= MAX_ENTRADAS) {
        acotado = true;
        break;
      }
    }
    return res;
  }

  private void explorar() {
    for (Modelo.Actuador a : h.actuadores) {
      Set<String> s = new LinkedHashSet<String>();
      s.add(a.inicial);
      alcanzables.put(a, s);
    }
    List<Map<Modelo.Sensor, Integer>> entradas = entradasRepresentativas();
    numEntradas = entradas.size();
    Set<String> ciclosVistos = new HashSet<String>();
    Set<Map<Modelo.Actuador, String>> visitadas = new HashSet<Map<Modelo.Actuador, String>>();
    Deque<Map<Modelo.Actuador, String>> pendientes = new ArrayDeque<Map<Modelo.Actuador, String>>();
    Map<Modelo.Actuador, String> inicial = h.estadoInicial();
    visitadas.add(inicial);
    pendientes.add(inicial);
    while (!(pendientes.isEmpty())) {
      Map<Modelo.Actuador, String> alfa = pendientes.poll();
      for (Map<Modelo.Sensor, Integer> sigma : entradas) {
        if (numCorridas >= MAX_CORRIDAS) {
          acotado = true;
          return;
        }
        numCorridas++;
        Simulador.Corrida c = Simulador.estabilizar(h, sigma, alfa);
        for (Map<Modelo.Actuador, String> conf : c.trayectoria) {
          for (Map.Entry<Modelo.Actuador, String> e : conf.entrySet()) {
            alcanzables.get(e.getKey()).add(e.getValue());
          }
        }
        habilitadasAlguna.addAll(c.habilitadas);
        efectivasAlguna.addAll(c.efectivas);
        if (c.agotado) {
          acotado = true;
          continue;
        }
        if (c.oscila) {
          registrarOscilacion(c, sigma, alfa, ciclosVistos);
          continue;
        }
        if (!(visitadas.contains(c.estadoFinal))) {
          if (visitadas.size() >= MAX_CONFIGURACIONES) {
            acotado = true;
            continue;
          }
          visitadas.add(c.estadoFinal);
          pendientes.add(c.estadoFinal);
        }
      }
    }
    estables.addAll(visitadas);
  }

  private void registrarOscilacion(Simulador.Corrida c, Map<Modelo.Sensor, Integer> sigma, Map<Modelo.Actuador, String> alfa, Set<String> vistos) {
    Set<Modelo.Regla> reglas = c.reglasDelCiclo();
    TreeSet<String> nombres = new TreeSet<String>();
    for (Modelo.Regla r : reglas) {
      nombres.add(r.nombre);
    }
    String clave = nombres.toString();
    if (vistos.contains(clave)) {
      return;
    }
    vistos.add(clave);
    StringBuilder ciclo = new StringBuilder();
    for (int i = c.inicioCiclo; i + 1 < c.trayectoria.size(); i++) {
      if (ciclo.length() > 0) {
        ciclo.append(" | ");
      }
      ciclo.append(Simulador.diferencias(c.trayectoria.get(i), c.trayectoria.get(i + 1)));
    }
    String m = "Oscilación (el sistema nunca se estabiliza): con " + Simulador.describirEntrada(relevante(sigma)) + " partiendo de " + Simulador.describir(alfa) + ", las reglas " + String.join(", ", nombres) + " se disparan cíclicamente: " + ciclo + ".";
    oscilaciones.add(m);
    for (Modelo.Regla r : reglas) {
      reportar(Hallazgo.ERROR, "DOM-06", m, r.origen);
    }
  }

  /** Restringe una entrada a los sensores que aparecen en alguna regla. */
  private Map<Modelo.Sensor, Integer> relevante(Map<Modelo.Sensor, Integer> sigma) {
    Map<Modelo.Sensor, Set<Integer>> constantes = new LinkedHashMap<Modelo.Sensor, Set<Integer>>();
    for (Modelo.Regla r : h.reglas) {
      Logica.constantes(r.cond, constantes);
    }
    Map<Modelo.Sensor, Integer> res = new LinkedHashMap<Modelo.Sensor, Integer>();
    for (Map.Entry<Modelo.Sensor, Integer> e : sigma.entrySet()) {
      if (constantes.containsKey(e.getKey())) {
        res.put(e.getKey(), e.getValue());
      }
    }
    return res;
  }

  private void verificarAlcanzabilidad() {
    for (Modelo.Actuador a : h.actuadores) {
      Set<String> alc = alcanzables.get(a);
      for (String e : a.estados) {
        if (alc.contains(e)) {
          continue;
        }
        boolean alguna = false;
        for (Modelo.Regla r : h.reglas) {
          if (e.equals(r.estadoPara(a))) {
            alguna = true;
          }
        }
        String porque = (alguna ? "las reglas que lo establecen nunca llegan a aplicarse" : "ninguna regla lo establece");
        reportar(Hallazgo.ADVERTENCIA, "DOM-07", "Estado inalcanzable: ninguna ejecución desde la configuración inicial lleva '" + a.nombre + "' al estado '" + e + "' (" + porque + ").", a.origenEstados.get(e));
      }
      if (!(acotado)) {
        reportar(Hallazgo.INFO, "DOM-11", "Estados alcanzables de '" + a.nombre + "': " + alc + ".", a.origen);
      }
    }
    if (acotado) {
      return;
    }
    for (Modelo.Regla r : h.reglas) {
      if (Logica.testigo(r.cond) == null) {
        continue;
      }
      if (!(habilitadasAlguna.contains(r))) {
        reportar(Hallazgo.ADVERTENCIA, "DOM-08", "La regla '" + r.nombre + "' es satisfacible pero nunca se habilita en una configuración alcanzable (depende de estados inalcanzables).", r.origen);
      } else if (!(efectivasAlguna.contains(r)) && !(r.acciones.isEmpty())) {
        reportar(Hallazgo.ADVERTENCIA, "DOM-09", "La regla '" + r.nombre + "' queda siempre eclipsada por reglas de mayor prioridad: nunca produce ningún efecto.", r.origen);
      }
    }
  }

  private void resumir() {
    for (List<Modelo.Regla> comp : ciclosDependencia) {
      List<String> nombres = new ArrayList<String>();
      for (Modelo.Regla r : comp) {
        nombres.add(r.nombre);
      }
      reportar(Hallazgo.INFO, "DOM-12", "Ciclo de dependencias entre reglas " + nombres + ": se realimentan a través de los actuadores (" + (oscilaciones.isEmpty() ? "verificado: no oscila" : "ver oscilaciones") + ").", h.origen);
    }
    if (acotado) {
      reportar(Hallazgo.ADVERTENCIA, "DOM-13", "Exploración acotada: el espacio de estados supera los límites (" + MAX_CONFIGURACIONES + " configuraciones, " + MAX_CORRIDAS + " ejecuciones); los resultados de alcanzabilidad son parciales.", h.origen);
      return;
    }
    String veredicto = (oscilaciones.isEmpty() ? "el sistema siempre converge a un punto fijo (terminación garantizada)" : oscilaciones.size() + " oscilación(es) detectada(s)");
    reportar(Hallazgo.INFO, "DOM-10", "Verificación exhaustiva: " + estables.size() + " configuraciones estables alcanzables, " + numEntradas + " regiones de entrada, " + numCorridas + " ejecuciones simuladas en " + milisegundos + " ms; " + veredicto + ".", h.origen);
  }

  // ---------------------------------------------------------------- escenarios

  /** Simula un escenario y devuelve los hallazgos asociados a sus eventos. */
  public static List<Hallazgo> analizarEscenario(Modelo h, List<Modelo.Evento> eventos, Object origenEscenario) {
    List<Hallazgo> res = new ArrayList<Hallazgo>();
    List<Simulador.PasoTraza> traza = Simulador.simular(h, eventos);
    for (Simulador.PasoTraza p : traza) {
      Object origen = (p.origen != null ? p.origen : origenEscenario);
      if (p.corrida.agotado) {
        res.add(new Hallazgo(Hallazgo.ADVERTENCIA, "DOM-13", "Paso " + p.numero + ": se agotaron los " + Simulador.MAX_MICROPASOS + " micro-pasos sin estabilizar ni repetir configuración; la simulación se detiene (resultado no concluyente).", origen));
        continue;
      }
      if (p.corrida.oscila) {
        List<String> nombres = new ArrayList<String>();
        for (Modelo.Regla r : p.corrida.reglasDelCiclo()) {
          nombres.add(r.nombre);
        }
        res.add(new Hallazgo(Hallazgo.ERROR, "DOM-20", "Paso " + p.numero + ": el sistema oscila sin estabilizarse (reglas " + nombres + "); la simulación se detiene.", origen));
      } else {
        String cambios = Simulador.diferencias(p.antes, p.corrida.estadoFinal);
        String texto = "Paso " + p.numero + " -> " + Simulador.describir(p.corrida.estadoFinal) + (cambios.isEmpty() ? " (sin cambios)" : " [" + cambios + "]");
        if (!(p.corrida.notificaciones.isEmpty())) {
          texto = texto + "; notifica: " + p.corrida.notificaciones;
        }
        int cumplidas = 0;
        if (p.ev != null) {
          for (Modelo.Esperado x : p.ev.esperados) {
            String real = p.corrida.estadoFinal.get(x.actuador);
            if (x.estado.equals(real)) {
              cumplidas++;
            } else {
              res.add(new Hallazgo(Hallazgo.ERROR, "DOM-22", "Expectativa incumplida en el paso " + p.numero + ": se esperaba " + x + " pero la semántica deja " + x.actuador.nombre + " = " + real + ".", x.origen));
            }
          }
          if (cumplidas > 0) {
            texto = texto + "; " + cumplidas + " expectativa(s) cumplida(s)";
          }
        }
        res.add(new Hallazgo(Hallazgo.INFO, "DOM-21", texto, origen));
      }
    }
    return res;
  }
}
