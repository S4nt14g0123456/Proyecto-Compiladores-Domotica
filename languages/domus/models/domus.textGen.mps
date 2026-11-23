<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:28023441-2b64-4158-bedc-c8db596f54bd(domus.textGen)">
  <persistence version="9" />
  <languages>
    <use id="b83431fe-5c8f-40bc-8a36-65e25f4dd253" name="jetbrains.mps.lang.textGen" version="1" />
    <use id="94593ef9-b81a-4940-8270-b0216daf6969" name="domus" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <devkit ref="fa73d85a-ac7f-447b-846c-fcdc41caa600(jetbrains.mps.devkit.aspect.textgen)" />
  </languages>
  <imports>
    <import index="ds4e" ref="r:aedb19e1-75cc-4260-9d8f-4b6d1e4eb672(domus.runtime)" />
    <import index="jqai" ref="r:f4b58eb7-879c-4d6a-a0ec-881f75e20218(domus.structure)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242878" name="jetbrains.mps.baseLanguage.structure.ReturnStatement" flags="nn" index="3cpWs6">
        <child id="1068581517676" name="expression" index="3cqZAk" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
    </language>
    <language id="b83431fe-5c8f-40bc-8a36-65e25f4dd253" name="jetbrains.mps.lang.textGen">
      <concept id="7166719696753421196" name="jetbrains.mps.lang.textGen.structure.EncodingLiteral" flags="ng" index="22Jior">
        <property id="7166719696753421197" name="encoding" index="22Jioq" />
      </concept>
      <concept id="8931911391946696733" name="jetbrains.mps.lang.textGen.structure.ExtensionDeclaration" flags="in" index="9MYSb" />
      <concept id="1237305334312" name="jetbrains.mps.lang.textGen.structure.NodeAppendPart" flags="ng" index="l9hG8">
        <child id="1237305790512" name="value" index="lb14g" />
      </concept>
      <concept id="1237306079178" name="jetbrains.mps.lang.textGen.structure.AppendOperation" flags="nn" index="lc7rE">
        <child id="1237306115446" name="part" index="lcghm" />
      </concept>
      <concept id="1233670071145" name="jetbrains.mps.lang.textGen.structure.ConceptTextGenDeclaration" flags="ig" index="WtQ9Q">
        <reference id="1233670257997" name="conceptDeclaration" index="WuzLi" />
        <child id="1233749296504" name="textGenBlock" index="11c4hB" />
        <child id="7991274449437422201" name="extension" index="33IsuW" />
        <child id="1224137887853744062" name="encoding" index="19oSPi" />
      </concept>
      <concept id="1233748055915" name="jetbrains.mps.lang.textGen.structure.NodeParameter" flags="nn" index="117lpO" />
      <concept id="1233749247888" name="jetbrains.mps.lang.textGen.structure.GenerateTextDeclaration" flags="in" index="11bSqf" />
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="WtQ9Q" id="tFdZYjBash">
    <property role="TrG5h" value="Hogar_TextGen" />
    <ref role="WuzLi" to="jqai:tFdZYjorSq" resolve="Hogar" />
    <node concept="9MYSb" id="tFdZYjBasi" role="33IsuW">
      <node concept="3clFbS" id="tFdZYjBasj" role="2VODD2">
        <node concept="3cpWs6" id="tFdZYjBask" role="3cqZAp">
          <node concept="Xl_RD" id="tFdZYjBasl" role="3cqZAk">
            <property role="Xl_RC" value="py" />
          </node>
        </node>
      </node>
    </node>
    <node concept="22Jior" id="tFdZYjBasm" role="19oSPi">
      <property role="22Jioq" value="utf-8" />
    </node>
    <node concept="11bSqf" id="tFdZYjBasn" role="11c4hB">
      <node concept="3clFbS" id="tFdZYjBaso" role="2VODD2">
        <node concept="lc7rE" id="tFdZYjBasp" role="3cqZAp">
          <node concept="l9hG8" id="tFdZYjBasq" role="lcghm">
            <node concept="2YIFZM" id="tFdZYjBasA" role="lb14g">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwf2" resolve="python" />
              <node concept="117lpO" id="tFdZYjBasB" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="WtQ9Q" id="tFdZYjBbBN">
    <property role="TrG5h" value="Escenario_TextGen" />
    <ref role="WuzLi" to="jqai:tFdZYjorSK" resolve="Escenario" />
    <node concept="9MYSb" id="tFdZYjBbBO" role="33IsuW">
      <node concept="3clFbS" id="tFdZYjBbBP" role="2VODD2">
        <node concept="3cpWs6" id="tFdZYjBbBQ" role="3cqZAp">
          <node concept="Xl_RD" id="tFdZYjBbBR" role="3cqZAk">
            <property role="Xl_RC" value="md" />
          </node>
        </node>
      </node>
    </node>
    <node concept="22Jior" id="tFdZYjBbBS" role="19oSPi">
      <property role="22Jioq" value="utf-8" />
    </node>
    <node concept="11bSqf" id="tFdZYjBbBT" role="11c4hB">
      <node concept="3clFbS" id="tFdZYjBbBU" role="2VODD2">
        <node concept="lc7rE" id="tFdZYjBbBV" role="3cqZAp">
          <node concept="l9hG8" id="tFdZYjBbBW" role="lcghm">
            <node concept="2YIFZM" id="tFdZYjBbC8" role="lb14g">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwet" resolve="informe" />
              <node concept="117lpO" id="tFdZYjBbC9" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

