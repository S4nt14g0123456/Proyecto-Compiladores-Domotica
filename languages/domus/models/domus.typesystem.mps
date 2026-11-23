<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:0036df12-7644-40f3-8ea8-49b6281ec399(domus.typesystem)">
  <persistence version="9" />
  <languages>
    <use id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem" version="5" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="3a13115c-633c-4c5c-bbcc-75c4219e9555" name="jetbrains.mps.lang.quotation" version="5" />
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
    <devkit ref="00000000-0000-4000-0000-1de82b3a4936(jetbrains.mps.devkit.aspect.typesystem)" />
  </languages>
  <imports>
    <import index="ds4e" ref="r:aedb19e1-75cc-4260-9d8f-4b6d1e4eb672(domus.runtime)" />
    <import index="jqai" ref="r:f4b58eb7-879c-4d6a-a0ec-881f75e20218(domus.structure)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="guwi" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.io(JDK/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1082485599095" name="jetbrains.mps.baseLanguage.structure.BlockStatement" flags="nn" index="9aQIb">
        <child id="1082485599096" name="statements" index="9aQI4" />
      </concept>
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1082485599094" name="ifFalseStatement" index="9aQIa" />
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
      <concept id="1144226303539" name="jetbrains.mps.baseLanguage.structure.ForeachStatement" flags="nn" index="1DcWWT">
        <child id="1144226360166" name="iterable" index="1DdaDG" />
      </concept>
      <concept id="1144230876926" name="jetbrains.mps.baseLanguage.structure.AbstractForStatement" flags="nn" index="1DupvO">
        <child id="1144230900587" name="variable" index="1Duv9x" />
      </concept>
    </language>
    <language id="3a13115c-633c-4c5c-bbcc-75c4219e9555" name="jetbrains.mps.lang.quotation">
      <concept id="5455284157993911077" name="jetbrains.mps.lang.quotation.structure.NodeBuilderInitProperty" flags="ng" index="2pJxcG">
        <reference id="5455284157993911078" name="property" index="2pJxcJ" />
        <child id="1595412875168045201" name="initValue" index="28ntcv" />
      </concept>
      <concept id="5455284157993863837" name="jetbrains.mps.lang.quotation.structure.NodeBuilder" flags="nn" index="2pJPEk">
        <child id="5455284157993863838" name="quotedNode" index="2pJPEn" />
      </concept>
      <concept id="5455284157993863840" name="jetbrains.mps.lang.quotation.structure.NodeBuilderNode" flags="nn" index="2pJPED">
        <reference id="5455284157993910961" name="concept" index="2pJxaS" />
        <child id="5455284157993911099" name="values" index="2pJxcM" />
      </concept>
    </language>
    <language id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem">
      <concept id="1207055528241" name="jetbrains.mps.lang.typesystem.structure.WarningStatement" flags="nn" index="a7r0C">
        <child id="1207055552304" name="warningText" index="a7wSD" />
      </concept>
      <concept id="1185788614172" name="jetbrains.mps.lang.typesystem.structure.NormalTypeClause" flags="ng" index="mw_s8">
        <child id="1185788644032" name="normalType" index="mwGJk" />
      </concept>
      <concept id="1224760201579" name="jetbrains.mps.lang.typesystem.structure.InfoStatement" flags="nn" index="Dpp1Q">
        <child id="1224760230762" name="infoText" index="Dpw9R" />
      </concept>
      <concept id="1175517767210" name="jetbrains.mps.lang.typesystem.structure.ReportErrorStatement" flags="nn" index="2MkqsV">
        <child id="1175517851849" name="errorString" index="2MkJ7o" />
      </concept>
      <concept id="1195213580585" name="jetbrains.mps.lang.typesystem.structure.AbstractCheckingRule" flags="ig" index="18hYwZ">
        <child id="1195213635060" name="body" index="18ibNy" />
      </concept>
      <concept id="1195214364922" name="jetbrains.mps.lang.typesystem.structure.NonTypesystemRule" flags="ig" index="18kY7G" />
      <concept id="3937244445246642777" name="jetbrains.mps.lang.typesystem.structure.AbstractReportStatement" flags="ng" index="1urrMJ">
        <child id="3937244445246642781" name="nodeToReport" index="1urrMF" />
      </concept>
      <concept id="1174642788531" name="jetbrains.mps.lang.typesystem.structure.ConceptReference" flags="ig" index="1YaCAy">
        <reference id="1174642800329" name="concept" index="1YaFvo" />
      </concept>
      <concept id="1174643105530" name="jetbrains.mps.lang.typesystem.structure.InferenceRule" flags="ig" index="1YbPZF" />
      <concept id="1174648085619" name="jetbrains.mps.lang.typesystem.structure.AbstractRule" flags="ng" index="1YuPPy">
        <child id="1174648101952" name="applicableNode" index="1YuTPh" />
      </concept>
      <concept id="1174650418652" name="jetbrains.mps.lang.typesystem.structure.ApplicableNodeReference" flags="nn" index="1YBJjd">
        <reference id="1174650432090" name="applicableNode" index="1YBMHb" />
      </concept>
      <concept id="1174657487114" name="jetbrains.mps.lang.typesystem.structure.TypeOfExpression" flags="nn" index="1Z2H0r">
        <child id="1174657509053" name="term" index="1Z2MuG" />
      </concept>
      <concept id="1174658326157" name="jetbrains.mps.lang.typesystem.structure.CreateEquationStatement" flags="nn" index="1Z5TYs" />
      <concept id="1174660718586" name="jetbrains.mps.lang.typesystem.structure.AbstractEquationStatement" flags="nn" index="1Zf1VF">
        <child id="1174660783413" name="leftExpression" index="1ZfhK$" />
        <child id="1174660783414" name="rightExpression" index="1ZfhKB" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1138056022639" name="jetbrains.mps.lang.smodel.structure.SPropertyAccess" flags="nn" index="3TrcHB">
        <reference id="1138056395725" name="property" index="3TsBF5" />
      </concept>
      <concept id="1138056143562" name="jetbrains.mps.lang.smodel.structure.SLinkAccess" flags="nn" index="3TrEf2">
        <reference id="1138056516764" name="link" index="3Tt5mk" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1YbPZF" id="tFdZYj$cN2">
    <property role="TrG5h" value="typeof_Cantidad" />
    <node concept="1YaCAy" id="tFdZYj$cN3" role="1YuTPh">
      <property role="TrG5h" value="cantidad" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSI" resolve="Cantidad" />
    </node>
    <node concept="3clFbS" id="tFdZYj$cN4" role="18ibNy">
      <node concept="1Z5TYs" id="tFdZYj$cN5" role="3cqZAp">
        <node concept="mw_s8" id="tFdZYj$cN6" role="1ZfhK$">
          <node concept="1Z2H0r" id="tFdZYj$cN7" role="mwGJk">
            <node concept="1YBJjd" id="tFdZYj$cN8" role="1Z2MuG">
              <ref role="1YBMHb" node="tFdZYj$cN3" resolve="cantidad" />
            </node>
          </node>
        </node>
        <node concept="mw_s8" id="tFdZYj$cN9" role="1ZfhKB">
          <node concept="2pJPEk" id="tFdZYj$cNa" role="mwGJk">
            <node concept="2pJPED" id="tFdZYj$cNb" role="2pJPEn">
              <ref role="2pJxaS" to="jqai:tFdZYjorSJ" resolve="TipoUnidad" />
              <node concept="2pJxcG" id="tFdZYj$cNc" role="2pJxcM">
                <ref role="2pJxcJ" to="jqai:tFdZYjorTn" resolve="unidad" />
                <node concept="2OqwBi" id="tFdZYj$cNd" role="28ntcv">
                  <node concept="1YBJjd" id="tFdZYj$cNe" role="2Oq$k0">
                    <ref role="1YBMHb" node="tFdZYj$cN3" resolve="cantidad" />
                  </node>
                  <node concept="3TrcHB" id="tFdZYj$cNf" role="2OqNvi">
                    <ref role="3TsBF5" to="jqai:tFdZYjorTm" resolve="unidad" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1YbPZF" id="tFdZYj$cNg">
    <property role="TrG5h" value="typeof_SensorNumerico" />
    <node concept="1YaCAy" id="tFdZYj$cNh" role="1YuTPh">
      <property role="TrG5h" value="sensor" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSu" resolve="SensorNumerico" />
    </node>
    <node concept="3clFbS" id="tFdZYj$cNi" role="18ibNy">
      <node concept="1Z5TYs" id="tFdZYj$cNj" role="3cqZAp">
        <node concept="mw_s8" id="tFdZYj$cNk" role="1ZfhK$">
          <node concept="1Z2H0r" id="tFdZYj$cNl" role="mwGJk">
            <node concept="1YBJjd" id="tFdZYj$cNm" role="1Z2MuG">
              <ref role="1YBMHb" node="tFdZYj$cNh" resolve="sensor" />
            </node>
          </node>
        </node>
        <node concept="mw_s8" id="tFdZYj$cNn" role="1ZfhKB">
          <node concept="2pJPEk" id="tFdZYj$cNo" role="mwGJk">
            <node concept="2pJPED" id="tFdZYj$cNp" role="2pJPEn">
              <ref role="2pJxaS" to="jqai:tFdZYjorSJ" resolve="TipoUnidad" />
              <node concept="2pJxcG" id="tFdZYj$cNq" role="2pJxcM">
                <ref role="2pJxcJ" to="jqai:tFdZYjorTn" resolve="unidad" />
                <node concept="2OqwBi" id="tFdZYj$cNr" role="28ntcv">
                  <node concept="1YBJjd" id="tFdZYj$cNs" role="2Oq$k0">
                    <ref role="1YBMHb" node="tFdZYj$cNh" resolve="sensor" />
                  </node>
                  <node concept="3TrcHB" id="tFdZYj$cNt" role="2OqNvi">
                    <ref role="3TsBF5" to="jqai:tFdZYjorSX" resolve="unidad" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1YbPZF" id="tFdZYj$cNu">
    <property role="TrG5h" value="typeof_CondicionNumerica" />
    <node concept="1YaCAy" id="tFdZYj$cNv" role="1YuTPh">
      <property role="TrG5h" value="comparacion" />
      <ref role="1YaFvo" to="jqai:tFdZYjorS$" resolve="CondicionNumerica" />
    </node>
    <node concept="3clFbS" id="tFdZYj$cNw" role="18ibNy">
      <node concept="1Z5TYs" id="tFdZYj$cNx" role="3cqZAp">
        <node concept="mw_s8" id="tFdZYj$cNy" role="1ZfhK$">
          <node concept="1Z2H0r" id="tFdZYj$cNz" role="mwGJk">
            <node concept="2OqwBi" id="tFdZYj$cN$" role="1Z2MuG">
              <node concept="1YBJjd" id="tFdZYj$cN_" role="2Oq$k0">
                <ref role="1YBMHb" node="tFdZYj$cNv" resolve="comparacion" />
              </node>
              <node concept="3TrEf2" id="tFdZYj$cNA" role="2OqNvi">
                <ref role="3Tt5mk" to="jqai:tFdZYjorT8" resolve="valor" />
              </node>
            </node>
          </node>
        </node>
        <node concept="mw_s8" id="tFdZYj$cNB" role="1ZfhKB">
          <node concept="2pJPEk" id="tFdZYj$cNC" role="mwGJk">
            <node concept="2pJPED" id="tFdZYj$cND" role="2pJPEn">
              <ref role="2pJxaS" to="jqai:tFdZYjorSJ" resolve="TipoUnidad" />
              <node concept="2pJxcG" id="tFdZYj$cNE" role="2pJxcM">
                <ref role="2pJxcJ" to="jqai:tFdZYjorTn" resolve="unidad" />
                <node concept="2OqwBi" id="tFdZYj$cNF" role="28ntcv">
                  <node concept="2OqwBi" id="tFdZYj$cNG" role="2Oq$k0">
                    <node concept="1YBJjd" id="tFdZYj$cNH" role="2Oq$k0">
                      <ref role="1YBMHb" node="tFdZYj$cNv" resolve="comparacion" />
                    </node>
                    <node concept="3TrEf2" id="tFdZYj$cNI" role="2OqNvi">
                      <ref role="3Tt5mk" to="jqai:tFdZYjorT9" resolve="sensor" />
                    </node>
                  </node>
                  <node concept="3TrcHB" id="tFdZYj$cNJ" role="2OqNvi">
                    <ref role="3TsBF5" to="jqai:tFdZYjorSX" resolve="unidad" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1YbPZF" id="tFdZYj$cNK">
    <property role="TrG5h" value="typeof_EventoNumerico" />
    <node concept="1YaCAy" id="tFdZYj$cNL" role="1YuTPh">
      <property role="TrG5h" value="medicion" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSM" resolve="EventoNumerico" />
    </node>
    <node concept="3clFbS" id="tFdZYj$cNM" role="18ibNy">
      <node concept="1Z5TYs" id="tFdZYj$cNN" role="3cqZAp">
        <node concept="mw_s8" id="tFdZYj$cNO" role="1ZfhK$">
          <node concept="1Z2H0r" id="tFdZYj$cNP" role="mwGJk">
            <node concept="2OqwBi" id="tFdZYj$cNQ" role="1Z2MuG">
              <node concept="1YBJjd" id="tFdZYj$cNR" role="2Oq$k0">
                <ref role="1YBMHb" node="tFdZYj$cNL" resolve="medicion" />
              </node>
              <node concept="3TrEf2" id="tFdZYj$cNS" role="2OqNvi">
                <ref role="3Tt5mk" to="jqai:tFdZYjorTr" resolve="valor" />
              </node>
            </node>
          </node>
        </node>
        <node concept="mw_s8" id="tFdZYj$cNT" role="1ZfhKB">
          <node concept="2pJPEk" id="tFdZYj$cNU" role="mwGJk">
            <node concept="2pJPED" id="tFdZYj$cNV" role="2pJPEn">
              <ref role="2pJxaS" to="jqai:tFdZYjorSJ" resolve="TipoUnidad" />
              <node concept="2pJxcG" id="tFdZYj$cNW" role="2pJxcM">
                <ref role="2pJxcJ" to="jqai:tFdZYjorTn" resolve="unidad" />
                <node concept="2OqwBi" id="tFdZYj$cNX" role="28ntcv">
                  <node concept="2OqwBi" id="tFdZYj$cNY" role="2Oq$k0">
                    <node concept="1YBJjd" id="tFdZYj$cNZ" role="2Oq$k0">
                      <ref role="1YBMHb" node="tFdZYj$cNL" resolve="medicion" />
                    </node>
                    <node concept="3TrEf2" id="tFdZYj$cO0" role="2OqNvi">
                      <ref role="3Tt5mk" to="jqai:tFdZYjorTs" resolve="sensor" />
                    </node>
                  </node>
                  <node concept="3TrcHB" id="tFdZYj$cO1" role="2OqNvi">
                    <ref role="3TsBF5" to="jqai:tFdZYjorSX" resolve="unidad" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="tFdZYj$eZD">
    <property role="TrG5h" value="check_Hogar_razonador" />
    <node concept="1YaCAy" id="tFdZYj$eZE" role="1YuTPh">
      <property role="TrG5h" value="hogar" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSq" resolve="Hogar" />
    </node>
    <node concept="3clFbS" id="tFdZYj$f0a" role="18ibNy">
      <node concept="1DcWWT" id="tFdZYj$eZJ" role="3cqZAp">
        <node concept="2YIFZM" id="tFdZYj$f0c" role="1DdaDG">
          <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
          <ref role="37wK5l" to="ds4e:tFdZYjww9R" resolve="hallazgos" />
          <node concept="1YBJjd" id="tFdZYj$FE2" role="37wK5m">
            <ref role="1YBMHb" node="tFdZYj$eZE" resolve="hogar" />
          </node>
        </node>
        <node concept="3cpWsn" id="tFdZYj$f05" role="1Duv9x">
          <property role="TrG5h" value="h" />
          <node concept="3uibUv" id="tFdZYj$f07" role="1tU5fm">
            <ref role="3uigEE" to="ds4e:tFdZYjpXwB" resolve="Hallazgo" />
          </node>
        </node>
        <node concept="3clFbS" id="tFdZYj$eZL" role="2LFqv$">
          <node concept="3clFbJ" id="tFdZYj$eZM" role="3cqZAp">
            <node concept="2OqwBi" id="tFdZYj$f0$" role="3clFbw">
              <node concept="37vLTw" id="tFdZYj$f0e" role="2Oq$k0">
                <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
              </node>
              <node concept="liA8E" id="tFdZYj$f0_" role="2OqNvi">
                <ref role="37wK5l" to="ds4e:tFdZYjpXxD" resolve="esError" />
              </node>
            </node>
            <node concept="3clFbJ" id="tFdZYj$eZT" role="9aQIa">
              <node concept="2OqwBi" id="tFdZYj$f0J" role="3clFbw">
                <node concept="37vLTw" id="tFdZYj$f0g" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
                </node>
                <node concept="liA8E" id="tFdZYj$f0K" role="2OqNvi">
                  <ref role="37wK5l" to="ds4e:tFdZYjpXxL" resolve="esAdvertencia" />
                </node>
              </node>
              <node concept="9aQIb" id="tFdZYj$f00" role="9aQIa">
                <node concept="3clFbS" id="tFdZYj$f01" role="9aQI4">
                  <node concept="Dpp1Q" id="tFdZYj$gzu" role="3cqZAp">
                    <node concept="2OqwBi" id="tFdZYj$gzN" role="Dpw9R">
                      <node concept="37vLTw" id="tFdZYj$gzC" role="2Oq$k0">
                        <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
                      </node>
                      <node concept="liA8E" id="tFdZYj$gzO" role="2OqNvi">
                        <ref role="37wK5l" to="ds4e:tFdZYjpXy1" resolve="texto" />
                      </node>
                    </node>
                    <node concept="2YIFZM" id="tFdZYj$i5x" role="1urrMF">
                      <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
                      <ref role="37wK5l" to="ds4e:tFdZYjwwcn" resolve="nodo" />
                      <node concept="37vLTw" id="tFdZYj$i5y" role="37wK5m">
                        <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="tFdZYj$eZW" role="3clFbx">
                <node concept="a7r0C" id="tFdZYj$jCS" role="3cqZAp">
                  <node concept="2OqwBi" id="tFdZYj$jDd" role="a7wSD">
                    <node concept="37vLTw" id="tFdZYj$jD2" role="2Oq$k0">
                      <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
                    </node>
                    <node concept="liA8E" id="tFdZYj$jDe" role="2OqNvi">
                      <ref role="37wK5l" to="ds4e:tFdZYjpXy1" resolve="texto" />
                    </node>
                  </node>
                  <node concept="2YIFZM" id="tFdZYj$lco" role="1urrMF">
                    <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
                    <ref role="37wK5l" to="ds4e:tFdZYjwwcn" resolve="nodo" />
                    <node concept="37vLTw" id="tFdZYj$lcp" role="37wK5m">
                      <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbS" id="tFdZYj$eZP" role="3clFbx">
              <node concept="2MkqsV" id="tFdZYj$mJI" role="3cqZAp">
                <node concept="2OqwBi" id="tFdZYj$mK3" role="2MkJ7o">
                  <node concept="37vLTw" id="tFdZYj$mJS" role="2Oq$k0">
                    <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
                  </node>
                  <node concept="liA8E" id="tFdZYj$mK4" role="2OqNvi">
                    <ref role="37wK5l" to="ds4e:tFdZYjpXy1" resolve="texto" />
                  </node>
                </node>
                <node concept="2YIFZM" id="tFdZYj$ob_" role="1urrMF">
                  <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
                  <ref role="37wK5l" to="ds4e:tFdZYjwwcn" resolve="nodo" />
                  <node concept="37vLTw" id="tFdZYj$obA" role="37wK5m">
                    <ref role="3cqZAo" node="tFdZYj$f05" resolve="h" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="tFdZYj$r2R">
    <property role="TrG5h" value="check_Escenario_simulacion" />
    <node concept="1YaCAy" id="tFdZYj$r2S" role="1YuTPh">
      <property role="TrG5h" value="escenario" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSK" resolve="Escenario" />
    </node>
    <node concept="3clFbS" id="tFdZYj$r3o" role="18ibNy">
      <node concept="1DcWWT" id="tFdZYj$r2X" role="3cqZAp">
        <node concept="2YIFZM" id="tFdZYj$r3q" role="1DdaDG">
          <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
          <ref role="37wK5l" to="ds4e:tFdZYjwwbo" resolve="hallazgosEscenario" />
          <node concept="1YBJjd" id="tFdZYj$H6f" role="37wK5m">
            <ref role="1YBMHb" node="tFdZYj$r2S" resolve="escenario" />
          </node>
        </node>
        <node concept="3cpWsn" id="tFdZYj$r3j" role="1Duv9x">
          <property role="TrG5h" value="h" />
          <node concept="3uibUv" id="tFdZYj$r3l" role="1tU5fm">
            <ref role="3uigEE" to="ds4e:tFdZYjpXwB" resolve="Hallazgo" />
          </node>
        </node>
        <node concept="3clFbS" id="tFdZYj$r2Z" role="2LFqv$">
          <node concept="3clFbJ" id="tFdZYj$r30" role="3cqZAp">
            <node concept="2OqwBi" id="tFdZYj$r3M" role="3clFbw">
              <node concept="37vLTw" id="tFdZYj$r3s" role="2Oq$k0">
                <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
              </node>
              <node concept="liA8E" id="tFdZYj$r3N" role="2OqNvi">
                <ref role="37wK5l" to="ds4e:tFdZYjpXxD" resolve="esError" />
              </node>
            </node>
            <node concept="3clFbJ" id="tFdZYj$r37" role="9aQIa">
              <node concept="2OqwBi" id="tFdZYj$r3X" role="3clFbw">
                <node concept="37vLTw" id="tFdZYj$r3u" role="2Oq$k0">
                  <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
                </node>
                <node concept="liA8E" id="tFdZYj$r3Y" role="2OqNvi">
                  <ref role="37wK5l" to="ds4e:tFdZYjpXxL" resolve="esAdvertencia" />
                </node>
              </node>
              <node concept="9aQIb" id="tFdZYj$r3e" role="9aQIa">
                <node concept="3clFbS" id="tFdZYj$r3f" role="9aQI4">
                  <node concept="Dpp1Q" id="tFdZYj$sAG" role="3cqZAp">
                    <node concept="2OqwBi" id="tFdZYj$sB1" role="Dpw9R">
                      <node concept="37vLTw" id="tFdZYj$sAQ" role="2Oq$k0">
                        <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
                      </node>
                      <node concept="liA8E" id="tFdZYj$sB2" role="2OqNvi">
                        <ref role="37wK5l" to="ds4e:tFdZYjpXy1" resolve="texto" />
                      </node>
                    </node>
                    <node concept="2YIFZM" id="tFdZYj$u8J" role="1urrMF">
                      <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
                      <ref role="37wK5l" to="ds4e:tFdZYjwwcn" resolve="nodo" />
                      <node concept="37vLTw" id="tFdZYj$u8K" role="37wK5m">
                        <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="tFdZYj$r3a" role="3clFbx">
                <node concept="a7r0C" id="tFdZYj$vG6" role="3cqZAp">
                  <node concept="2OqwBi" id="tFdZYj$vGr" role="a7wSD">
                    <node concept="37vLTw" id="tFdZYj$vGg" role="2Oq$k0">
                      <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
                    </node>
                    <node concept="liA8E" id="tFdZYj$vGs" role="2OqNvi">
                      <ref role="37wK5l" to="ds4e:tFdZYjpXy1" resolve="texto" />
                    </node>
                  </node>
                  <node concept="2YIFZM" id="tFdZYj$xfA" role="1urrMF">
                    <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
                    <ref role="37wK5l" to="ds4e:tFdZYjwwcn" resolve="nodo" />
                    <node concept="37vLTw" id="tFdZYj$xfB" role="37wK5m">
                      <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbS" id="tFdZYj$r33" role="3clFbx">
              <node concept="2MkqsV" id="tFdZYj$yMW" role="3cqZAp">
                <node concept="2OqwBi" id="tFdZYj$yNh" role="2MkJ7o">
                  <node concept="37vLTw" id="tFdZYj$yN6" role="2Oq$k0">
                    <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
                  </node>
                  <node concept="liA8E" id="tFdZYj$yNi" role="2OqNvi">
                    <ref role="37wK5l" to="ds4e:tFdZYjpXy1" resolve="texto" />
                  </node>
                </node>
                <node concept="2YIFZM" id="tFdZYj$$eN" role="1urrMF">
                  <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
                  <ref role="37wK5l" to="ds4e:tFdZYjwwcn" resolve="nodo" />
                  <node concept="37vLTw" id="tFdZYj$$eO" role="37wK5m">
                    <ref role="3cqZAo" node="tFdZYj$r3j" resolve="h" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="tFdZYj$B65">
    <property role="TrG5h" value="check_CondicionNumerica_rango" />
    <node concept="1YaCAy" id="tFdZYj$B66" role="1YuTPh">
      <property role="TrG5h" value="comparacion" />
      <ref role="1YaFvo" to="jqai:tFdZYjorS$" resolve="CondicionNumerica" />
    </node>
    <node concept="3clFbS" id="tFdZYj$B6p" role="18ibNy">
      <node concept="3cpWs8" id="tFdZYj$B6c" role="3cqZAp">
        <node concept="3cpWsn" id="tFdZYj$B6b" role="3cpWs9">
          <property role="TrG5h" value="mensaje" />
          <node concept="3uibUv" id="tFdZYj$B6d" role="1tU5fm">
            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
          </node>
          <node concept="2YIFZM" id="tFdZYj$B6r" role="33vP2m">
            <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
            <ref role="37wK5l" to="ds4e:tFdZYjwwhJ" resolve="errorRango" />
            <node concept="1YBJjd" id="tFdZYj$Iys" role="37wK5m">
              <ref role="1YBMHb" node="tFdZYj$B66" resolve="comparacion" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="tFdZYj$B6g" role="3cqZAp">
        <node concept="3y3z36" id="tFdZYj$B6h" role="3clFbw">
          <node concept="37vLTw" id="tFdZYj$B6i" role="3uHU7B">
            <ref role="3cqZAo" node="tFdZYj$B6b" resolve="mensaje" />
          </node>
          <node concept="10Nm6u" id="tFdZYj$B6j" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="tFdZYj$B6l" role="3clFbx">
          <node concept="2MkqsV" id="tFdZYj$Bpz" role="3cqZAp">
            <node concept="37vLTw" id="tFdZYj$BpG" role="2MkJ7o">
              <ref role="3cqZAo" node="tFdZYj$B6b" resolve="mensaje" />
            </node>
            <node concept="1YBJjd" id="tFdZYj$Iyv" role="1urrMF">
              <ref role="1YBMHb" node="tFdZYj$B66" resolve="comparacion" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="tFdZYj$C0u">
    <property role="TrG5h" value="check_EventoNumerico_rango" />
    <node concept="1YaCAy" id="tFdZYj$C0v" role="1YuTPh">
      <property role="TrG5h" value="medicion" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSM" resolve="EventoNumerico" />
    </node>
    <node concept="3clFbS" id="tFdZYj$C0M" role="18ibNy">
      <node concept="3cpWs8" id="tFdZYj$C0_" role="3cqZAp">
        <node concept="3cpWsn" id="tFdZYj$C0$" role="3cpWs9">
          <property role="TrG5h" value="mensaje" />
          <node concept="3uibUv" id="tFdZYj$C0A" role="1tU5fm">
            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
          </node>
          <node concept="2YIFZM" id="tFdZYj$C0O" role="33vP2m">
            <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
            <ref role="37wK5l" to="ds4e:tFdZYjwwhJ" resolve="errorRango" />
            <node concept="1YBJjd" id="tFdZYj$IMr" role="37wK5m">
              <ref role="1YBMHb" node="tFdZYj$C0v" resolve="medicion" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="tFdZYj$C0D" role="3cqZAp">
        <node concept="3y3z36" id="tFdZYj$C0E" role="3clFbw">
          <node concept="37vLTw" id="tFdZYj$C0F" role="3uHU7B">
            <ref role="3cqZAo" node="tFdZYj$C0$" resolve="mensaje" />
          </node>
          <node concept="10Nm6u" id="tFdZYj$C0G" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="tFdZYj$C0I" role="3clFbx">
          <node concept="2MkqsV" id="tFdZYj$CjW" role="3cqZAp">
            <node concept="37vLTw" id="tFdZYj$Ck5" role="2MkJ7o">
              <ref role="3cqZAo" node="tFdZYj$C0$" resolve="mensaje" />
            </node>
            <node concept="1YBJjd" id="tFdZYj$IMu" role="1urrMF">
              <ref role="1YBMHb" node="tFdZYj$C0v" resolve="medicion" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="tFdZYj$CUR">
    <property role="TrG5h" value="check_SensorNumerico_rango" />
    <node concept="1YaCAy" id="tFdZYj$CUS" role="1YuTPh">
      <property role="TrG5h" value="sensor" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSu" resolve="SensorNumerico" />
    </node>
    <node concept="3clFbS" id="tFdZYj$CVb" role="18ibNy">
      <node concept="3cpWs8" id="tFdZYj$CUY" role="3cqZAp">
        <node concept="3cpWsn" id="tFdZYj$CUX" role="3cpWs9">
          <property role="TrG5h" value="mensaje" />
          <node concept="3uibUv" id="tFdZYj$CUZ" role="1tU5fm">
            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
          </node>
          <node concept="2YIFZM" id="tFdZYj$CVd" role="33vP2m">
            <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
            <ref role="37wK5l" to="ds4e:tFdZYjwwja" resolve="errorRangoSensor" />
            <node concept="1YBJjd" id="tFdZYj$J27" role="37wK5m">
              <ref role="1YBMHb" node="tFdZYj$CUS" resolve="sensor" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="tFdZYj$CV2" role="3cqZAp">
        <node concept="3y3z36" id="tFdZYj$CV3" role="3clFbw">
          <node concept="37vLTw" id="tFdZYj$CV4" role="3uHU7B">
            <ref role="3cqZAo" node="tFdZYj$CUX" resolve="mensaje" />
          </node>
          <node concept="10Nm6u" id="tFdZYj$CV5" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="tFdZYj$CV7" role="3clFbx">
          <node concept="2MkqsV" id="tFdZYj$Del" role="3cqZAp">
            <node concept="37vLTw" id="tFdZYj$Deu" role="2MkJ7o">
              <ref role="3cqZAo" node="tFdZYj$CUX" resolve="mensaje" />
            </node>
            <node concept="1YBJjd" id="tFdZYj$J2a" role="1urrMF">
              <ref role="1YBMHb" node="tFdZYj$CUS" resolve="sensor" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="tFdZYj$DPg">
    <property role="TrG5h" value="check_IElementoHogar_nombre" />
    <node concept="1YaCAy" id="tFdZYj$DPh" role="1YuTPh">
      <property role="TrG5h" value="elemento" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSO" resolve="IElementoHogar" />
    </node>
    <node concept="3clFbS" id="tFdZYj$DP$" role="18ibNy">
      <node concept="3cpWs8" id="tFdZYj$DPn" role="3cqZAp">
        <node concept="3cpWsn" id="tFdZYj$DPm" role="3cpWs9">
          <property role="TrG5h" value="mensaje" />
          <node concept="3uibUv" id="tFdZYj$DPo" role="1tU5fm">
            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
          </node>
          <node concept="2YIFZM" id="tFdZYj$DPA" role="33vP2m">
            <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
            <ref role="37wK5l" to="ds4e:tFdZYjwwjN" resolve="errorNombreDuplicado" />
            <node concept="1YBJjd" id="tFdZYj$JhN" role="37wK5m">
              <ref role="1YBMHb" node="tFdZYj$DPh" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="tFdZYj$DPr" role="3cqZAp">
        <node concept="3y3z36" id="tFdZYj$DPs" role="3clFbw">
          <node concept="37vLTw" id="tFdZYj$DPt" role="3uHU7B">
            <ref role="3cqZAo" node="tFdZYj$DPm" resolve="mensaje" />
          </node>
          <node concept="10Nm6u" id="tFdZYj$DPu" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="tFdZYj$DPw" role="3clFbx">
          <node concept="2MkqsV" id="tFdZYj$E8I" role="3cqZAp">
            <node concept="37vLTw" id="tFdZYj$E8R" role="2MkJ7o">
              <ref role="3cqZAo" node="tFdZYj$DPm" resolve="mensaje" />
            </node>
            <node concept="1YBJjd" id="tFdZYj$JhQ" role="1urrMF">
              <ref role="1YBMHb" node="tFdZYj$DPh" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="tFdZYj$EJD">
    <property role="TrG5h" value="check_Estado_nombre" />
    <node concept="1YaCAy" id="tFdZYj$EJE" role="1YuTPh">
      <property role="TrG5h" value="estado" />
      <ref role="1YaFvo" to="jqai:tFdZYjorSx" resolve="Estado" />
    </node>
    <node concept="3clFbS" id="tFdZYj$EJX" role="18ibNy">
      <node concept="3cpWs8" id="tFdZYj$EJK" role="3cqZAp">
        <node concept="3cpWsn" id="tFdZYj$EJJ" role="3cpWs9">
          <property role="TrG5h" value="mensaje" />
          <node concept="3uibUv" id="tFdZYj$EJL" role="1tU5fm">
            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
          </node>
          <node concept="2YIFZM" id="tFdZYj$EJZ" role="33vP2m">
            <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
            <ref role="37wK5l" to="ds4e:tFdZYjwwkx" resolve="errorEstadoDuplicado" />
            <node concept="1YBJjd" id="tFdZYj$Jxt" role="37wK5m">
              <ref role="1YBMHb" node="tFdZYj$EJE" resolve="estado" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="tFdZYj$EJO" role="3cqZAp">
        <node concept="3y3z36" id="tFdZYj$EJP" role="3clFbw">
          <node concept="37vLTw" id="tFdZYj$EJQ" role="3uHU7B">
            <ref role="3cqZAo" node="tFdZYj$EJJ" resolve="mensaje" />
          </node>
          <node concept="10Nm6u" id="tFdZYj$EJR" role="3uHU7w" />
        </node>
        <node concept="3clFbS" id="tFdZYj$EJT" role="3clFbx">
          <node concept="2MkqsV" id="tFdZYj$F37" role="3cqZAp">
            <node concept="37vLTw" id="tFdZYj$F3g" role="2MkJ7o">
              <ref role="3cqZAo" node="tFdZYj$EJJ" resolve="mensaje" />
            </node>
            <node concept="1YBJjd" id="tFdZYj$Jxw" role="1urrMF">
              <ref role="1YBMHb" node="tFdZYj$EJE" resolve="estado" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

