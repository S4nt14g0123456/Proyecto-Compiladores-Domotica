<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:54bc125d-bc4b-4edc-8e22-c9ffbcfc6dc8(domus.sandbox)">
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
      <concept id="534582551602380329" name="domus.structure.CondicionO" flags="ng" index="2k2CBm" />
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
  <node concept="2k2CB_" id="tFdZYj_kDO">
    <property role="TrG5h" value="CasaInteligente" />
    <node concept="2k2CB$" id="tFdZYj_kDP" role="2k2CB8">
      <property role="TrG5h" value="Sala" />
      <node concept="2k2CBx" id="tFdZYj_kDQ" role="2k2CB5">
        <property role="TrG5h" value="temperatura" />
        <property role="2k2CB1" value="0" />
        <property role="2k2CB0" value="50" />
      </node>
      <node concept="2k2CBw" id="tFdZYj_kDR" role="2k2CB5">
        <property role="TrG5h" value="movimiento" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kDS" role="2k2CB5">
        <property role="TrG5h" value="luzSala" />
        <ref role="2k2CAY" node="tFdZYj_kDT" resolve="apagada" />
        <node concept="2k2CBu" id="tFdZYj_kDT" role="2k2CAZ">
          <property role="TrG5h" value="apagada" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kDU" role="2k2CAZ">
          <property role="TrG5h" value="encendida" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kDV" role="2k2CB5">
        <property role="TrG5h" value="aire" />
        <ref role="2k2CAY" node="tFdZYj_kDW" resolve="apagado" />
        <node concept="2k2CBu" id="tFdZYj_kDW" role="2k2CAZ">
          <property role="TrG5h" value="apagado" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kDX" role="2k2CAZ">
          <property role="TrG5h" value="enfriando" />
        </node>
      </node>
    </node>
    <node concept="2k2CB$" id="tFdZYj_kDY" role="2k2CB8">
      <property role="TrG5h" value="Cocina" />
      <node concept="2k2CBx" id="tFdZYj_kDZ" role="2k2CB5">
        <property role="TrG5h" value="co2" />
        <property role="2k2CB2" value="3XH7y1_zVJ$/PPM" />
        <property role="2k2CB1" value="300" />
        <property role="2k2CB0" value="5000" />
      </node>
      <node concept="2k2CBw" id="tFdZYj_kE0" role="2k2CB5">
        <property role="TrG5h" value="humo" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kE1" role="2k2CB5">
        <property role="TrG5h" value="ventilador" />
        <ref role="2k2CAY" node="tFdZYj_kE2" resolve="apagado" />
        <node concept="2k2CBu" id="tFdZYj_kE2" role="2k2CAZ">
          <property role="TrG5h" value="apagado" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kE3" role="2k2CAZ">
          <property role="TrG5h" value="bajo" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kE4" role="2k2CAZ">
          <property role="TrG5h" value="alto" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kE5" role="2k2CB5">
        <property role="TrG5h" value="alarma" />
        <ref role="2k2CAY" node="tFdZYj_kE6" resolve="silencio" />
        <node concept="2k2CBu" id="tFdZYj_kE6" role="2k2CAZ">
          <property role="TrG5h" value="silencio" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kE7" role="2k2CAZ">
          <property role="TrG5h" value="sonando" />
        </node>
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kE8" role="2k2CB7">
      <property role="TrG5h" value="encenderLuz" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBq" id="tFdZYj_kE9" role="2k2CAV">
        <property role="2k2CAO" value="true" />
        <ref role="2k2CAN" node="tFdZYj_kDR" resolve="movimiento" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEa" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kDS" resolve="luzSala" />
        <ref role="2k2CAu" node="tFdZYj_kDU" resolve="encendida" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEb" role="2k2CB7">
      <property role="TrG5h" value="apagarLuz" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBq" id="tFdZYj_kEc" role="2k2CAV">
        <property role="2k2CAO" value="false" />
        <ref role="2k2CAN" node="tFdZYj_kDR" resolve="movimiento" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEd" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kDS" resolve="luzSala" />
        <ref role="2k2CAu" node="tFdZYj_kDT" resolve="apagada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEe" role="2k2CB7">
      <property role="TrG5h" value="enfriar" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kEf" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kDQ" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kEg" role="2k2CAR">
          <property role="2k2CAE" value="28" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEh" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kDV" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kDX" resolve="enfriando" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEi" role="2k2CB7">
      <property role="TrG5h" value="dejarDeEnfriar" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kEj" role="2k2CAV">
        <property role="2k2CAS" value="583_$U2dyTY/MENOR_IGUAL" />
        <ref role="2k2CAQ" node="tFdZYj_kDQ" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kEk" role="2k2CAR">
          <property role="2k2CAE" value="24" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEl" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kDV" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kDW" resolve="apagado" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEm" role="2k2CB7">
      <property role="TrG5h" value="ahorroEnergia" />
      <property role="2k2CAW" value="3" />
      <node concept="2k2CBn" id="tFdZYj_kEn" role="2k2CAV">
        <node concept="2k2CBl" id="tFdZYj_kEo" role="2k2CAJ">
          <node concept="2k2CBq" id="tFdZYj_kEp" role="2k2CAH">
            <property role="2k2CAO" value="true" />
            <ref role="2k2CAN" node="tFdZYj_kDR" resolve="movimiento" />
          </node>
        </node>
        <node concept="2k2CBr" id="tFdZYj_kEq" role="2k2CAI">
          <property role="2k2CAS" value="583_$U2dyTY/MENOR_IGUAL" />
          <ref role="2k2CAQ" node="tFdZYj_kDQ" resolve="temperatura" />
          <node concept="2k2CBh" id="tFdZYj_kEr" role="2k2CAR">
            <property role="2k2CAE" value="30" />
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEs" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kDV" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kDW" resolve="apagado" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEt" role="2k2CB7">
      <property role="TrG5h" value="aireLimpio" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBr" id="tFdZYj_kEu" role="2k2CAV">
        <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
        <ref role="2k2CAQ" node="tFdZYj_kDZ" resolve="co2" />
        <node concept="2k2CBh" id="tFdZYj_kEv" role="2k2CAR">
          <property role="2k2CAE" value="1000" />
          <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEw" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kE1" resolve="ventilador" />
        <ref role="2k2CAu" node="tFdZYj_kE2" resolve="apagado" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEx" role="2k2CB7">
      <property role="TrG5h" value="ventilacionMedia" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBn" id="tFdZYj_kEy" role="2k2CAV">
        <node concept="2k2CBr" id="tFdZYj_kEz" role="2k2CAJ">
          <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
          <ref role="2k2CAQ" node="tFdZYj_kDZ" resolve="co2" />
          <node concept="2k2CBh" id="tFdZYj_kE$" role="2k2CAR">
            <property role="2k2CAE" value="1000" />
            <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
          </node>
        </node>
        <node concept="2k2CBr" id="tFdZYj_kE_" role="2k2CAI">
          <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
          <ref role="2k2CAQ" node="tFdZYj_kDZ" resolve="co2" />
          <node concept="2k2CBh" id="tFdZYj_kEA" role="2k2CAR">
            <property role="2k2CAE" value="1500" />
            <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEB" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kE1" resolve="ventilador" />
        <ref role="2k2CAu" node="tFdZYj_kE3" resolve="bajo" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEC" role="2k2CB7">
      <property role="TrG5h" value="ventilacionAlta" />
      <property role="2k2CAW" value="3" />
      <node concept="2k2CBr" id="tFdZYj_kED" role="2k2CAV">
        <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
        <ref role="2k2CAQ" node="tFdZYj_kDZ" resolve="co2" />
        <node concept="2k2CBh" id="tFdZYj_kEE" role="2k2CAR">
          <property role="2k2CAE" value="1500" />
          <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEF" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kE1" resolve="ventilador" />
        <ref role="2k2CAu" node="tFdZYj_kE4" resolve="alto" />
      </node>
      <node concept="2k2CBi" id="tFdZYj_kEG" role="2k2CAU">
        <property role="2k2CAF" value="CO2 elevado en la cocina" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEH" role="2k2CB7">
      <property role="TrG5h" value="incendio" />
      <property role="2k2CAW" value="9" />
      <node concept="2k2CBq" id="tFdZYj_kEI" role="2k2CAV">
        <property role="2k2CAO" value="true" />
        <ref role="2k2CAN" node="tFdZYj_kE0" resolve="humo" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEJ" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kE5" resolve="alarma" />
        <ref role="2k2CAu" node="tFdZYj_kE7" resolve="sonando" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEK" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kE1" resolve="ventilador" />
        <ref role="2k2CAu" node="tFdZYj_kE4" resolve="alto" />
      </node>
      <node concept="2k2CBi" id="tFdZYj_kEL" role="2k2CAU">
        <property role="2k2CAF" value="Humo detectado: evacuar" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kEM" role="2k2CB7">
      <property role="TrG5h" value="sinHumo" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBq" id="tFdZYj_kEN" role="2k2CAV">
        <property role="2k2CAO" value="false" />
        <ref role="2k2CAN" node="tFdZYj_kE0" resolve="humo" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kEO" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kE5" resolve="alarma" />
        <ref role="2k2CAu" node="tFdZYj_kE6" resolve="silencio" />
      </node>
    </node>
  </node>
  <node concept="2k2CB_" id="tFdZYj_kEP">
    <property role="TrG5h" value="Oficina" />
    <node concept="2k2CB$" id="tFdZYj_kEQ" role="2k2CB8">
      <property role="TrG5h" value="Despacho" />
      <node concept="2k2CBx" id="tFdZYj_kER" role="2k2CB5">
        <property role="TrG5h" value="luminosidad" />
        <property role="2k2CB2" value="1x8uYsC2oqx/LUX" />
        <property role="2k2CB1" value="0" />
        <property role="2k2CB0" value="2000" />
      </node>
      <node concept="2k2CBw" id="tFdZYj_kES" role="2k2CB5">
        <property role="TrG5h" value="presencia" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kET" role="2k2CB5">
        <property role="TrG5h" value="lampara" />
        <ref role="2k2CAY" node="tFdZYj_kEU" resolve="apagada" />
        <node concept="2k2CBu" id="tFdZYj_kEU" role="2k2CAZ">
          <property role="TrG5h" value="apagada" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kEV" role="2k2CAZ">
          <property role="TrG5h" value="tenue" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kEW" role="2k2CAZ">
          <property role="TrG5h" value="plena" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kEX" role="2k2CB5">
        <property role="TrG5h" value="persiana" />
        <ref role="2k2CAY" node="tFdZYj_kEY" resolve="abierta" />
        <node concept="2k2CBu" id="tFdZYj_kEY" role="2k2CAZ">
          <property role="TrG5h" value="abierta" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kEZ" role="2k2CAZ">
          <property role="TrG5h" value="cerrada" />
        </node>
      </node>
    </node>
    <node concept="2k2CB$" id="tFdZYj_kF0" role="2k2CB8">
      <property role="TrG5h" value="Servidores" />
      <node concept="2k2CBx" id="tFdZYj_kF1" role="2k2CB5">
        <property role="TrG5h" value="tempRack" />
        <property role="2k2CB1" value="10" />
        <property role="2k2CB0" value="60" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kF2" role="2k2CB5">
        <property role="TrG5h" value="climatizador" />
        <ref role="2k2CAY" node="tFdZYj_kF3" resolve="reposo" />
        <node concept="2k2CBu" id="tFdZYj_kF3" role="2k2CAZ">
          <property role="TrG5h" value="reposo" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kF4" role="2k2CAZ">
          <property role="TrG5h" value="enfriando" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kF5" role="2k2CAZ">
          <property role="TrG5h" value="emergencia" />
        </node>
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kF6" role="2k2CB7">
      <property role="TrG5h" value="luzPlena" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBn" id="tFdZYj_kF7" role="2k2CAV">
        <node concept="2k2CBq" id="tFdZYj_kF8" role="2k2CAJ">
          <property role="2k2CAO" value="true" />
          <ref role="2k2CAN" node="tFdZYj_kES" resolve="presencia" />
        </node>
        <node concept="2k2CBr" id="tFdZYj_kF9" role="2k2CAI">
          <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
          <ref role="2k2CAQ" node="tFdZYj_kER" resolve="luminosidad" />
          <node concept="2k2CBh" id="tFdZYj_kFa" role="2k2CAR">
            <property role="2k2CAE" value="300" />
            <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFb" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kET" resolve="lampara" />
        <ref role="2k2CAu" node="tFdZYj_kEW" resolve="plena" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kFc" role="2k2CB7">
      <property role="TrG5h" value="luzTenue" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBn" id="tFdZYj_kFd" role="2k2CAV">
        <node concept="2k2CBq" id="tFdZYj_kFe" role="2k2CAJ">
          <property role="2k2CAO" value="true" />
          <ref role="2k2CAN" node="tFdZYj_kES" resolve="presencia" />
        </node>
        <node concept="2k2CBn" id="tFdZYj_kFf" role="2k2CAI">
          <node concept="2k2CBr" id="tFdZYj_kFg" role="2k2CAJ">
            <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
            <ref role="2k2CAQ" node="tFdZYj_kER" resolve="luminosidad" />
            <node concept="2k2CBh" id="tFdZYj_kFh" role="2k2CAR">
              <property role="2k2CAE" value="300" />
              <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
            </node>
          </node>
          <node concept="2k2CBr" id="tFdZYj_kFi" role="2k2CAI">
            <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
            <ref role="2k2CAQ" node="tFdZYj_kER" resolve="luminosidad" />
            <node concept="2k2CBh" id="tFdZYj_kFj" role="2k2CAR">
              <property role="2k2CAE" value="700" />
              <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
            </node>
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFk" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kET" resolve="lampara" />
        <ref role="2k2CAu" node="tFdZYj_kEV" resolve="tenue" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kFl" role="2k2CB7">
      <property role="TrG5h" value="luzApagada" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBm" id="tFdZYj_kFm" role="2k2CAV">
        <node concept="2k2CBl" id="tFdZYj_kFn" role="2k2CAJ">
          <node concept="2k2CBq" id="tFdZYj_kFo" role="2k2CAH">
            <property role="2k2CAO" value="true" />
            <ref role="2k2CAN" node="tFdZYj_kES" resolve="presencia" />
          </node>
        </node>
        <node concept="2k2CBr" id="tFdZYj_kFp" role="2k2CAI">
          <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
          <ref role="2k2CAQ" node="tFdZYj_kER" resolve="luminosidad" />
          <node concept="2k2CBh" id="tFdZYj_kFq" role="2k2CAR">
            <property role="2k2CAE" value="700" />
            <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFr" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kET" resolve="lampara" />
        <ref role="2k2CAu" node="tFdZYj_kEU" resolve="apagada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kFs" role="2k2CB7">
      <property role="TrG5h" value="deslumbramiento" />
      <property role="2k2CAW" value="3" />
      <node concept="2k2CBr" id="tFdZYj_kFt" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kER" resolve="luminosidad" />
        <node concept="2k2CBh" id="tFdZYj_kFu" role="2k2CAR">
          <property role="2k2CAE" value="1500" />
          <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFv" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kEX" resolve="persiana" />
        <ref role="2k2CAu" node="tFdZYj_kEZ" resolve="cerrada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kFw" role="2k2CB7">
      <property role="TrG5h" value="abrirPersiana" />
      <property role="2k2CAW" value="3" />
      <node concept="2k2CBr" id="tFdZYj_kFx" role="2k2CAV">
        <property role="2k2CAS" value="583_$U2dyTY/MENOR_IGUAL" />
        <ref role="2k2CAQ" node="tFdZYj_kER" resolve="luminosidad" />
        <node concept="2k2CBh" id="tFdZYj_kFy" role="2k2CAR">
          <property role="2k2CAE" value="1500" />
          <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFz" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kEX" resolve="persiana" />
        <ref role="2k2CAu" node="tFdZYj_kEY" resolve="abierta" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kF$" role="2k2CB7">
      <property role="TrG5h" value="rackTibio" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBr" id="tFdZYj_kF_" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kF1" resolve="tempRack" />
        <node concept="2k2CBh" id="tFdZYj_kFA" role="2k2CAR">
          <property role="2k2CAE" value="30" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFB" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kF2" resolve="climatizador" />
        <ref role="2k2CAu" node="tFdZYj_kF4" resolve="enfriando" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kFC" role="2k2CB7">
      <property role="TrG5h" value="rackNormal" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBr" id="tFdZYj_kFD" role="2k2CAV">
        <property role="2k2CAS" value="583_$U2dyTY/MENOR_IGUAL" />
        <ref role="2k2CAQ" node="tFdZYj_kF1" resolve="tempRack" />
        <node concept="2k2CBh" id="tFdZYj_kFE" role="2k2CAR">
          <property role="2k2CAE" value="27" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFF" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kF2" resolve="climatizador" />
        <ref role="2k2CAu" node="tFdZYj_kF3" resolve="reposo" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kFG" role="2k2CB7">
      <property role="TrG5h" value="rackCritico" />
      <property role="2k2CAW" value="5" />
      <node concept="2k2CBr" id="tFdZYj_kFH" role="2k2CAV">
        <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
        <ref role="2k2CAQ" node="tFdZYj_kF1" resolve="tempRack" />
        <node concept="2k2CBh" id="tFdZYj_kFI" role="2k2CAR">
          <property role="2k2CAE" value="45" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kFJ" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kF2" resolve="climatizador" />
        <ref role="2k2CAu" node="tFdZYj_kF5" resolve="emergencia" />
      </node>
      <node concept="2k2CBi" id="tFdZYj_kFK" role="2k2CAU">
        <property role="2k2CAF" value="Temperatura critica en servidores" />
      </node>
    </node>
  </node>
  <node concept="2k2CB_" id="tFdZYj_kFL">
    <property role="TrG5h" value="Invernadero" />
    <node concept="2k2CB$" id="tFdZYj_kFM" role="2k2CB8">
      <property role="TrG5h" value="Nave" />
      <node concept="2k2CBx" id="tFdZYj_kFN" role="2k2CB5">
        <property role="TrG5h" value="humedadSuelo" />
        <property role="2k2CB2" value="2dX9Q9DiLOR/PORCENTAJE" />
        <property role="2k2CB1" value="0" />
        <property role="2k2CB0" value="100" />
      </node>
      <node concept="2k2CBx" id="tFdZYj_kFO" role="2k2CB5">
        <property role="TrG5h" value="temperatura" />
        <property role="2k2CB1" value="-10" />
        <property role="2k2CB0" value="50" />
      </node>
      <node concept="2k2CBw" id="tFdZYj_kFP" role="2k2CB5">
        <property role="TrG5h" value="lluvia" />
      </node>
      <node concept="2k2CBv" id="tFdZYj_kFQ" role="2k2CB5">
        <property role="TrG5h" value="riego" />
        <ref role="2k2CAY" node="tFdZYj_kFR" resolve="apagado" />
        <node concept="2k2CBu" id="tFdZYj_kFR" role="2k2CAZ">
          <property role="TrG5h" value="apagado" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kFS" role="2k2CAZ">
          <property role="TrG5h" value="regando" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kFT" role="2k2CB5">
        <property role="TrG5h" value="ventana" />
        <ref role="2k2CAY" node="tFdZYj_kFU" resolve="cerrada" />
        <node concept="2k2CBu" id="tFdZYj_kFU" role="2k2CAZ">
          <property role="TrG5h" value="cerrada" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kFV" role="2k2CAZ">
          <property role="TrG5h" value="abierta" />
        </node>
      </node>
      <node concept="2k2CBv" id="tFdZYj_kFW" role="2k2CB5">
        <property role="TrG5h" value="calefactor" />
        <ref role="2k2CAY" node="tFdZYj_kFX" resolve="apagado" />
        <node concept="2k2CBu" id="tFdZYj_kFX" role="2k2CAZ">
          <property role="TrG5h" value="apagado" />
        </node>
        <node concept="2k2CBu" id="tFdZYj_kFY" role="2k2CAZ">
          <property role="TrG5h" value="encendido" />
        </node>
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kFZ" role="2k2CB7">
      <property role="TrG5h" value="regar" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBn" id="tFdZYj_kG0" role="2k2CAV">
        <node concept="2k2CBr" id="tFdZYj_kG1" role="2k2CAJ">
          <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
          <ref role="2k2CAQ" node="tFdZYj_kFN" resolve="humedadSuelo" />
          <node concept="2k2CBh" id="tFdZYj_kG2" role="2k2CAR">
            <property role="2k2CAE" value="30" />
            <property role="2k2CAD" value="2dX9Q9DiLOR/PORCENTAJE" />
          </node>
        </node>
        <node concept="2k2CBl" id="tFdZYj_kG3" role="2k2CAI">
          <node concept="2k2CBq" id="tFdZYj_kG4" role="2k2CAH">
            <property role="2k2CAO" value="true" />
            <ref role="2k2CAN" node="tFdZYj_kFP" resolve="lluvia" />
          </node>
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kG5" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFQ" resolve="riego" />
        <ref role="2k2CAu" node="tFdZYj_kFS" resolve="regando" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kG6" role="2k2CB7">
      <property role="TrG5h" value="pararRiego" />
      <property role="2k2CAW" value="1" />
      <node concept="2k2CBm" id="tFdZYj_kG7" role="2k2CAV">
        <node concept="2k2CBr" id="tFdZYj_kG8" role="2k2CAJ">
          <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
          <ref role="2k2CAQ" node="tFdZYj_kFN" resolve="humedadSuelo" />
          <node concept="2k2CBh" id="tFdZYj_kG9" role="2k2CAR">
            <property role="2k2CAE" value="60" />
            <property role="2k2CAD" value="2dX9Q9DiLOR/PORCENTAJE" />
          </node>
        </node>
        <node concept="2k2CBq" id="tFdZYj_kGa" role="2k2CAI">
          <property role="2k2CAO" value="true" />
          <ref role="2k2CAN" node="tFdZYj_kFP" resolve="lluvia" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kGb" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFQ" resolve="riego" />
        <ref role="2k2CAu" node="tFdZYj_kFR" resolve="apagado" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kGc" role="2k2CB7">
      <property role="TrG5h" value="ventilar" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kGd" role="2k2CAV">
        <ref role="2k2CAQ" node="tFdZYj_kFO" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kGe" role="2k2CAR">
          <property role="2k2CAE" value="30" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kGf" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFT" resolve="ventana" />
        <ref role="2k2CAu" node="tFdZYj_kFV" resolve="abierta" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kGg" role="2k2CB7">
      <property role="TrG5h" value="cerrarVentana" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kGh" role="2k2CAV">
        <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
        <ref role="2k2CAQ" node="tFdZYj_kFO" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kGi" role="2k2CAR">
          <property role="2k2CAE" value="25" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kGj" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFT" resolve="ventana" />
        <ref role="2k2CAu" node="tFdZYj_kFU" resolve="cerrada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kGk" role="2k2CB7">
      <property role="TrG5h" value="cerrarPorLluvia" />
      <property role="2k2CAW" value="4" />
      <node concept="2k2CBq" id="tFdZYj_kGl" role="2k2CAV">
        <property role="2k2CAO" value="true" />
        <ref role="2k2CAN" node="tFdZYj_kFP" resolve="lluvia" />
      </node>
      <node concept="2k2CBj" id="tFdZYj_kGm" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFT" resolve="ventana" />
        <ref role="2k2CAu" node="tFdZYj_kFU" resolve="cerrada" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kGn" role="2k2CB7">
      <property role="TrG5h" value="calentar" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kGo" role="2k2CAV">
        <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
        <ref role="2k2CAQ" node="tFdZYj_kFO" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kGp" role="2k2CAR">
          <property role="2k2CAE" value="5" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kGq" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFW" resolve="calefactor" />
        <ref role="2k2CAu" node="tFdZYj_kFY" resolve="encendido" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kGr" role="2k2CB7">
      <property role="TrG5h" value="noCalentar" />
      <property role="2k2CAW" value="2" />
      <node concept="2k2CBr" id="tFdZYj_kGs" role="2k2CAV">
        <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
        <ref role="2k2CAQ" node="tFdZYj_kFO" resolve="temperatura" />
        <node concept="2k2CBh" id="tFdZYj_kGt" role="2k2CAR">
          <property role="2k2CAE" value="10" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kGu" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFW" resolve="calefactor" />
        <ref role="2k2CAu" node="tFdZYj_kFX" resolve="apagado" />
      </node>
    </node>
    <node concept="2k2CBt" id="tFdZYj_kGv" role="2k2CB7">
      <property role="TrG5h" value="protegerCalor" />
      <property role="2k2CAW" value="3" />
      <node concept="2k2CBn" id="tFdZYj_kGw" role="2k2CAV">
        <node concept="2k2CBp" id="tFdZYj_kGx" role="2k2CAJ">
          <ref role="2k2CAv" node="tFdZYj_kFW" resolve="calefactor" />
          <ref role="2k2CAu" node="tFdZYj_kFY" resolve="encendido" />
        </node>
        <node concept="2k2CBp" id="tFdZYj_kGy" role="2k2CAI">
          <ref role="2k2CAv" node="tFdZYj_kFT" resolve="ventana" />
          <ref role="2k2CAu" node="tFdZYj_kFV" resolve="abierta" />
        </node>
      </node>
      <node concept="2k2CBj" id="tFdZYj_kGz" role="2k2CAU">
        <ref role="2k2CAv" node="tFdZYj_kFT" resolve="ventana" />
        <ref role="2k2CAu" node="tFdZYj_kFU" resolve="cerrada" />
      </node>
    </node>
  </node>
  <node concept="2k2CBf" id="tFdZYj_kG$">
    <property role="TrG5h" value="DiaTipico" />
    <ref role="2k2CAA" node="tFdZYj_kDO" resolve="CasaInteligente" />
    <node concept="2k2CBc" id="tFdZYj_kG_" role="2k2CAB">
      <property role="2k2CAy" value="true" />
      <ref role="2k2CAx" node="tFdZYj_kDR" resolve="movimiento" />
      <node concept="2kPEgx" id="tFdZYjJYrK" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kDS" resolve="luzSala" />
        <ref role="2k2CAu" node="tFdZYj_kDU" resolve="encendida" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGA" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kDQ" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYj_kGB" role="2k2CA$">
        <property role="2k2CAE" value="31" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYrL" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kDV" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kDX" resolve="enfriando" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGC" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kDZ" resolve="co2" />
      <node concept="2k2CBh" id="tFdZYj_kGD" role="2k2CA$">
        <property role="2k2CAE" value="1200" />
        <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGE" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kDZ" resolve="co2" />
      <node concept="2k2CBh" id="tFdZYj_kGF" role="2k2CA$">
        <property role="2k2CAE" value="1800" />
        <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYrM" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kE1" resolve="ventilador" />
        <ref role="2k2CAu" node="tFdZYj_kE4" resolve="alto" />
      </node>
    </node>
    <node concept="2k2CBc" id="tFdZYj_kGG" role="2k2CAB">
      <property role="2k2CAy" value="true" />
      <ref role="2k2CAx" node="tFdZYj_kE0" resolve="humo" />
      <node concept="2kPEgx" id="tFdZYjJYrN" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kE5" resolve="alarma" />
        <ref role="2k2CAu" node="tFdZYj_kE7" resolve="sonando" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYrO" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kE1" resolve="ventilador" />
        <ref role="2k2CAu" node="tFdZYj_kE4" resolve="alto" />
      </node>
    </node>
    <node concept="2k2CBc" id="tFdZYj_kGH" role="2k2CAB">
      <property role="2k2CAy" value="false" />
      <ref role="2k2CAx" node="tFdZYj_kE0" resolve="humo" />
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGI" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kDZ" resolve="co2" />
      <node concept="2k2CBh" id="tFdZYj_kGJ" role="2k2CA$">
        <property role="2k2CAE" value="800" />
        <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
      </node>
    </node>
    <node concept="2k2CBc" id="tFdZYj_kGK" role="2k2CAB">
      <property role="2k2CAy" value="false" />
      <ref role="2k2CAx" node="tFdZYj_kDR" resolve="movimiento" />
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGL" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kDQ" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYj_kGM" role="2k2CA$">
        <property role="2k2CAE" value="22" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYrP" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kDV" resolve="aire" />
        <ref role="2k2CAu" node="tFdZYj_kDW" resolve="apagado" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYrQ" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kDS" resolve="luzSala" />
        <ref role="2k2CAu" node="tFdZYj_kDT" resolve="apagada" />
      </node>
    </node>
  </node>
  <node concept="2k2CBf" id="tFdZYj_kGN">
    <property role="TrG5h" value="Jornada" />
    <ref role="2k2CAA" node="tFdZYj_kEP" resolve="Oficina" />
    <node concept="2k2CBc" id="tFdZYj_kGO" role="2k2CAB">
      <property role="2k2CAy" value="true" />
      <ref role="2k2CAx" node="tFdZYj_kES" resolve="presencia" />
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGP" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kER" resolve="luminosidad" />
      <node concept="2k2CBh" id="tFdZYj_kGQ" role="2k2CA$">
        <property role="2k2CAE" value="200" />
        <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYsv" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kET" resolve="lampara" />
        <ref role="2k2CAu" node="tFdZYj_kEW" resolve="plena" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGR" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kER" resolve="luminosidad" />
      <node concept="2k2CBh" id="tFdZYj_kGS" role="2k2CA$">
        <property role="2k2CAE" value="500" />
        <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGT" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kER" resolve="luminosidad" />
      <node concept="2k2CBh" id="tFdZYj_kGU" role="2k2CA$">
        <property role="2k2CAE" value="1600" />
        <property role="2k2CAD" value="1x8uYsC2oqx/LUX" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYsw" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kEX" resolve="persiana" />
        <ref role="2k2CAu" node="tFdZYj_kEZ" resolve="cerrada" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYsx" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kET" resolve="lampara" />
        <ref role="2k2CAu" node="tFdZYj_kEU" resolve="apagada" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGV" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kF1" resolve="tempRack" />
      <node concept="2k2CBh" id="tFdZYj_kGW" role="2k2CA$">
        <property role="2k2CAE" value="35" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGX" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kF1" resolve="tempRack" />
      <node concept="2k2CBh" id="tFdZYj_kGY" role="2k2CA$">
        <property role="2k2CAE" value="50" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYsy" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kF2" resolve="climatizador" />
        <ref role="2k2CAu" node="tFdZYj_kF5" resolve="emergencia" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kGZ" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kF1" resolve="tempRack" />
      <node concept="2k2CBh" id="tFdZYj_kH0" role="2k2CA$">
        <property role="2k2CAE" value="25" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYsz" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kF2" resolve="climatizador" />
        <ref role="2k2CAu" node="tFdZYj_kF3" resolve="reposo" />
      </node>
    </node>
    <node concept="2k2CBc" id="tFdZYj_kH1" role="2k2CAB">
      <property role="2k2CAy" value="false" />
      <ref role="2k2CAx" node="tFdZYj_kES" resolve="presencia" />
    </node>
  </node>
  <node concept="2k2CBf" id="tFdZYj_kH2">
    <property role="TrG5h" value="Temporada" />
    <ref role="2k2CAA" node="tFdZYj_kFL" resolve="Invernadero" />
    <node concept="2k2CBd" id="tFdZYj_kH3" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kFN" resolve="humedadSuelo" />
      <node concept="2k2CBh" id="tFdZYj_kH4" role="2k2CA$">
        <property role="2k2CAE" value="20" />
        <property role="2k2CAD" value="2dX9Q9DiLOR/PORCENTAJE" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYtk" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kFQ" resolve="riego" />
        <ref role="2k2CAu" node="tFdZYj_kFS" resolve="regando" />
      </node>
    </node>
    <node concept="2k2CBc" id="tFdZYj_kH5" role="2k2CAB">
      <property role="2k2CAy" value="true" />
      <ref role="2k2CAx" node="tFdZYj_kFP" resolve="lluvia" />
      <node concept="2kPEgx" id="tFdZYjJYtl" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kFQ" resolve="riego" />
        <ref role="2k2CAu" node="tFdZYj_kFR" resolve="apagado" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYtm" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kFT" resolve="ventana" />
        <ref role="2k2CAu" node="tFdZYj_kFU" resolve="cerrada" />
      </node>
    </node>
    <node concept="2k2CBc" id="tFdZYj_kH6" role="2k2CAB">
      <property role="2k2CAy" value="false" />
      <ref role="2k2CAx" node="tFdZYj_kFP" resolve="lluvia" />
    </node>
    <node concept="2k2CBd" id="tFdZYj_kH7" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kFO" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYj_kH8" role="2k2CA$">
        <property role="2k2CAE" value="33" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kH9" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kFO" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYj_kHa" role="2k2CA$">
        <property role="2k2CAE" value="2" />
      </node>
      <node concept="2kPEgx" id="tFdZYjJYtn" role="2kPEgs">
        <ref role="2k2CAv" node="tFdZYj_kFW" resolve="calefactor" />
        <ref role="2k2CAu" node="tFdZYj_kFY" resolve="encendido" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kHb" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kFO" resolve="temperatura" />
      <node concept="2k2CBh" id="tFdZYj_kHc" role="2k2CA$">
        <property role="2k2CAE" value="15" />
      </node>
    </node>
    <node concept="2k2CBd" id="tFdZYj_kHd" role="2k2CAB">
      <ref role="2k2CAz" node="tFdZYj_kFN" resolve="humedadSuelo" />
      <node concept="2k2CBh" id="tFdZYj_kHe" role="2k2CA$">
        <property role="2k2CAE" value="70" />
        <property role="2k2CAD" value="2dX9Q9DiLOR/PORCENTAJE" />
      </node>
    </node>
  </node>
</model>

