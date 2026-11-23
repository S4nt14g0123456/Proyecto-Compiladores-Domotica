package domus.razonador;

import java.util.List;
import jetbrains.mps.lang.editor.table.runtime.AbstractTableModel;
import org.jetbrains.mps.openapi.language.SAbstractConcept;
import org.jetbrains.mps.openapi.language.SConcept;
import org.jetbrains.mps.openapi.language.SContainmentLink;
import org.jetbrains.mps.openapi.model.SNode;

/**
 * Proyección tabular de un escenario (tabla de casos de prueba):
 * fila i = evento i; columna 0 = el evento; columnas 1..k = estados esperados (oráculo).
 * Las celdas vacías admiten Insert para añadir una expectativa; Insert en una fila añade un evento.
 */
public class TablaEscenario extends AbstractTableModel {
  private final SNode escenario;

  public TablaEscenario(SNode escenario) {
    this.escenario = escenario;
  }

  private List<SNode> filas() {
    return Adaptador.hijos(escenario, "eventos");
  }

  public int getRowCount() {
    return filas().size();
  }

  public int getColumnCount() {
    int max = 0;
    for (SNode ev : filas()) {
      max = Math.max(max, Adaptador.hijos(ev, "esperados").size());
    }
    // siempre queda una columna libre para escribir una nueva expectativa
    return 2 + max;
  }

  public SNode getValueAt(int row, int column) {
    List<SNode> fs = filas();
    if (row < 0 || row >= fs.size()) {
      return null;
    }
    SNode ev = fs.get(row);
    if (column == 0) {
      return ev;
    }
    List<SNode> esp = Adaptador.hijos(ev, "esperados");
    return (column - 1 < esp.size() ? esp.get(column - 1) : null);
  }

  /** Insert sobre una celda vacía: nueva expectativa para el evento de esa fila. */
  public void createElement(int row, int column) {
    List<SNode> fs = filas();
    if (row < 0 || row >= fs.size() || column == 0) {
      return;
    }
    SNode ev = fs.get(row);
    SContainmentLink link = enlace(ev, "esperados");
    SNode nuevo = crear(ev, "EstadoEsperado");
    if (link != null && nuevo != null) {
      ev.addChild(link, nuevo);
    }
  }

  public void insertRow(int rowNumber) {
    List<SNode> fs = filas();
    SContainmentLink link = enlace(escenario, "eventos");
    SNode modelo = (fs.isEmpty() ? null : fs.get(Math.max(0, Math.min(rowNumber, fs.size()) - 1)));
    SNode nuevo = (modelo != null ? escenario.getModel().createNode((SConcept) modelo.getConcept()) : crear(escenario, "EventoBinario"));
    if (link == null || nuevo == null) {
      return;
    }
    if (rowNumber >= fs.size() || fs.isEmpty()) {
      escenario.addChild(link, nuevo);
    } else {
      escenario.insertChildBefore(link, nuevo, fs.get(Math.max(0, rowNumber)));
    }
  }

  public void deleteRow(int rowNumber) {
    List<SNode> fs = filas();
    if (rowNumber >= 0 && rowNumber < fs.size()) {
      fs.get(rowNumber).delete();
    }
  }

  /** Borrar una celda de expectativa elimina sólo esa expectativa (no toda la columna). */
  public void deleteColumn(int columnNumber) {
  }

  public int getMaxColumnWidth(int columnNumber) {
    return 60;
  }

  private static SContainmentLink enlace(SNode n, String rol) {
    for (SContainmentLink l : n.getConcept().getContainmentLinks()) {
      if (l.getName().equals(rol)) {
        return l;
      }
    }
    return null;
  }

  private static SNode crear(SNode contexto, String concepto) {
    for (SAbstractConcept c : contexto.getConcept().getLanguage().getConcepts()) {
      if (c.getName().equals(concepto) && c instanceof SConcept) {
        return contexto.getModel().createNode((SConcept) c);
      }
    }
    return null;
  }
}
