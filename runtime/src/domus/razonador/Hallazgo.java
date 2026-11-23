package domus.razonador;

/** Resultado del razonador: un error, advertencia o inferencia asociada a un nodo del modelo. */
public class Hallazgo {
  public static final int ERROR = 0;
  public static final int ADVERTENCIA = 1;
  public static final int INFO = 2;

  public int severidad;
  public String codigo;
  public String mensaje;
  public Object origen;

  public Hallazgo(int severidad, String codigo, String mensaje, Object origen) {
    this.severidad = severidad;
    this.codigo = codigo;
    this.mensaje = mensaje;
    this.origen = origen;
  }

  public boolean esError() {
    return severidad == ERROR;
  }

  public boolean esAdvertencia() {
    return severidad == ADVERTENCIA;
  }

  public boolean esInfo() {
    return severidad == INFO;
  }

  public String texto() {
    return "[" + codigo + "] " + mensaje;
  }

  public String etiqueta() {
    if (severidad == ERROR) {
      return "ERROR";
    }
    if (severidad == ADVERTENCIA) {
      return "ADVERTENCIA";
    }
    return "INFO";
  }

  public String toString() {
    return etiqueta() + " " + texto();
  }
}
