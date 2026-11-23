package domus.razonador;

import java.util.List;
import java.util.Map;

/** Genera el informe estructurado (Markdown) con las deducciones del razonador y la traza. */
public class Informe {

  public static String generar(Modelo h, String nombreEscenario, List<Modelo.Evento> eventos) {
    Analizador a = Analizador.ejecutar(h);
    StringBuilder sb = new StringBuilder();
    sb.append("# Informe Domus: ").append(nombreEscenario).append("\n\n");
    sb.append("Hogar analizado: **").append(h.nombre).append("**  \n");
    sb.append("Sensores: ").append(h.sensores.size()).append(" · Actuadores: ").append(h.actuadores.size()).append(" · Reglas: ").append(h.reglas.size()).append("\n\n");

    sb.append("## 1. Dispositivos\n\n");
    sb.append("| Dispositivo | Tipo | Dominio / estados | Inicial |\n|---|---|---|---|\n");
    for (Modelo.Sensor s : h.sensores) {
      sb.append("| ").append(s.nombre).append(" | ").append(s.binario ? "sensor binario" : "sensor numérico").append(" | ");
      sb.append(s.binario ? "{inactivo, activo}" : "[" + s.minimo + ", " + s.maximo + "] " + s.unidad).append(" | ").append(s.formatear(s.minimo)).append(" |\n");
    }
    for (Modelo.Actuador act : h.actuadores) {
      sb.append("| ").append(act.nombre).append(" | actuador | ").append(act.estados).append(" | ").append(act.inicial).append(" |\n");
    }

    sb.append("\n## 2. Reglas\n\n| Regla | Prioridad | Condición | Acciones |\n|---|---|---|---|\n");
    for (Modelo.Regla r : h.reglas) {
      sb.append("| ").append(r.nombre).append(" | ").append(r.prioridad).append(" | ").append(escapar(String.valueOf(r.cond))).append(" | ").append(escapar(r.acciones.toString())).append(" |\n");
    }

    sb.append("\n## 3. Verificación formal\n\n");
    int errores = 0;
    int advertencias = 0;
    for (Hallazgo x : a.hallazgos) {
      if (x.esError()) {
        errores++;
      } else if (x.esAdvertencia()) {
        advertencias++;
      }
    }
    sb.append("Resultado: **").append(errores == 0 ? "MODELO CONSISTENTE" : "MODELO CON ERRORES").append("** (").append(errores).append(" errores, ").append(advertencias).append(" advertencias)\n\n");
    for (Hallazgo x : a.hallazgos) {
      if (!(x.esInfo())) {
        sb.append("- **").append(x.etiqueta()).append("** ").append(x.texto()).append("\n");
      }
    }
    if (errores + advertencias == 0) {
      sb.append("- Sin contradicciones, conflictos, oscilaciones ni estados inalcanzables.\n");
    }

    sb.append("\n## 4. Conocimiento inferido\n\n");
    sb.append("- Regiones de entrada analizadas: ").append(a.numEntradas).append("; ejecuciones simuladas: ").append(a.numCorridas).append(a.acotado ? " (exploración acotada)" : " (exploración exhaustiva)").append(".\n");
    sb.append("- Configuraciones estables alcanzables: ").append(a.estables.size()).append(".\n");
    for (Map.Entry<Modelo.Actuador, java.util.Set<String>> e : a.alcanzables.entrySet()) {
      sb.append("- Estados alcanzables de `").append(e.getKey().nombre).append("`: ").append(e.getValue()).append("\n");
    }
    for (String p : a.precedencias) {
      sb.append("- ").append(p).append("\n");
    }
    sb.append("\n### Grafo de dependencias entre reglas\n\n```\n");
    for (Map.Entry<Modelo.Regla, List<Modelo.Regla>> e : a.dependencias.entrySet()) {
      sb.append(e.getKey().nombre).append(" -> ").append(e.getValue()).append("\n");
    }
    sb.append("```\n\n");
    if (a.ciclosDependencia.isEmpty()) {
      sb.append("Grafo acíclico: ninguna regla puede realimentar a otra.\n");
    } else {
      sb.append("Componentes fuertemente conexas (posibles realimentaciones): ").append(a.ciclosDependencia).append("\n");
    }

    sb.append("\n## 5. Simulación del escenario\n\n");
    sb.append("| Paso | Evento | Reglas que cambiaron algo | Cambios | Estado resultante | Oráculo |\n|---|---|---|---|---|---|\n");
    List<Simulador.PasoTraza> traza = Simulador.simular(h, eventos);
    for (Simulador.PasoTraza p : traza) {
      StringBuilder reglas = new StringBuilder();
      for (List<Modelo.Regla> grupo : p.corrida.disparos) {
        if (reglas.length() > 0) {
          reglas.append(" → ");
        }
        reglas.append(grupo);
      }
      String cambios = Simulador.diferencias(p.antes, p.corrida.estadoFinal);
      sb.append("| ").append(p.numero).append(" | ").append(escapar(p.evento)).append(" | ").append(reglas.length() == 0 ? "—" : escapar(reglas.toString())).append(" | ");
      sb.append(p.corrida.oscila ? "**OSCILA**" : (cambios.isEmpty() ? "—" : escapar(cambios))).append(" | ").append(Simulador.describir(p.corrida.estadoFinal)).append(" | ").append(oraculo(p)).append(" |\n");
      for (String n : p.corrida.notificaciones) {
        sb.append("|  | notificación: ").append(escapar(n)).append(" |  |  |  |  |\n");
      }
    }
    Simulador.PasoTraza ultimo = traza.get(traza.size() - 1);
    sb.append("\nEstado final: `").append(Simulador.describir(ultimo.corrida.estadoFinal)).append("`\n");
    return sb.toString();
  }

  /** Contraste de la traza con los estados esperados del escenario (✔ / ✘). */
  private static String oraculo(Simulador.PasoTraza p) {
    if (p.ev == null || p.ev.esperados.isEmpty()) {
      return "—";
    }
    StringBuilder sb = new StringBuilder();
    for (Modelo.Esperado x : p.ev.esperados) {
      if (sb.length() > 0) {
        sb.append(", ");
      }
      boolean ok = x.estado.equals(p.corrida.estadoFinal.get(x.actuador));
      sb.append(ok ? "✔ " : "✘ ").append(x);
    }
    return sb.toString();
  }

  private static String escapar(String s) {
    return s.replace("|", "\\|");
  }
}
