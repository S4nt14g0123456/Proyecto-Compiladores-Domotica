<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:83114ad6-ffd0-4c9b-892d-82cb783cdc6d(domus.sandbox.invalidos)">
  <persistence version="9" />
  <languages>
    <use id="94593ef9-b81a-4940-8270-b0216daf6969" name="domus" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="94593ef9-b81a-4940-8270-b0216daf6969" name="domus">
      <concept id="534582551602380342" name="domus.structure.IEstadoDeActuador" flags="ngI" index="2k2CB9">
        <reference id="534582551602380385" name="estado" index="2k2CAu" />
        <reference id="534582551602380384" name="actuador" index="2k2CAv" />
      </concept>
      <concept id="534582551602380339" name="domus.structure.EventoBinario" flags="ng" index="2k2CBc">
        <property id="534582551602380381" name="activo" index="2k2CAy" />
        <reference id="534582551602380382" name="sensor" index="2k2CAx" />
      </concept>
      <concept id="534582551602380338" name="domus.structure.EventoNumerico" flags="ng" index="2k2CBd">
        <reference id="534582551602380380" name="sensor" index="2k2CAz" />
        <child id="534582551602380379" name="valor" index="2k2CA$" />
      </concept>
      <concept id="534582551602380337" name="domus.structure.Evento" flags="ng" index="2k2CBe">
        <child id="534582551608398819" name="esperados" index="2kPEgs" />
      </concept>
      <concept id="534582551602380336" name="domus.structure.Escenario" flags="ng" index="2k2CBf">
        <reference id="534582551602380377" name="hogar" index="2k2CAA" />
        <child id="534582551602380376" name="eventos" index="2k2CAB" />
      </concept>
      <concept id="534582551602380334" name="domus.structure.Cantidad" flags="ng" index="2k2CBh">
        <property id="534582551602380374" name="unidad" index="2k2CAD" />
        <property id="534582551602380373" name="valor" index="2k2CAE" />
      </concept>
      <concept id="534582551602380333" name="domus.structure.AccionNotificar" flags="ng" index="2k2CBi">
        <property id="534582551602380372" name="mensaje" index="2k2CAF" />
      </concept>
      <concept id="534582551602380332" name="domus.structure.AccionCambiarEstado" flags="ng" index="2k2CBj" />
      <concept id="534582551602380330" name="domus.structure.CondicionNo" flags="ng" index="2k2CBl">
        <child id="534582551602380370" name="operando" index="2k2CAH" />
      </concept>
      <concept id="534582551602380328" name="domus.structure.CondicionY" flags="ng" index="2k2CBn" />
      <concept id="534582551602380327" name="domus.structure.CondicionCompuesta" flags="ng" index="2k2CBo">
        <child id="534582551602380369" name="derecha" index="2k2CAI" />
        <child id="534582551602380368" name="izquierda" index="2k2CAJ" />
      </concept>
      <concept id="534582551602380326" name="domus.structure.CondicionEstado" flags="ng" index="2k2CBp" />
      <concept id="534582551602380325" name="domus.structure.CondicionBinaria" flags="ng" index="2k2CBq">
        <property id="534582551602380363" name="activo" index="2k2CAO" />
        <reference id="534582551602380364" name="sensor" index="2k2CAN" />
      </concept>
      <concept id="534582551602380324" name="domus.structure.CondicionNumerica" flags="ng" index="2k2CBr">
        <property id="534582551602380359" name="operador" index="2k2CAS" />
        <reference id="534582551602380361" name="sensor" index="2k2CAQ" />
        <child id="534582551602380360" name="valor" index="2k2CAR" />
      </concept>
      <concept id="534582551602380322" name="domus.structure.Regla" flags="ng" index="2k2CBt">
        <property id="534582551602380355" name="prioridad" index="2k2CAW" />
        <child id="534582551602380357" name="acciones" index="2k2CAU" />
        <child id="534582551602380356" name="condicion" index="2k2CAV" />
      </concept>
      <concept id="534582551602380321" name="domus.structure.Estado" flags="ng" index="2k2CBu" />
      <concept id="534582551602380320" name="domus.structure.Actuador" flags="ng" index="2k2CBv">
        <reference id="534582551602380353" name="inicial" index="2k2CAY" />
        <child id="534582551602380352" name="estados" index="2k2CAZ" />
      </concept>
      <concept id="534582551602380319" name="domus.structure.SensorBinario" flags="ng" index="2k2CBw" />
      <concept id="534582551602380318" name="domus.structure.SensorNumerico" flags="ng" index="2k2CBx">
        <property id="534582551602380351" name="maximo" index="2k2CB0" />
        <property id="534582551602380350" name="minimo" index="2k2CB1" />
        <property id="534582551602380349" name="unidad" index="2k2CB2" />
      </concept>
      <concept id="534582551602380315" name="domus.structure.Habitacion" flags="ng" index="2k2CB$">
        <child id="534582551602380346" name="dispositivos" index="2k2CB5" />
      </concept>
      <concept id="534582551602380314" name="domus.structure.Hogar" flags="ng" index="2k2CB_">
        <child id="534582551602380344" name="reglas" index="2k2CB7" />
        <child id="534582551602380343" name="habitaciones" index="2k2CB8" />
      </concept>
      <concept id="534582551608398814" name="domus.structure.EstadoEsperado" flags="ng" index="2kPEgx" />
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="2k2CB_" id="tFdZYj_kMz">
    <property role="TrG5h" value="CasaErroresTipos" />
    <node concept="2k2CB$" id="tFdZYj_kM$" role="2k2CB8">
      <property role="TrG5h" value="Estudio" />
      <node concept="2k2CBx" id="tFdZYj_kM_" role="2k2CB5">
        <property role="TrG5h" value="temperatura" />
        <property role="2k2CB1" value="0" />
        <property role="2k2CB0" value="50" />
      </node>
      <node concept="2k2CBx" id="tFdZYj_kMA" role="2k2CB5">
        <property role="TrG5h" value="co2" />
        <property role="2k2CB2" value="3XH7y1_zVJ$/PPM" />
        <property role="2k2CB1" value="300" />
        <property role="2k2CB0" value="5000" />
      </node>
      <node concept="2k2CBx" id="tFdZYj_kMB" role="2k2CB5">
        <property role="TrG5h" value="presion" />
        <property role="2k2CB2" value="48oFzNlvDCi/VATIOS" />
        <property role="2k2CB1" value="100" />
        <property role="2k2CB0" value="10" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kMC" role="2k2CB5">
        <property role="TrG5h" value="luz" />
        <ref role="2k2CAY" node="tFdZYj_kMD" resolve="apagada" />
        <node concept="2k2CBu" id="tFdZYj_kMD" role="2k2CAZ">
          <property role="TrG5h" value="apagada" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kME" role="2k2CAZ">
          <property role="TrG5h" value="encendida" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kMF" role="2k2CB5">
        <property role="TrG5h" value="ventana" />
        <ref role="2k2CAY" node="tFdZYj_kMH" resolve="cerrada" />
        <node concept="2k2CBu" id="tFdZYj_kMG" role="2k2CAZ">
          <property role="TrG5h" value="abierta" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kMH" role="2k2CAZ">
          <property role="TrG5h" value="cerrada" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kMI" role="2k2CB5">
        <property role="TrG5h" value="temperatura" />
        <ref role="2k2CAY" node="tFdZYj_kMJ" resolve="x" />
        <node concept="2k2CBu" id="tFdZYj_kMJ" role="2k2CAZ">
          <property role="TrG5h" value="x" />
        </node>
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kMK" role="2k2CB7">
      <property role="TrG5h" value="unidadIncorrecta" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBr" id="tFdZYj_kML" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kM_" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kMM" role="2k2CAR">
          <property role="2k2CAE" value="30" />
          <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kMN" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kMC" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kME" resolve="encendida" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kMO" role="2k2CB7">
      <property role="TrG5h" value="fueraDeRango" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBr" id="tFdZYj_kMP" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kMA" resolve="co2" />
        <node concept="2k2CBh" id="tFdZYj_kMQ" role="2k2CAR">
          <property role="2k2CAE" value="9000" />
          <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kMR" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kMC" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kMD" resolve="apagada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kMS" role="2k2CB7">
      <property role="TrG5h" value="estadoAjeno" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBr" id="tFdZYj_kMT" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kMA" resolve="co2" />
        <node concept="2k2CBh" id="tFdZYj_kMU" role="2k2CAR">
          <property role="2k2CAE" value="2000" />
          <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kMV" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kMC" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kMG" resolve="abierta" />
      </node>
    </node>
  </node>
  <node concept="2k2CB_" id="tFdZYj_kMW">
    <property role="TrG5h" value="CasaConflictos" />
    <node concept="2k2CB$" id="tFdZYj_kMX" role="2k2CB8">
      <property role="TrG5h" value="Sala" />
      <node concept="2k2CBx" id="tFdZYj_kMY" role="2k2CB5">
        <property role="TrG5h" value="temperatura" />
        <property role="2k2CB1" value="0" />
        <property role="2k2CB0" value="50" />
      </node>
      <node concept="2k2CBw" id="tFdZYj_kMZ" role="2k2CB5">
        <property role="TrG5h" value="movimiento" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kN0" role="2k2CB5">
        <property role="TrG5h" value="aire" />
        <ref role="2k2CAY" node="tFdZYj_kN1" resolve="apagado" />
        <node concept="2k2CBu" id="tFdZYj_kN1" role="2k2CAZ">
          <property role="TrG5h" value="apagado" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kN2" role="2k2CAZ">
          <property role="TrG5h" value="enfriando" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kN3" role="2k2CAZ">
          <property role="TrG5h" value="calentando" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kN4" role="2k2CB5">
        <property role="TrG5h" value="luz" />
        <ref role="2k2CAY" node="tFdZYj_kN5" resolve="apagada" />
        <node concept="2k2CBu" id="tFdZYj_kN5" role="2k2CAZ">
          <property role="TrG5h" value="apagada" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kN6" role="2k2CAZ">
          <property role="TrG5h" value="encendida" />
        </node>
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kN7" role="2k2CB7">
      <property role="TrG5h" value="calor" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kN8" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kMY" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kN9" role="2k2CAR">
          <property role="2k2CAE" value="28" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNa" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kN0" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kN2" resolve="enfriando" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNb" role="2k2CB7">
      <property role="TrG5h" value="modoEco" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBn" id="tFdZYj_kNc" role="2k2CAV">
        <node concept="2k2CBr" id="tFdZYj_kNd" role="2k2CAJ">
          <ref role="2k2CAQ" node="tFdZYj_kMY" resolve="temperatura" />
          <node concept="2k2CBh" id="tFdZYj_kNe" role="2k2CAR">
            <property role="2k2CAE" value="26" />
          </node>
        </node>
        <node concept="2k2CBl" id="tFdZYj_kNf" role="2k2CAI">
          <node concept="2k2CBq" id="tFdZYj_kNg" role="2k2CAH">
            <property role="2k2CAO" value="true" />
            <ref role="2k2CAN" node="tFdZYj_kMZ" resolve="movimiento" />
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNh" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kN0" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kN1" resolve="apagado" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNi" role="2k2CB7">
      <property role="TrG5h" value="frio" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kNj" role="2k2CAV">
        <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
        <ref role="2k2CAQ" node="tFdZYj_kMY" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kNk" role="2k2CAR">
          <property role="2k2CAE" value="15" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNl" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kN0" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kN3" resolve="calentando" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNm" role="2k2CB7">
      <property role="TrG5h" value="imposible" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBn" id="tFdZYj_kNn" role="2k2CAV">
        <node concept="2k2CBr" id="tFdZYj_kNo" role="2k2CAJ">
          <ref role="2k2CAQ" node="tFdZYj_kMY" resolve="temperatura" />
          <node concept="2k2CBh" id="tFdZYj_kNp" role="2k2CAR">
            <property role="2k2CAE" value="30" />
          </node>
        </node>
        <node concept="2k2CBr" id="tFdZYj_kNq" role="2k2CAI">
          <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
          <ref role="2k2CAQ" node="tFdZYj_kMY" resolve="temperatura" />
          <node concept="2k2CBh" id="tFdZYj_kNr" role="2k2CAR">
            <property role="2k2CAE" value="20" />
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNs" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kN4" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kN6" resolve="encendida" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNt" role="2k2CB7">
      <property role="TrG5h" value="confusa" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBq" id="tFdZYj_kNu" role="2k2CAV">
        <property role="2k2CAO" value="true" />
        <ref role="2k2CAN" node="tFdZYj_kMZ" resolve="movimiento" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNv" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kN4" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kN6" resolve="encendida" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNw" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kN4" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kN5" resolve="apagada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNx" role="2k2CB7">
      <property role="TrG5h" value="siempre" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBr" id="tFdZYj_kNy" role="2k2CAV">
        <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
        <ref role="2k2CAQ" node="tFdZYj_kMY" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kNz" role="2k2CAR">
          <property role="2k2CAE" value="0" />
        </node>
      </node>
      <node concept="2k2CBi" id="tFdZYj_kN$" role="2k2CAU">
        <property role="2k2CAF" value="regla trivial" />
      </node>
    </node>
  </node>
  <node concept="2k2CB_" id="tFdZYj_kN_">
    <property role="TrG5h" value="CasaOscilante" />
    <node concept="2k2CB$" id="tFdZYj_kNA" role="2k2CB8">
      <property role="TrG5h" value="Salon" />
      <node concept="2k2CBx" id="tFdZYj_kNB" role="2k2CB5">
        <property role="TrG5h" value="temperatura" />
        <property role="2k2CB1" value="0" />
        <property role="2k2CB0" value="50" />
      </node>
      <node concept="2k2CBw" id="tFdZYj_kNC" role="2k2CB5">
        <property role="TrG5h" value="movimiento" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kND" role="2k2CB5">
        <property role="TrG5h" value="aire" />
        <ref role="2k2CAY" node="tFdZYj_kNE" resolve="apagado" />
        <node concept="2k2CBu" id="tFdZYj_kNE" role="2k2CAZ">
          <property role="TrG5h" value="apagado" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kNF" role="2k2CAZ">
          <property role="TrG5h" value="enfriando" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kNG" role="2k2CB5">
        <property role="TrG5h" value="luz" />
        <ref role="2k2CAY" node="tFdZYj_kNH" resolve="apagada" />
        <node concept="2k2CBu" id="tFdZYj_kNH" role="2k2CAZ">
          <property role="TrG5h" value="apagada" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kNI" role="2k2CAZ">
          <property role="TrG5h" value="encendida" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kNJ" role="2k2CAZ">
          <property role="TrG5h" value="intermitente" />
        </node>
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNK" role="2k2CB7">
      <property role="TrG5h" value="calor" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kNL" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kNB" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kNM" role="2k2CAR">
          <property role="2k2CAE" value="28" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNN" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kND" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kNF" resolve="enfriando" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNO" role="2k2CB7">
      <property role="TrG5h" value="ahorro" />
      <property role="2k2CAW" value="5" />
      <node concept="2k2CBn" id="tFdZYj_kNP" role="2k2CAV">
        <node concept="2k2CBl" id="tFdZYj_kNQ" role="2k2CAJ">
          <node concept="2k2CBq" id="tFdZYj_kNR" role="2k2CAH">
            <property role="2k2CAO" value="true" />
            <ref role="2k2CAN" node="tFdZYj_kNC" resolve="movimiento" />
          </node>
        </node>
        <node concept="2k2CBp" id="tFdZYj_kNS" role="2k2CAI">
          <ref role="2k2CAv" node="tFdZYj_kND" resolve="aire" />
          <ref role="2k2CAu" node="tFdZYj_kNF" resolve="enfriando" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNT" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kND" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kNE" resolve="apagado" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNU" role="2k2CB7">
      <property role="TrG5h" value="encender" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBq" id="tFdZYj_kNV" role="2k2CAV">
        <property role="2k2CAO" value="true" />
        <ref role="2k2CAN" node="tFdZYj_kNC" resolve="movimiento" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNW" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kNG" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kNI" resolve="encendida" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kNX" role="2k2CB7">
      <property role="TrG5h" value="apagar" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBq" id="tFdZYj_kNY" role="2k2CAV">
        <property role="2k2CAO" value="false" />
        <ref role="2k2CAN" node="tFdZYj_kNC" resolve="movimiento" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kNZ" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kNG" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kNH" resolve="apagada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kO0" role="2k2CB7">
      <property role="TrG5h" value="fiesta" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBp" id="tFdZYj_kO1" role="2k2CAV">
        <ref role="2k2CAv" node="tFdZYj_kNG" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kNJ" resolve="intermitente" />
      </node>
      <node concept="2k2CBi" id="tFdZYj_kO2" role="2k2CAU">
        <property role="2k2CAF" value="modo fiesta" />
      </node>
    </node>
  </node>
  <node concept="2k2CBf" id="tFdZYj_kO3">
    <property role="TrG5h" value="EventosInvalidos" />
    <ref role="2k2CAA" node="tFdZYj_kMz" resolve="CasaErroresTipos" />
    <node concept="2k2CBd" id="tFdZYj_kO4" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kM_" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYj_kO5" role="2k2CA$">
        <property role="2k2CAE" value="120" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kO6" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kMA" resolve="co2" />
      <node concept="2k2CBh" id="tFdZYj_kO7" role="2k2CA$">
        <property role="2k2CAE" value="25" />
      </node>
    </node>
  </node>
  <node concept="2k2CBf" id="tFdZYj_kO8">
    <property role="TrG5h" value="TardeCalurosa" />
    <ref role="2k2CAA" node="tFdZYj_kN_" resolve="CasaOscilante" />
    <node concept="2k2CBd" id="tFdZYj_kO9" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kNB" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYj_kOa" role="2k2CA$">
        <property role="2k2CAE" value="32" />
      </node>
    </node>
    <node concept="2k2CBc" id="tFdZYj_kOb" role="2k2CAB">
      <property role="2k2CAy" value="true" />
      <ref role="2k2CAx" node="tFdZYj_kNC" resolve="movimiento" />
    </node>
  </node>
  <node concept="2k2CBf" id="tFdZYjJYrG">
    <property role="TrG5h" value="ExpectativaFalsa" />
    <ref role="2k2CAA" node="tFdZYj_kMW" resolve="CasaConflictos" />
    <node concept="2k2CBc" id="tFdZYjJYrH" role="2k2CAB">
      <property role="2k2CAy" value="true" />
      <ref role="2k2CAx" node="tFdZYj_kMZ" resolve="movimiento" />
      <node concept="2kPEgx" id="tFdZYjJYu0" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kN4" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kN6" resolve="encendida" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYjJYrI" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kMY" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYjJYrJ" role="2k2CA$">
        <property role="2k2CAE" value="10" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYu1" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kN0" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kN2" resolve="enfriando" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYu2" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kN4" resolve="luz" />
        <ref role="2k2CAu" node="tFdZYj_kN5" resolve="apagada" />
      </node>
    </node>
  </node>
</model>

