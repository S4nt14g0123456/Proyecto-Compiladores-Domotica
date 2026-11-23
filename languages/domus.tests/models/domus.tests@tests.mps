<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:b7dedea8-80bf-497f-af48-57e58caa1759(domus.tests@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="94593ef9-b81a-4940-8270-b0216daf6969" name="domus" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
    <use id="83888646-71ce-4f1c-9c53-c54016f6ad4f" name="jetbrains.mps.baseLanguage.collections" version="2" />
  </languages>
  <imports>
    <import index="ds4e" ref="r:aedb19e1-75cc-4260-9d8f-4b6d1e4eb672(domus.runtime)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
  </imports>
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1215507671101" name="jetbrains.mps.lang.test.structure.NodeErrorCheckOperation" flags="ng" index="1TM$A" />
      <concept id="1215511704609" name="jetbrains.mps.lang.test.structure.NodeWarningCheckOperation" flags="ng" index="29bkU" />
      <concept id="1215526290564" name="jetbrains.mps.lang.test.structure.NodeTypeCheckOperation" flags="ng" index="30Omv">
        <child id="1215526393912" name="type" index="31d$z" />
      </concept>
      <concept id="1215603922101" name="jetbrains.mps.lang.test.structure.NodeOperationsContainer" flags="ng" index="7CXmI">
        <child id="1215604436604" name="nodeOperations" index="7EUXB" />
      </concept>
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
        <child id="1217501895093" name="testMethods" index="1SL9yI" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
      <concept id="1210673684636" name="jetbrains.mps.lang.test.structure.TestNodeAnnotation" flags="ng" index="3xLA65" />
      <concept id="1210674524691" name="jetbrains.mps.lang.test.structure.TestNodeReference" flags="nn" index="3xONca">
        <reference id="1210674534086" name="declaration" index="3xOPvv" />
      </concept>
      <concept id="1225978065297" name="jetbrains.mps.lang.test.structure.SimpleNodeTest" flags="ng" index="1LZb2c" />
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1239714755177" name="jetbrains.mps.baseLanguage.structure.AbstractUnaryNumberOperation" flags="nn" index="2$Kvd9">
        <child id="1239714902950" name="expression" index="2$L3a6" />
      </concept>
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1197029447546" name="jetbrains.mps.baseLanguage.structure.FieldReferenceOperation" flags="nn" index="2OwXpG">
        <reference id="1197029500499" name="fieldDeclaration" index="2Oxat5" />
      </concept>
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1164991038168" name="jetbrains.mps.baseLanguage.structure.ThrowStatement" flags="nn" index="YS8fn">
        <child id="1164991057263" name="throwable" index="YScLw" />
      </concept>
      <concept id="1070534370425" name="jetbrains.mps.baseLanguage.structure.IntegerType" flags="in" index="10Oyi0" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1068581517677" name="jetbrains.mps.baseLanguage.structure.VoidType" flags="in" index="3cqZAl" />
      <concept id="1079359253375" name="jetbrains.mps.baseLanguage.structure.ParenthesizedExpression" flags="nn" index="1eOMI4">
        <child id="1079359253376" name="expression" index="1eOMHV" />
      </concept>
      <concept id="1081516740877" name="jetbrains.mps.baseLanguage.structure.NotExpression" flags="nn" index="3fqX7Q">
        <child id="1081516765348" name="expression" index="3fr31v" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk" />
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1214918800624" name="jetbrains.mps.baseLanguage.structure.PostfixIncrementExpression" flags="nn" index="3uNrnE" />
      <concept id="1144226303539" name="jetbrains.mps.baseLanguage.structure.ForeachStatement" flags="nn" index="1DcWWT">
        <child id="1144226360166" name="iterable" index="1DdaDG" />
      </concept>
      <concept id="1144230876926" name="jetbrains.mps.baseLanguage.structure.AbstractForStatement" flags="nn" index="1DupvO">
        <child id="1144230900587" name="variable" index="1Duv9x" />
      </concept>
    </language>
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
      <concept id="534582551602380335" name="domus.structure.TipoUnidad" flags="ng" index="2k2CBg" />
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
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1lH9Xt" id="tFdZYjK$ie">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="PruebasDomus" />
    <node concept="1qefOq" id="tFdZYjK$if" role="1SKRRt">
      <node concept="2k2CB_" id="tFdZYjK$ig" role="1qenE9">
        <property role="TrG5h" value="CasaPrueba" />
        <node concept="2k2CB$" id="tFdZYjK$ih" role="2k2CB8">
          <property role="TrG5h" value="Sala" />
          <node concept="2k2CBx" id="tFdZYjK$ii" role="2k2CB5">
            <property role="TrG5h" value="temperatura" />
            <property role="2k2CB1" value="0" />
            <property role="2k2CB0" value="50" />
          </node>
          <node concept="2k2CBw" id="tFdZYjK$ij" role="2k2CB5">
            <property role="TrG5h" value="movimiento" />
          </node>
          <node concept="2k2CBv" id="tFdZYjK$ik" role="2k2CB5">
            <property role="TrG5h" value="luz" />
            <ref role="2k2CAY" node="tFdZYjK$il" resolve="apagada" />
            <node concept="2k2CBu" id="tFdZYjK$il" role="2k2CAZ">
              <property role="TrG5h" value="apagada" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$im" role="2k2CAZ">
              <property role="TrG5h" value="encendida" />
            </node>
          </node>
          <node concept="2k2CBv" id="tFdZYjK$in" role="2k2CB5">
            <property role="TrG5h" value="aire" />
            <ref role="2k2CAY" node="tFdZYjK$io" resolve="apagado" />
            <node concept="2k2CBu" id="tFdZYjK$io" role="2k2CAZ">
              <property role="TrG5h" value="apagado" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$ip" role="2k2CAZ">
              <property role="TrG5h" value="enfriando" />
            </node>
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$iq" role="2k2CB7">
          <property role="TrG5h" value="encender" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBq" id="tFdZYjK$ir" role="2k2CAV">
            <property role="2k2CAO" value="true" />
            <ref role="2k2CAN" node="tFdZYjK$ij" resolve="movimiento" />
          </node>
          <node concept="2k2CBj" id="tFdZYjK$is" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$ik" resolve="luz" />
            <ref role="2k2CAu" node="tFdZYjK$im" resolve="encendida" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$it" role="2k2CB7">
          <property role="TrG5h" value="apagar" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBq" id="tFdZYjK$iu" role="2k2CAV">
            <property role="2k2CAO" value="false" />
            <ref role="2k2CAN" node="tFdZYjK$ij" resolve="movimiento" />
          </node>
          <node concept="2k2CBj" id="tFdZYjK$iv" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$ik" resolve="luz" />
            <ref role="2k2CAu" node="tFdZYjK$il" resolve="apagada" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$iw" role="2k2CB7">
          <property role="TrG5h" value="enfriar" />
          <property role="2k2CAW" value="2" />
          <node concept="2k2CBr" id="tFdZYjK$ix" role="2k2CAV">
            <ref role="2k2CAQ" node="tFdZYjK$ii" resolve="temperatura" />
            <node concept="2k2CBh" id="tFdZYjK$iy" role="2k2CAR">
              <property role="2k2CAE" value="28" />
              <node concept="7CXmI" id="tFdZYjK$iz" role="lGtFl">
                <node concept="30Omv" id="tFdZYjK$i$" role="7EUXB">
                  <node concept="2k2CBg" id="tFdZYjK$i_" role="31d$z" />
                </node>
              </node>
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$iA" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$in" resolve="aire" />
            <ref role="2k2CAu" node="tFdZYjK$ip" resolve="enfriando" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$iB" role="2k2CB7">
          <property role="TrG5h" value="parar" />
          <property role="2k2CAW" value="2" />
          <node concept="2k2CBr" id="tFdZYjK$iC" role="2k2CAV">
            <property role="2k2CAS" value="583_$U2dyTY/MENOR_IGUAL" />
            <ref role="2k2CAQ" node="tFdZYjK$ii" resolve="temperatura" />
            <node concept="2k2CBh" id="tFdZYjK$iD" role="2k2CAR">
              <property role="2k2CAE" value="24" />
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$iE" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$in" resolve="aire" />
            <ref role="2k2CAu" node="tFdZYjK$io" resolve="apagado" />
          </node>
        </node>
        <node concept="3xLA65" id="tFdZYjK$iF" role="lGtFl">
          <property role="TrG5h" value="casa" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="tFdZYjK$iG" role="1SKRRt">
      <node concept="2k2CB_" id="tFdZYjK$iH" role="1qenE9">
        <property role="TrG5h" value="CasaTiposPrueba" />
        <node concept="2k2CB$" id="tFdZYjK$iI" role="2k2CB8">
          <property role="TrG5h" value="Estudio" />
          <node concept="2k2CBx" id="tFdZYjK$iJ" role="2k2CB5">
            <property role="TrG5h" value="temperatura" />
            <property role="2k2CB1" value="0" />
            <property role="2k2CB0" value="50" />
          </node>
          <node concept="2k2CBx" id="tFdZYjK$iK" role="2k2CB5">
            <property role="TrG5h" value="co2" />
            <property role="2k2CB2" value="3XH7y1_zVJ$/PPM" />
            <property role="2k2CB1" value="300" />
            <property role="2k2CB0" value="5000" />
          </node>
          <node concept="2k2CBv" id="tFdZYjK$iL" role="2k2CB5">
            <property role="TrG5h" value="ventana" />
            <ref role="2k2CAY" node="tFdZYjK$iM" resolve="cerrada" />
            <node concept="2k2CBu" id="tFdZYjK$iM" role="2k2CAZ">
              <property role="TrG5h" value="cerrada" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$iN" role="2k2CAZ">
              <property role="TrG5h" value="abierta" />
            </node>
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$iO" role="2k2CB7">
          <property role="TrG5h" value="unidadIncorrecta" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBr" id="tFdZYjK$iP" role="2k2CAV">
            <ref role="2k2CAQ" node="tFdZYjK$iJ" resolve="temperatura" />
            <node concept="2k2CBh" id="tFdZYjK$iQ" role="2k2CAR">
              <property role="2k2CAE" value="30" />
              <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
              <node concept="7CXmI" id="tFdZYjK$iR" role="lGtFl">
                <node concept="1TM$A" id="tFdZYjK$iS" role="7EUXB" />
              </node>
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$iT" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$iL" resolve="ventana" />
            <ref role="2k2CAu" node="tFdZYjK$iN" resolve="abierta" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$iU" role="2k2CB7">
          <property role="TrG5h" value="fueraDeRango" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBr" id="tFdZYjK$iV" role="2k2CAV">
            <ref role="2k2CAQ" node="tFdZYjK$iK" resolve="co2" />
            <node concept="2k2CBh" id="tFdZYjK$iW" role="2k2CAR">
              <property role="2k2CAE" value="9000" />
              <property role="2k2CAD" value="3XH7y1_zVJ$/PPM" />
            </node>
            <node concept="7CXmI" id="tFdZYjK$iX" role="lGtFl">
              <node concept="1TM$A" id="tFdZYjK$iY" role="7EUXB" />
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$iZ" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$iL" resolve="ventana" />
            <ref role="2k2CAu" node="tFdZYjK$iM" resolve="cerrada" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$j0" role="lGtFl">
            <node concept="1TM$A" id="tFdZYjK$j1" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="tFdZYjK$j2" role="1SKRRt">
      <node concept="2k2CB_" id="tFdZYjK$j3" role="1qenE9">
        <property role="TrG5h" value="CasaConflictoPrueba" />
        <node concept="2k2CB$" id="tFdZYjK$j4" role="2k2CB8">
          <property role="TrG5h" value="Sala" />
          <node concept="2k2CBx" id="tFdZYjK$j5" role="2k2CB5">
            <property role="TrG5h" value="temperatura" />
            <property role="2k2CB1" value="0" />
            <property role="2k2CB0" value="50" />
          </node>
          <node concept="2k2CBw" id="tFdZYjK$j6" role="2k2CB5">
            <property role="TrG5h" value="movimiento" />
          </node>
          <node concept="2k2CBv" id="tFdZYjK$j7" role="2k2CB5">
            <property role="TrG5h" value="aire" />
            <ref role="2k2CAY" node="tFdZYjK$j8" resolve="apagado" />
            <node concept="2k2CBu" id="tFdZYjK$j8" role="2k2CAZ">
              <property role="TrG5h" value="apagado" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$j9" role="2k2CAZ">
              <property role="TrG5h" value="enfriando" />
            </node>
          </node>
          <node concept="2k2CBv" id="tFdZYjK$ja" role="2k2CB5">
            <property role="TrG5h" value="luz" />
            <ref role="2k2CAY" node="tFdZYjK$jb" resolve="apagada" />
            <node concept="2k2CBu" id="tFdZYjK$jb" role="2k2CAZ">
              <property role="TrG5h" value="apagada" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$jc" role="2k2CAZ">
              <property role="TrG5h" value="encendida" />
            </node>
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$jd" role="2k2CB7">
          <property role="TrG5h" value="calor" />
          <property role="2k2CAW" value="2" />
          <node concept="2k2CBr" id="tFdZYjK$je" role="2k2CAV">
            <ref role="2k2CAQ" node="tFdZYjK$j5" resolve="temperatura" />
            <node concept="2k2CBh" id="tFdZYjK$jf" role="2k2CAR">
              <property role="2k2CAE" value="28" />
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$jg" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$j7" resolve="aire" />
            <ref role="2k2CAu" node="tFdZYjK$j9" resolve="enfriando" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$jh" role="lGtFl">
            <node concept="1TM$A" id="tFdZYjK$ji" role="7EUXB" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$jj" role="2k2CB7">
          <property role="TrG5h" value="modoEco" />
          <property role="2k2CAW" value="2" />
          <node concept="2k2CBn" id="tFdZYjK$jk" role="2k2CAV">
            <node concept="2k2CBr" id="tFdZYjK$jl" role="2k2CAJ">
              <ref role="2k2CAQ" node="tFdZYjK$j5" resolve="temperatura" />
              <node concept="2k2CBh" id="tFdZYjK$jm" role="2k2CAR">
                <property role="2k2CAE" value="26" />
              </node>
            </node>
            <node concept="2k2CBl" id="tFdZYjK$jn" role="2k2CAI">
              <node concept="2k2CBq" id="tFdZYjK$jo" role="2k2CAH">
                <property role="2k2CAO" value="true" />
                <ref role="2k2CAN" node="tFdZYjK$j6" resolve="movimiento" />
              </node>
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$jp" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$j7" resolve="aire" />
            <ref role="2k2CAu" node="tFdZYjK$j8" resolve="apagado" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$jq" role="lGtFl">
            <node concept="1TM$A" id="tFdZYjK$jr" role="7EUXB" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$js" role="2k2CB7">
          <property role="TrG5h" value="imposible" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBn" id="tFdZYjK$jt" role="2k2CAV">
            <node concept="2k2CBr" id="tFdZYjK$ju" role="2k2CAJ">
              <ref role="2k2CAQ" node="tFdZYjK$j5" resolve="temperatura" />
              <node concept="2k2CBh" id="tFdZYjK$jv" role="2k2CAR">
                <property role="2k2CAE" value="30" />
              </node>
            </node>
            <node concept="2k2CBr" id="tFdZYjK$jw" role="2k2CAI">
              <property role="2k2CAS" value="3EeNW8IKXk$/MENOR" />
              <ref role="2k2CAQ" node="tFdZYjK$j5" resolve="temperatura" />
              <node concept="2k2CBh" id="tFdZYjK$jx" role="2k2CAR">
                <property role="2k2CAE" value="20" />
              </node>
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$jy" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$ja" resolve="luz" />
            <ref role="2k2CAu" node="tFdZYjK$jc" resolve="encendida" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$jz" role="lGtFl">
            <node concept="1TM$A" id="tFdZYjK$j$" role="7EUXB" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$j_" role="2k2CB7">
          <property role="TrG5h" value="siempre" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBr" id="tFdZYjK$jA" role="2k2CAV">
            <property role="2k2CAS" value="_lR1cNmG0_/MAYOR_IGUAL" />
            <ref role="2k2CAQ" node="tFdZYjK$j5" resolve="temperatura" />
            <node concept="2k2CBh" id="tFdZYjK$jB" role="2k2CAR">
              <property role="2k2CAE" value="0" />
            </node>
          </node>
          <node concept="2k2CBi" id="tFdZYjK$jC" role="2k2CAU">
            <property role="2k2CAF" value="trivial" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$jD" role="lGtFl">
            <node concept="29bkU" id="tFdZYjK$jE" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="tFdZYjK$jF" role="1SKRRt">
      <node concept="2k2CB_" id="tFdZYjK$jG" role="1qenE9">
        <property role="TrG5h" value="CasaOscilantePrueba" />
        <node concept="2k2CB$" id="tFdZYjK$jH" role="2k2CB8">
          <property role="TrG5h" value="Salon" />
          <node concept="2k2CBx" id="tFdZYjK$jI" role="2k2CB5">
            <property role="TrG5h" value="temperatura" />
            <property role="2k2CB1" value="0" />
            <property role="2k2CB0" value="50" />
          </node>
          <node concept="2k2CBw" id="tFdZYjK$jJ" role="2k2CB5">
            <property role="TrG5h" value="movimiento" />
          </node>
          <node concept="2k2CBv" id="tFdZYjK$jK" role="2k2CB5">
            <property role="TrG5h" value="aire" />
            <ref role="2k2CAY" node="tFdZYjK$jL" resolve="apagado" />
            <node concept="2k2CBu" id="tFdZYjK$jL" role="2k2CAZ">
              <property role="TrG5h" value="apagado" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$jM" role="2k2CAZ">
              <property role="TrG5h" value="enfriando" />
            </node>
          </node>
          <node concept="2k2CBv" id="tFdZYjK$jN" role="2k2CB5">
            <property role="TrG5h" value="luz" />
            <ref role="2k2CAY" node="tFdZYjK$jO" resolve="apagada" />
            <node concept="2k2CBu" id="tFdZYjK$jO" role="2k2CAZ">
              <property role="TrG5h" value="apagada" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$jP" role="2k2CAZ">
              <property role="TrG5h" value="encendida" />
            </node>
            <node concept="2k2CBu" id="tFdZYjK$jQ" role="2k2CAZ">
              <property role="TrG5h" value="intermitente" />
              <node concept="7CXmI" id="tFdZYjK$jR" role="lGtFl">
                <node concept="29bkU" id="tFdZYjK$jS" role="7EUXB" />
              </node>
            </node>
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$jT" role="2k2CB7">
          <property role="TrG5h" value="calor" />
          <property role="2k2CAW" value="2" />
          <node concept="2k2CBr" id="tFdZYjK$jU" role="2k2CAV">
            <ref role="2k2CAQ" node="tFdZYjK$jI" resolve="temperatura" />
            <node concept="2k2CBh" id="tFdZYjK$jV" role="2k2CAR">
              <property role="2k2CAE" value="28" />
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$jW" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$jK" resolve="aire" />
            <ref role="2k2CAu" node="tFdZYjK$jM" resolve="enfriando" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$jX" role="lGtFl">
            <node concept="1TM$A" id="tFdZYjK$jY" role="7EUXB" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$jZ" role="2k2CB7">
          <property role="TrG5h" value="ahorro" />
          <property role="2k2CAW" value="5" />
          <node concept="2k2CBn" id="tFdZYjK$k0" role="2k2CAV">
            <node concept="2k2CBl" id="tFdZYjK$k1" role="2k2CAJ">
              <node concept="2k2CBq" id="tFdZYjK$k2" role="2k2CAH">
                <property role="2k2CAO" value="true" />
                <ref role="2k2CAN" node="tFdZYjK$jJ" resolve="movimiento" />
              </node>
            </node>
            <node concept="2k2CBp" id="tFdZYjK$k3" role="2k2CAI">
              <ref role="2k2CAv" node="tFdZYjK$jK" resolve="aire" />
              <ref role="2k2CAu" node="tFdZYjK$jM" resolve="enfriando" />
            </node>
          </node>
          <node concept="2k2CBj" id="tFdZYjK$k4" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$jK" resolve="aire" />
            <ref role="2k2CAu" node="tFdZYjK$jL" resolve="apagado" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$k5" role="lGtFl">
            <node concept="1TM$A" id="tFdZYjK$k6" role="7EUXB" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$k7" role="2k2CB7">
          <property role="TrG5h" value="encender" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBq" id="tFdZYjK$k8" role="2k2CAV">
            <property role="2k2CAO" value="true" />
            <ref role="2k2CAN" node="tFdZYjK$jJ" resolve="movimiento" />
          </node>
          <node concept="2k2CBj" id="tFdZYjK$k9" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$jN" resolve="luz" />
            <ref role="2k2CAu" node="tFdZYjK$jP" resolve="encendida" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$ka" role="2k2CB7">
          <property role="TrG5h" value="apagar" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBq" id="tFdZYjK$kb" role="2k2CAV">
            <property role="2k2CAO" value="false" />
            <ref role="2k2CAN" node="tFdZYjK$jJ" resolve="movimiento" />
          </node>
          <node concept="2k2CBj" id="tFdZYjK$kc" role="2k2CAU">
            <ref role="2k2CAv" node="tFdZYjK$jN" resolve="luz" />
            <ref role="2k2CAu" node="tFdZYjK$jO" resolve="apagada" />
          </node>
        </node>
        <node concept="2k2CBt" id="tFdZYjK$kd" role="2k2CB7">
          <property role="TrG5h" value="fiesta" />
          <property role="2k2CAW" value="1" />
          <node concept="2k2CBp" id="tFdZYjK$ke" role="2k2CAV">
            <ref role="2k2CAv" node="tFdZYjK$jN" resolve="luz" />
            <ref role="2k2CAu" node="tFdZYjK$jQ" resolve="intermitente" />
          </node>
          <node concept="2k2CBi" id="tFdZYjK$kf" role="2k2CAU">
            <property role="2k2CAF" value="modo fiesta" />
          </node>
          <node concept="7CXmI" id="tFdZYjK$kg" role="lGtFl">
            <node concept="29bkU" id="tFdZYjK$kh" role="7EUXB" />
          </node>
        </node>
        <node concept="3xLA65" id="tFdZYjK$ki" role="lGtFl">
          <property role="TrG5h" value="casaOscilante" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="tFdZYjK$kj" role="1SKRRt">
      <node concept="2k2CBf" id="tFdZYjK$kk" role="1qenE9">
        <property role="TrG5h" value="EscenarioPrueba" />
        <ref role="2k2CAA" node="tFdZYjK$ig" resolve="CasaPrueba" />
        <node concept="2k2CBd" id="tFdZYjK$kl" role="2k2CAB">
          <ref role="2k2CAz" node="tFdZYjK$ii" resolve="temperatura" />
          <node concept="2k2CBh" id="tFdZYjK$km" role="2k2CA$">
            <property role="2k2CAE" value="31" />
          </node>
          <node concept="2kPEgx" id="tFdZYjK$kn" role="2kPEgs">
            <ref role="2k2CAv" node="tFdZYjK$in" resolve="aire" />
            <ref role="2k2CAu" node="tFdZYjK$ip" resolve="enfriando" />
          </node>
        </node>
        <node concept="2k2CBc" id="tFdZYjK$ko" role="2k2CAB">
          <property role="2k2CAy" value="true" />
          <ref role="2k2CAx" node="tFdZYjK$ij" resolve="movimiento" />
          <node concept="2kPEgx" id="tFdZYjK$kp" role="2kPEgs">
            <ref role="2k2CAv" node="tFdZYjK$ik" resolve="luz" />
            <ref role="2k2CAu" node="tFdZYjK$il" resolve="apagada" />
            <node concept="7CXmI" id="tFdZYjK$kq" role="lGtFl">
              <node concept="1TM$A" id="tFdZYjK$kr" role="7EUXB" />
            </node>
          </node>
        </node>
        <node concept="3xLA65" id="tFdZYjK$ks" role="lGtFl">
          <property role="TrG5h" value="escenario" />
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="tFdZYjK$kt" role="1SL9yI">
      <property role="TrG5h" value="test_controlador_python_generado" />
      <node concept="3cqZAl" id="tFdZYjK$kv" role="3clF45" />
      <node concept="3clFbS" id="tFdZYjK$l5" role="3clF47">
        <node concept="3cpWs8" id="tFdZYjK$kz" role="3cqZAp">
          <node concept="3cpWsn" id="tFdZYjK$ky" role="3cpWs9">
            <property role="TrG5h" value="py" />
            <node concept="3uibUv" id="tFdZYjK$k$" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2YIFZM" id="tFdZYjK$l7" role="33vP2m">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwf2" resolve="python" />
              <node concept="3xONca" id="tFdZYjK$O9" role="37wK5m">
                <ref role="3xOPvv" node="tFdZYjK$iF" resolve="casa" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjK$kB" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjK$kC" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjK$kF" role="3fr31v">
              <node concept="2OqwBi" id="tFdZYjK$og" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjK$l9" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYjK$ky" resolve="py" />
                </node>
                <node concept="liA8E" id="tFdZYjK$oh" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                  <node concept="Xl_RD" id="tFdZYjK$oi" role="37wK5m">
                    <property role="Xl_RC" value="def estabilizar" />
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK$kH" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjK$kK" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjK$lc" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjK$ne" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjK$nf" role="37wK5m">
                    <property role="Xl_RC" value="falta el motor de estabilización" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjK$kL" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjK$kM" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjK$kP" role="3fr31v">
              <node concept="2OqwBi" id="tFdZYjK$ox" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjK$ng" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYjK$ky" resolve="py" />
                </node>
                <node concept="liA8E" id="tFdZYjK$oy" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                  <node concept="Xl_RD" id="tFdZYjK$oz" role="37wK5m">
                    <property role="Xl_RC" value="s[\&quot;temperatura\&quot;] &gt; 28" />
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK$kR" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjK$kU" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjK$nj" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjK$nB" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjK$nC" role="37wK5m">
                    <property role="Xl_RC" value="la condición no se compiló a Python" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjK$kV" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjK$kW" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjK$kZ" role="3fr31v">
              <node concept="2OqwBi" id="tFdZYjK$oM" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjK$nD" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYjK$ky" resolve="py" />
                </node>
                <node concept="liA8E" id="tFdZYjK$oN" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                  <node concept="Xl_RD" id="tFdZYjK$oO" role="37wK5m">
                    <property role="Xl_RC" value="(\&quot;poner\&quot;, \&quot;aire\&quot;, \&quot;enfriando\&quot;)" />
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK$l1" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjK$l4" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjK$nG" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjK$o0" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjK$o1" role="37wK5m">
                    <property role="Xl_RC" value="falta la acción compilada" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="tFdZYjK$Oa" role="1SL9yI">
      <property role="TrG5h" value="test_informe_con_oraculo" />
      <node concept="3cqZAl" id="tFdZYjK$Oc" role="3clF45" />
      <node concept="3clFbS" id="tFdZYjK$OM" role="3clF47">
        <node concept="3cpWs8" id="tFdZYjK$Og" role="3cqZAp">
          <node concept="3cpWsn" id="tFdZYjK$Of" role="3cpWs9">
            <property role="TrG5h" value="md" />
            <node concept="3uibUv" id="tFdZYjK$Oh" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2YIFZM" id="tFdZYjK$OO" role="33vP2m">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwet" resolve="informe" />
              <node concept="3xONca" id="tFdZYjK_rU" role="37wK5m">
                <ref role="3xOPvv" node="tFdZYjK$ks" resolve="escenario" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjK$Ok" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjK$Ol" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjK$Oo" role="3fr31v">
              <node concept="2OqwBi" id="tFdZYjK$RX" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjK$OQ" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYjK$Of" resolve="md" />
                </node>
                <node concept="liA8E" id="tFdZYjK$RY" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                  <node concept="Xl_RD" id="tFdZYjK$RZ" role="37wK5m">
                    <property role="Xl_RC" value="MODELO CONSISTENTE" />
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK$Oq" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjK$Ot" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjK$OT" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjK$QV" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjK$QW" role="37wK5m">
                    <property role="Xl_RC" value="el hogar de prueba debería ser consistente" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjK$Ou" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjK$Ov" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjK$Oy" role="3fr31v">
              <node concept="2OqwBi" id="tFdZYjK$Se" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjK$QX" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYjK$Of" resolve="md" />
                </node>
                <node concept="liA8E" id="tFdZYjK$Sf" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                  <node concept="Xl_RD" id="tFdZYjK$Sg" role="37wK5m">
                    <property role="Xl_RC" value="✔ aire = enfriando" />
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK$O$" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjK$OB" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjK$R0" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjK$Rk" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjK$Rl" role="37wK5m">
                    <property role="Xl_RC" value="la expectativa cumplida no aparece" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjK$OC" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjK$OD" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjK$OG" role="3fr31v">
              <node concept="2OqwBi" id="tFdZYjK$Sv" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjK$Rm" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYjK$Of" resolve="md" />
                </node>
                <node concept="liA8E" id="tFdZYjK$Sw" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                  <node concept="Xl_RD" id="tFdZYjK$Sx" role="37wK5m">
                    <property role="Xl_RC" value="✘ luz = apagada" />
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK$OI" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjK$OL" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjK$Rp" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjK$RH" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjK$RI" role="37wK5m">
                    <property role="Xl_RC" value="la expectativa incumplida no aparece" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="tFdZYjK_rV" role="1SL9yI">
      <property role="TrG5h" value="test_razonador_sin_errores_en_hogar_valido" />
      <node concept="3cqZAl" id="tFdZYjK_rX" role="3clF45" />
      <node concept="3clFbS" id="tFdZYjK_su" role="3clF47">
        <node concept="3cpWs8" id="tFdZYjK_s1" role="3cqZAp">
          <node concept="3cpWsn" id="tFdZYjK_s0" role="3cpWs9">
            <property role="TrG5h" value="errores" />
            <node concept="10Oyi0" id="tFdZYjK_s2" role="1tU5fm" />
            <node concept="3cmrfG" id="tFdZYjK_s3" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="tFdZYjK_s4" role="3cqZAp">
          <node concept="2YIFZM" id="tFdZYjK_sw" role="1DdaDG">
            <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
            <ref role="37wK5l" to="ds4e:tFdZYjww9R" resolve="hallazgos" />
            <node concept="3xONca" id="tFdZYjKBUi" role="37wK5m">
              <ref role="3xOPvv" node="tFdZYjK$iF" resolve="casa" />
            </node>
          </node>
          <node concept="3cpWsn" id="tFdZYjK_se" role="1Duv9x">
            <property role="TrG5h" value="h" />
            <node concept="3uibUv" id="tFdZYjK_sg" role="1tU5fm">
              <ref role="3uigEE" to="ds4e:tFdZYjpXwB" resolve="Hallazgo" />
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK_s6" role="2LFqv$">
            <node concept="3clFbJ" id="tFdZYjK_s7" role="3cqZAp">
              <node concept="2OqwBi" id="tFdZYjK_uL" role="3clFbw">
                <node concept="37vLTw" id="tFdZYjK_sy" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYjK_se" resolve="h" />
                </node>
                <node concept="liA8E" id="tFdZYjK_uM" role="2OqNvi">
                  <ref role="37wK5l" to="ds4e:tFdZYjpXxD" resolve="esError" />
                </node>
              </node>
              <node concept="3clFbS" id="tFdZYjK_sa" role="3clFbx">
                <node concept="3clFbF" id="tFdZYjK_sb" role="3cqZAp">
                  <node concept="3uNrnE" id="tFdZYjK_sc" role="3clFbG">
                    <node concept="37vLTw" id="tFdZYjK_sd" role="2$L3a6">
                      <ref role="3cqZAo" node="tFdZYjK_s0" resolve="errores" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjK_sj" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjK_sk" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjK_so" role="3fr31v">
              <node concept="3clFbC" id="tFdZYjK_sl" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjK_sm" role="3uHU7B">
                  <ref role="3cqZAo" node="tFdZYjK_s0" resolve="errores" />
                </node>
                <node concept="3cmrfG" id="tFdZYjK_sn" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjK_sq" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjK_st" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjK_s$" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjK_uA" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjK_uB" role="37wK5m">
                    <property role="Xl_RC" value="un hogar válido no debe tener errores" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="tFdZYjKBUj" role="1SL9yI">
      <property role="TrG5h" value="test_oscilacion_detectada" />
      <node concept="3cqZAl" id="tFdZYjKBUl" role="3clF45" />
      <node concept="3clFbS" id="tFdZYjKBUR" role="3clF47">
        <node concept="3cpWs8" id="tFdZYjKBUp" role="3cqZAp">
          <node concept="3cpWsn" id="tFdZYjKBUo" role="3cpWs9">
            <property role="TrG5h" value="oscilaciones" />
            <node concept="10Oyi0" id="tFdZYjKBUq" role="1tU5fm" />
            <node concept="3cmrfG" id="tFdZYjKBUr" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="tFdZYjKBUs" role="3cqZAp">
          <node concept="2YIFZM" id="tFdZYjKBUT" role="1DdaDG">
            <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
            <ref role="37wK5l" to="ds4e:tFdZYjww9R" resolve="hallazgos" />
            <node concept="3xONca" id="tFdZYjKFFd" role="37wK5m">
              <ref role="3xOPvv" node="tFdZYjK$ki" resolve="casaOscilante" />
            </node>
          </node>
          <node concept="3cpWsn" id="tFdZYjKBUB" role="1Duv9x">
            <property role="TrG5h" value="h" />
            <node concept="3uibUv" id="tFdZYjKBUD" role="1tU5fm">
              <ref role="3uigEE" to="ds4e:tFdZYjpXwB" resolve="Hallazgo" />
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjKBUu" role="2LFqv$">
            <node concept="3clFbJ" id="tFdZYjKBUv" role="3cqZAp">
              <node concept="2OqwBi" id="tFdZYjKBXu" role="3clFbw">
                <node concept="2OqwBi" id="tFdZYjKBUW" role="2Oq$k0">
                  <node concept="37vLTw" id="tFdZYjKBUV" role="2Oq$k0">
                    <ref role="3cqZAo" node="tFdZYjKBUB" resolve="h" />
                  </node>
                  <node concept="2OwXpG" id="tFdZYjKBUX" role="2OqNvi">
                    <ref role="2Oxat5" to="ds4e:tFdZYjpXwT" resolve="codigo" />
                  </node>
                </node>
                <node concept="liA8E" id="tFdZYjKBXv" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="Xl_RD" id="tFdZYjKBXw" role="37wK5m">
                    <property role="Xl_RC" value="DOM-06" />
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="tFdZYjKBUz" role="3clFbx">
                <node concept="3clFbF" id="tFdZYjKBU$" role="3cqZAp">
                  <node concept="3uNrnE" id="tFdZYjKBU_" role="3clFbG">
                    <node concept="37vLTw" id="tFdZYjKBUA" role="2$L3a6">
                      <ref role="3cqZAo" node="tFdZYjKBUo" resolve="oscilaciones" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="tFdZYjKBUG" role="3cqZAp">
          <node concept="3fqX7Q" id="tFdZYjKBUH" role="3clFbw">
            <node concept="1eOMI4" id="tFdZYjKBUL" role="3fr31v">
              <node concept="3clFbC" id="tFdZYjKBUI" role="1eOMHV">
                <node concept="37vLTw" id="tFdZYjKBUJ" role="3uHU7B">
                  <ref role="3cqZAo" node="tFdZYjKBUo" resolve="oscilaciones" />
                </node>
                <node concept="3cmrfG" id="tFdZYjKBUK" role="3uHU7w">
                  <property role="3cmrfH" value="2" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="tFdZYjKBUN" role="3clFbx">
            <node concept="YS8fn" id="tFdZYjKBUQ" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjKBV0" role="YScLw">
                <node concept="1pGfFk" id="tFdZYjKBX2" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="Xl_RD" id="tFdZYjKBX3" role="37wK5m">
                    <property role="Xl_RC" value="se esperaban las dos reglas del ciclo calor/ahorro" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

