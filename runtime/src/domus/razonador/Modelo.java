package domus.razonador;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Modelo semántico neutral (independiente de MPS) de un hogar Domus.
 * Es la "interpretación" del AST sobre la que trabaja el razonador.
 * Los sensores binarios se modelan como sensores numéricos de dominio {0,1}.
 */
public class Modelo {
  public String nombre;
  public Object origen;
  public List<Modelo.Sensor> sensores = new ArrayList<Modelo.Sensor>();
  public List<Modelo.Actuador> actuadores = new ArrayList<Modelo.Actuador>();
  public List<Modelo.Regla> reglas = new ArrayList<Modelo.Regla>();

  public Modelo(String nombre, Object origen) {
    this.nombre = nombre;
    this.origen = origen;
  }

  public Modelo.Sensor sensor(String nombre) {
    for (Modelo.Sensor s : sensores) {
      if (s.nombre.equals(nombre)) {
        return s;
      }
    }
    return null;
  }

  public Modelo.Actuador actuador(String nombre) {
    for (Modelo.Actuador a : actuadores) {
      if (a.nombre.equals(nombre)) {
        return a;
      }
    }
    return null;
  }

  /** Configuración inicial de los actuadores (alfa_0). */
  public Map<Modelo.Actuador, String> estadoInicial() {
    Map<Modelo.Actuador, String> alfa = new LinkedHashMap<Modelo.Actuador, String>();
    for (Modelo.Actuador a : actuadores) {
      alfa.put(a, a.inicial);
    }
    return alfa;
  }

  /** Valores iniciales de los sensores (sigma_0): el mínimo de cada dominio. */
  public Map<Modelo.Sensor, Integer> entradaInicial() {
    Map<Modelo.Sensor, Integer> sigma = new LinkedHashMap<Modelo.Sensor, Integer>();
    for (Modelo.Sensor s : sensores) {
      sigma.put(s, s.minimo);
    }
    return sigma;
  }

  public static class Sensor {
    public String nombre;
    public boolean binario;
    public String unidad;
    public int minimo;
    public int maximo;
    public Object origen;

    public Sensor(String nombre, boolean binario, String unidad, int minimo, int maximo, Object origen) {
      this.nombre = nombre;
      this.binario = binario;
      this.unidad = unidad;
      this.minimo = minimo;
      this.maximo = maximo;
      this.origen = origen;
    }

    public String formatear(int v) {
      if (binario) {
        return (v != 0 ? "activo" : "inactivo");
      }
      return v + " " + unidad;
    }

    public String toString() {
      return nombre;
    }
  }

  public static class Actuador {
    public String nombre;
    public List<String> estados = new ArrayList<String>();
    public Map<String, Object> origenEstados = new LinkedHashMap<String, Object>();
    public String inicial;
    public Object origen;

    public Actuador(String nombre, String inicial, Object origen) {
      this.nombre = nombre;
      this.inicial = inicial;
      this.origen = origen;
    }

    public void agregarEstado(String estado, Object origenEstado) {
      estados.add(estado);
      origenEstados.put(estado, origenEstado);
    }

    public String toString() {
      return nombre;
    }
  }

  /** Fórmula lógica (AST de condiciones). */
  public static class Cond {
    public static final int NUM = 0;
    public static final int EST = 1;
    public static final int Y = 2;
    public static final int O = 3;
    public static final int NO = 4;

    public int tipo;
    public Modelo.Sensor sensor;
    public String op;
    public int valor;
    public Modelo.Actuador actuador;
    public String estado;
    public Modelo.Cond izq;
    public Modelo.Cond der;
    public Object origen;

    public static Modelo.Cond num(Modelo.Sensor s, String op, int valor, Object origen) {
      Modelo.Cond c = new Modelo.Cond();
      c.tipo = NUM;
      c.sensor = s;
      c.op = op;
      c.valor = valor;
      c.origen = origen;
      return c;
    }

    public static Modelo.Cond est(Modelo.Actuador a, String estado, Object origen) {
      Modelo.Cond c = new Modelo.Cond();
      c.tipo = EST;
      c.actuador = a;
      c.estado = estado;
      c.origen = origen;
      return c;
    }

    public static Modelo.Cond bin(int tipo, Modelo.Cond izq, Modelo.Cond der, Object origen) {
      Modelo.Cond c = new Modelo.Cond();
      c.tipo = tipo;
      c.izq = izq;
      c.der = der;
      c.origen = origen;
      return c;
    }

    public static Modelo.Cond no(Modelo.Cond operando, Object origen) {
      return bin(NO, operando, null, origen);
    }

    public String toString() {
      if (tipo == NUM) {
        if (sensor.binario) {
          boolean activo = (op.equals("==") ? valor != 0 : valor == 0);
          return sensor.nombre + (activo ? " activo" : " inactivo");
        }
        return sensor.nombre + " " + op + " " + valor + " " + sensor.unidad;
      }
      if (tipo == EST) {
        return actuador.nombre + " está " + estado;
      }
      if (tipo == NO) {
        return "no(" + izq + ")";
      }
      return "(" + izq + (tipo == Y ? " y " : " o ") + der + ")";
    }
  }

  public static class Accion {
    public boolean notificacion;
    public Modelo.Actuador actuador;
    public String estado;
    public String mensaje;
    public Object origen;

    public static Modelo.Accion poner(Modelo.Actuador a, String estado, Object origen) {
      Modelo.Accion x = new Modelo.Accion();
      x.actuador = a;
      x.estado = estado;
      x.origen = origen;
      return x;
    }

    public static Modelo.Accion notificar(String mensaje, Object origen) {
      Modelo.Accion x = new Modelo.Accion();
      x.notificacion = true;
      x.mensaje = mensaje;
      x.origen = origen;
      return x;
    }

    public String toString() {
      if (notificacion) {
        return "notificar \"" + mensaje + "\"";
      }
      return "poner " + actuador.nombre + " en " + estado;
    }
  }

  public static class Regla {
    public String nombre;
    public int prioridad;
    public int indice;
    public Modelo.Cond cond;
    public List<Modelo.Accion> acciones = new ArrayList<Modelo.Accion>();
    public Object origen;

    public Regla(String nombre, int prioridad, int indice, Modelo.Cond cond, Object origen) {
      this.nombre = nombre;
      this.prioridad = prioridad;
      this.indice = indice;
      this.cond = cond;
      this.origen = origen;
    }

    /** Estado al que esta regla lleva al actuador a (o null si no lo toca). */
    public String estadoPara(Modelo.Actuador a) {
      for (Modelo.Accion x : acciones) {
        if (!(x.notificacion) && x.actuador == a) {
          return x.estado;
        }
      }
      return null;
    }

    public boolean notifica() {
      for (Modelo.Accion x : acciones) {
        if (x.notificacion) {
          return true;
        }
      }
      return false;
    }

    public String toString() {
      return nombre;
    }
  }

  /** Evento de un escenario: el sensor pasa a tomar un valor. */
  public static class Evento {
    public Modelo.Sensor sensor;
    public int valor;
    public Object origen;
    /** Oráculo: estados que el escenario espera tras estabilizar este evento. */
    public List<Modelo.Esperado> esperados = new ArrayList<Modelo.Esperado>();

    public Evento(Modelo.Sensor sensor, int valor, Object origen) {
      this.sensor = sensor;
      this.valor = valor;
      this.origen = origen;
    }

    public String toString() {
      return sensor.nombre + " := " + sensor.formatear(valor);
    }
  }

  /** Expectativa "tras el evento, el actuador debe estar en el estado e". */
  public static class Esperado {
    public Modelo.Actuador actuador;
    public String estado;
    public Object origen;

    public Esperado(Modelo.Actuador actuador, String estado, Object origen) {
      this.actuador = actuador;
      this.estado = estado;
      this.origen = origen;
    }

    public String toString() {
      return actuador.nombre + " = " + estado;
    }
  }
}
