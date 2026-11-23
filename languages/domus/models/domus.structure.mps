<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:f4b58eb7-879c-4d6a-a0ec-881f75e20218(domus.structure)">
  <persistence version="9" />
  <languages>
    <devkit ref="78434eb8-b0e5-444b-850d-e7c4ad2da9ab(jetbrains.mps.devkit.aspect.structure)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" implicit="true" />
  </imports>
  <registry>
    <language id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure">
      <concept id="3348158742936976480" name="jetbrains.mps.lang.structure.structure.EnumerationMemberDeclaration" flags="ng" index="25R33">
        <property id="1421157252384165432" name="memberId" index="3tVfz5" />
        <property id="672037151186491528" name="presentation" index="1L1pqM" />
      </concept>
      <concept id="3348158742936976479" name="jetbrains.mps.lang.structure.structure.EnumerationDeclaration" flags="ng" index="25R3W">
        <reference id="1075010451642646892" name="defaultMember" index="1H5jkz" />
        <child id="3348158742936976577" name="members" index="25R1y" />
      </concept>
      <concept id="1082978164218" name="jetbrains.mps.lang.structure.structure.DataTypeDeclaration" flags="ng" index="AxPO6">
        <property id="7791109065626895363" name="datatypeId" index="3F6X1D" />
      </concept>
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <property id="4628067390765907488" name="conceptShortDescription" index="R4oN_" />
        <property id="4628067390765956802" name="abstract" index="R5$K7" />
        <property id="5092175715804935370" name="conceptAlias" index="34LRSv" />
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
        <child id="1071489727084" name="propertyDeclaration" index="1TKVEl" />
      </concept>
      <concept id="1169125989551" name="jetbrains.mps.lang.structure.structure.InterfaceConceptDeclaration" flags="ig" index="PlHQZ">
        <child id="1169127546356" name="extends" index="PrDN$" />
      </concept>
      <concept id="1169127622168" name="jetbrains.mps.lang.structure.structure.InterfaceConceptReference" flags="ig" index="PrWs8">
        <reference id="1169127628841" name="intfc" index="PrY4T" />
      </concept>
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <property id="1096454100552" name="rootable" index="19KtqR" />
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
        <child id="1169129564478" name="implements" index="PzmwI" />
      </concept>
      <concept id="1071489288299" name="jetbrains.mps.lang.structure.structure.PropertyDeclaration" flags="ig" index="1TJgyi">
        <property id="241647608299431129" name="propertyId" index="IQ2nx" />
        <reference id="1082985295845" name="dataType" index="AX2Wp" />
      </concept>
      <concept id="1071489288298" name="jetbrains.mps.lang.structure.structure.LinkDeclaration" flags="ig" index="1TJgyj">
        <property id="1071599776563" name="role" index="20kJfa" />
        <property id="1071599893252" name="sourceCardinality" index="20lbJX" />
        <property id="1071599937831" name="metaClass" index="20lmBu" />
        <property id="241647608299431140" name="linkId" index="IQ2ns" />
        <reference id="1071599976176" name="target" index="20lvS9" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <property id="1193676396447" name="virtualPackage" index="3GE5qa" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="25R3W" id="tFdZYjorS7">
    <property role="3F6X1D" value="534582551602380295" />
    <property role="TrG5h" value="Unidad" />
    <ref role="1H5jkz" node="tFdZYjorS9" resolve="CELSIUS" />
    <node concept="25R33" id="tFdZYjorS9" role="25R1y">
      <property role="3tVfz5" value="9096055922029040763" />
      <property role="TrG5h" value="CELSIUS" />
      <property role="1L1pqM" value="°C" />
    </node>
    <node concept="25R33" id="tFdZYjorSa" role="25R1y">
      <property role="3tVfz5" value="2557243467043118391" />
      <property role="TrG5h" value="PORCENTAJE" />
      <property role="1L1pqM" value="%" />
    </node>
    <node concept="25R33" id="tFdZYjorSb" role="25R1y">
      <property role="3tVfz5" value="1749784687972812449" />
      <property role="TrG5h" value="LUX" />
      <property role="1L1pqM" value="lx" />
    </node>
    <node concept="25R33" id="tFdZYjorSc" role="25R1y">
      <property role="3tVfz5" value="4570342321342626788" />
      <property role="TrG5h" value="PPM" />
      <property role="1L1pqM" value="ppm" />
    </node>
    <node concept="25R33" id="tFdZYjorSd" role="25R1y">
      <property role="3tVfz5" value="4762748182247414290" />
      <property role="TrG5h" value="VATIOS" />
      <property role="1L1pqM" value="W" />
    </node>
  </node>
  <node concept="25R3W" id="tFdZYjorSg">
    <property role="3F6X1D" value="534582551602380304" />
    <property role="TrG5h" value="Comparador" />
    <ref role="1H5jkz" node="tFdZYjorSk" resolve="MAYOR" />
    <node concept="25R33" id="tFdZYjorSi" role="25R1y">
      <property role="3tVfz5" value="4219538333807924516" />
      <property role="TrG5h" value="MENOR" />
      <property role="1L1pqM" value="&lt;" />
    </node>
    <node concept="25R33" id="tFdZYjorSj" role="25R1y">
      <property role="3tVfz5" value="5909732399976427134" />
      <property role="TrG5h" value="MENOR_IGUAL" />
      <property role="1L1pqM" value="&lt;=" />
    </node>
    <node concept="25R33" id="tFdZYjorSk" role="25R1y">
      <property role="3tVfz5" value="6237043454030331130" />
      <property role="TrG5h" value="MAYOR" />
      <property role="1L1pqM" value="&gt;" />
    </node>
    <node concept="25R33" id="tFdZYjorSl" role="25R1y">
      <property role="3tVfz5" value="672685694385831973" />
      <property role="TrG5h" value="MAYOR_IGUAL" />
      <property role="1L1pqM" value="&gt;=" />
    </node>
    <node concept="25R33" id="tFdZYjorSm" role="25R1y">
      <property role="3tVfz5" value="9112028766765890286" />
      <property role="TrG5h" value="IGUAL" />
      <property role="1L1pqM" value="==" />
    </node>
    <node concept="25R33" id="tFdZYjorSn" role="25R1y">
      <property role="3tVfz5" value="7589446116899039135" />
      <property role="TrG5h" value="DISTINTO" />
      <property role="1L1pqM" value="!=" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSq">
    <property role="EcuMT" value="534582551602380314" />
    <property role="TrG5h" value="Hogar" />
    <property role="34LRSv" value="hogar" />
    <property role="R4oN_" value="Modelo domótico: habitaciones, dispositivos y reglas" />
    <property role="19KtqR" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="tFdZYjorSR" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380343" />
      <property role="20kJfa" value="habitaciones" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="tFdZYjorSr" resolve="Habitacion" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorSS" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380344" />
      <property role="20kJfa" value="reglas" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="tFdZYjorSy" resolve="Regla" />
    </node>
    <node concept="PrWs8" id="tFdZYjorST" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSr">
    <property role="EcuMT" value="534582551602380315" />
    <property role="TrG5h" value="Habitacion" />
    <property role="34LRSv" value="habitacion" />
    <property role="R4oN_" value="Habitación que agrupa dispositivos" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="tFdZYjorSU" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380346" />
      <property role="20kJfa" value="dispositivos" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="tFdZYjorSs" resolve="Dispositivo" />
    </node>
    <node concept="PrWs8" id="tFdZYjorSV" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSO" resolve="IElementoHogar" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSs">
    <property role="EcuMT" value="534582551602380316" />
    <property role="TrG5h" value="Dispositivo" />
    <property role="R4oN_" value="Dispositivo físico del hogar" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="tFdZYjorSW" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSO" resolve="IElementoHogar" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSt">
    <property role="EcuMT" value="534582551602380317" />
    <property role="TrG5h" value="Sensor" />
    <property role="R4oN_" value="Dispositivo que observa el entorno" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" node="tFdZYjorSs" resolve="Dispositivo" />
  </node>
  <node concept="1TIwiD" id="tFdZYjorSu">
    <property role="EcuMT" value="534582551602380318" />
    <property role="TrG5h" value="SensorNumerico" />
    <property role="34LRSv" value="sensor numerico" />
    <property role="R4oN_" value="Sensor con valor entero en un rango y una unidad" />
    <ref role="1TJDcQ" node="tFdZYjorSt" resolve="Sensor" />
    <node concept="1TJgyi" id="tFdZYjorSX" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380349" />
      <property role="TrG5h" value="unidad" />
      <ref role="AX2Wp" node="tFdZYjorS7" resolve="Unidad" />
    </node>
    <node concept="1TJgyi" id="tFdZYjorSY" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380350" />
      <property role="TrG5h" value="minimo" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyi" id="tFdZYjorSZ" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380351" />
      <property role="TrG5h" value="maximo" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSv">
    <property role="EcuMT" value="534582551602380319" />
    <property role="TrG5h" value="SensorBinario" />
    <property role="34LRSv" value="sensor binario" />
    <property role="R4oN_" value="Sensor de dos valores (activo / inactivo)" />
    <ref role="1TJDcQ" node="tFdZYjorSt" resolve="Sensor" />
  </node>
  <node concept="1TIwiD" id="tFdZYjorSw">
    <property role="EcuMT" value="534582551602380320" />
    <property role="TrG5h" value="Actuador" />
    <property role="34LRSv" value="actuador" />
    <property role="R4oN_" value="Dispositivo con un conjunto finito de estados (autómata)" />
    <ref role="1TJDcQ" node="tFdZYjorSs" resolve="Dispositivo" />
    <node concept="1TJgyj" id="tFdZYjorT0" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380352" />
      <property role="20kJfa" value="estados" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="tFdZYjorSx" resolve="Estado" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorT1" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380353" />
      <property role="20kJfa" value="inicial" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSx" resolve="Estado" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSx">
    <property role="EcuMT" value="534582551602380321" />
    <property role="TrG5h" value="Estado" />
    <property role="34LRSv" value="estado" />
    <property role="R4oN_" value="Estado de un actuador" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="tFdZYjorT2" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSy">
    <property role="EcuMT" value="534582551602380322" />
    <property role="TrG5h" value="Regla" />
    <property role="34LRSv" value="regla" />
    <property role="R4oN_" value="Regla evento-condición-acción" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="tFdZYjorT3" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380355" />
      <property role="TrG5h" value="prioridad" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorT4" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380356" />
      <property role="20kJfa" value="condicion" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSz" resolve="Condicion" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorT5" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380357" />
      <property role="20kJfa" value="acciones" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="tFdZYjorSF" resolve="Accion" />
    </node>
    <node concept="PrWs8" id="tFdZYjorT6" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSO" resolve="IElementoHogar" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSz">
    <property role="EcuMT" value="534582551602380323" />
    <property role="TrG5h" value="Condicion" />
    <property role="R4oN_" value="Fórmula lógica sobre sensores y estados" />
    <property role="R5$K7" value="true" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="tFdZYjorS$">
    <property role="EcuMT" value="534582551602380324" />
    <property role="TrG5h" value="CondicionNumerica" />
    <property role="34LRSv" value="comparar" />
    <property role="R4oN_" value="sensor &lt;op&gt; cantidad" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" node="tFdZYjorSz" resolve="Condicion" />
    <node concept="1TJgyi" id="tFdZYjorT7" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380359" />
      <property role="TrG5h" value="operador" />
      <ref role="AX2Wp" node="tFdZYjorSg" resolve="Comparador" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorT8" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380360" />
      <property role="20kJfa" value="valor" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSI" resolve="Cantidad" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorT9" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380361" />
      <property role="20kJfa" value="sensor" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSu" resolve="SensorNumerico" />
    </node>
    <node concept="PrWs8" id="tFdZYjorTa" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSP" resolve="ICondicionAtomica" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorS_">
    <property role="EcuMT" value="534582551602380325" />
    <property role="TrG5h" value="CondicionBinaria" />
    <property role="34LRSv" value="detecta" />
    <property role="R4oN_" value="sensor binario activo / inactivo" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" node="tFdZYjorSz" resolve="Condicion" />
    <node concept="1TJgyi" id="tFdZYjorTb" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380363" />
      <property role="TrG5h" value="activo" />
      <ref role="AX2Wp" to="tpck:fKAQMTB" resolve="boolean" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorTc" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380364" />
      <property role="20kJfa" value="sensor" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSv" resolve="SensorBinario" />
    </node>
    <node concept="PrWs8" id="tFdZYjorTd" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSP" resolve="ICondicionAtomica" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSA">
    <property role="EcuMT" value="534582551602380326" />
    <property role="TrG5h" value="CondicionEstado" />
    <property role="34LRSv" value="esta" />
    <property role="R4oN_" value="actuador está en estado" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" node="tFdZYjorSz" resolve="Condicion" />
    <node concept="PrWs8" id="tFdZYjorTe" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSP" resolve="ICondicionAtomica" />
    </node>
    <node concept="PrWs8" id="tFdZYjorTf" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSQ" resolve="IEstadoDeActuador" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSB">
    <property role="EcuMT" value="534582551602380327" />
    <property role="TrG5h" value="CondicionCompuesta" />
    <property role="R4oN_" value="Conectivo lógico binario" />
    <property role="R5$K7" value="true" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" node="tFdZYjorSz" resolve="Condicion" />
    <node concept="1TJgyj" id="tFdZYjorTg" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380368" />
      <property role="20kJfa" value="izquierda" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSz" resolve="Condicion" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorTh" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380369" />
      <property role="20kJfa" value="derecha" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSz" resolve="Condicion" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSC">
    <property role="EcuMT" value="534582551602380328" />
    <property role="TrG5h" value="CondicionY" />
    <property role="34LRSv" value="y" />
    <property role="R4oN_" value="Conjunción" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" node="tFdZYjorSB" resolve="CondicionCompuesta" />
  </node>
  <node concept="1TIwiD" id="tFdZYjorSD">
    <property role="EcuMT" value="534582551602380329" />
    <property role="TrG5h" value="CondicionO" />
    <property role="34LRSv" value="o" />
    <property role="R4oN_" value="Disyunción" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" node="tFdZYjorSB" resolve="CondicionCompuesta" />
  </node>
  <node concept="1TIwiD" id="tFdZYjorSE">
    <property role="EcuMT" value="534582551602380330" />
    <property role="TrG5h" value="CondicionNo" />
    <property role="34LRSv" value="no" />
    <property role="R4oN_" value="Negación" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1TJDcQ" node="tFdZYjorSz" resolve="Condicion" />
    <node concept="1TJgyj" id="tFdZYjorTi" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380370" />
      <property role="20kJfa" value="operando" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSz" resolve="Condicion" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSF">
    <property role="EcuMT" value="534582551602380331" />
    <property role="TrG5h" value="Accion" />
    <property role="R4oN_" value="Efecto de una regla" />
    <property role="R5$K7" value="true" />
    <property role="3GE5qa" value="acciones" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="tFdZYjorSG">
    <property role="EcuMT" value="534582551602380332" />
    <property role="TrG5h" value="AccionCambiarEstado" />
    <property role="34LRSv" value="poner" />
    <property role="R4oN_" value="Lleva un actuador a un estado" />
    <property role="3GE5qa" value="acciones" />
    <ref role="1TJDcQ" node="tFdZYjorSF" resolve="Accion" />
    <node concept="PrWs8" id="tFdZYjorTj" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSQ" resolve="IEstadoDeActuador" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSH">
    <property role="EcuMT" value="534582551602380333" />
    <property role="TrG5h" value="AccionNotificar" />
    <property role="34LRSv" value="notificar" />
    <property role="R4oN_" value="Emite un mensaje" />
    <property role="3GE5qa" value="acciones" />
    <ref role="1TJDcQ" node="tFdZYjorSF" resolve="Accion" />
    <node concept="1TJgyi" id="tFdZYjorTk" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380372" />
      <property role="TrG5h" value="mensaje" />
      <ref role="AX2Wp" to="tpck:fKAOsGN" resolve="string" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSI">
    <property role="EcuMT" value="534582551602380334" />
    <property role="TrG5h" value="Cantidad" />
    <property role="34LRSv" value="cantidad" />
    <property role="R4oN_" value="Valor entero con unidad" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="tFdZYjorTl" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380373" />
      <property role="TrG5h" value="valor" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyi" id="tFdZYjorTm" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380374" />
      <property role="TrG5h" value="unidad" />
      <ref role="AX2Wp" node="tFdZYjorS7" resolve="Unidad" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSJ">
    <property role="EcuMT" value="534582551602380335" />
    <property role="TrG5h" value="TipoUnidad" />
    <property role="34LRSv" value="tipo unidad" />
    <property role="R4oN_" value="Tipo de una magnitud física (dimensión)" />
    <property role="3GE5qa" value="tipos" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="tFdZYjorTn" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380375" />
      <property role="TrG5h" value="unidad" />
      <ref role="AX2Wp" node="tFdZYjorS7" resolve="Unidad" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSK">
    <property role="EcuMT" value="534582551602380336" />
    <property role="TrG5h" value="Escenario" />
    <property role="34LRSv" value="escenario" />
    <property role="R4oN_" value="Secuencia de eventos para simular un hogar" />
    <property role="19KtqR" value="true" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="tFdZYjorTo" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380376" />
      <property role="20kJfa" value="eventos" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="tFdZYjorSL" resolve="Evento" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorTp" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380377" />
      <property role="20kJfa" value="hogar" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSq" resolve="Hogar" />
    </node>
    <node concept="PrWs8" id="tFdZYjorTq" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSL">
    <property role="EcuMT" value="534582551602380337" />
    <property role="TrG5h" value="Evento" />
    <property role="R4oN_" value="Cambio observado en un sensor" />
    <property role="R5$K7" value="true" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="tFdZYjJpfz" role="1TKVEi">
      <property role="IQ2ns" value="534582551608398819" />
      <property role="20kJfa" value="esperados" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="tFdZYjJpfu" resolve="EstadoEsperado" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSM">
    <property role="EcuMT" value="534582551602380338" />
    <property role="TrG5h" value="EventoNumerico" />
    <property role="34LRSv" value="medir" />
    <property role="R4oN_" value="El sensor numérico pasa a un valor" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1TJDcQ" node="tFdZYjorSL" resolve="Evento" />
    <node concept="1TJgyj" id="tFdZYjorTr" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380379" />
      <property role="20kJfa" value="valor" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSI" resolve="Cantidad" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorTs" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380380" />
      <property role="20kJfa" value="sensor" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSu" resolve="SensorNumerico" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjorSN">
    <property role="EcuMT" value="534582551602380339" />
    <property role="TrG5h" value="EventoBinario" />
    <property role="34LRSv" value="senal" />
    <property role="R4oN_" value="El sensor binario cambia de valor" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1TJDcQ" node="tFdZYjorSL" resolve="Evento" />
    <node concept="1TJgyi" id="tFdZYjorTt" role="1TKVEl">
      <property role="IQ2nx" value="534582551602380381" />
      <property role="TrG5h" value="activo" />
      <ref role="AX2Wp" to="tpck:fKAQMTB" resolve="boolean" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorTu" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380382" />
      <property role="20kJfa" value="sensor" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSv" resolve="SensorBinario" />
    </node>
  </node>
  <node concept="PlHQZ" id="tFdZYjorSO">
    <property role="EcuMT" value="534582551602380340" />
    <property role="TrG5h" value="IElementoHogar" />
    <property role="R4oN_" value="Elemento con nombre declarado dentro de un hogar" />
    <node concept="PrWs8" id="tFdZYjorTv" role="PrDN$">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="PlHQZ" id="tFdZYjorSP">
    <property role="EcuMT" value="534582551602380341" />
    <property role="TrG5h" value="ICondicionAtomica" />
    <property role="R4oN_" value="Condición elemental (literal) sin subcondiciones" />
  </node>
  <node concept="PlHQZ" id="tFdZYjorSQ">
    <property role="EcuMT" value="534582551602380342" />
    <property role="TrG5h" value="IEstadoDeActuador" />
    <property role="R4oN_" value="Par (actuador, estado) con el estado restringido a los estados del actuador" />
    <node concept="1TJgyj" id="tFdZYjorTw" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380384" />
      <property role="20kJfa" value="actuador" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSw" resolve="Actuador" />
    </node>
    <node concept="1TJgyj" id="tFdZYjorTx" role="1TKVEi">
      <property role="IQ2ns" value="534582551602380385" />
      <property role="20kJfa" value="estado" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="tFdZYjorSx" resolve="Estado" />
    </node>
  </node>
  <node concept="1TIwiD" id="tFdZYjJpfu">
    <property role="EcuMT" value="534582551608398814" />
    <property role="TrG5h" value="EstadoEsperado" />
    <property role="34LRSv" value="espera" />
    <property role="R4oN_" value="Oráculo: estado que el actuador debe tener tras el evento" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="tFdZYjJpfv" role="PzmwI">
      <ref role="PrY4T" node="tFdZYjorSQ" resolve="IEstadoDeActuador" />
    </node>
  </node>
</model>

