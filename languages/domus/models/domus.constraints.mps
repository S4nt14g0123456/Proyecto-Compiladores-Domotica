<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:78806ef9-0c29-4a20-8aaf-cc26c6be68bf(domus.constraints)">
  <persistence version="9" />
  <languages>
    <use id="5dae8159-ab99-46bb-a40d-0cee30ee7018" name="jetbrains.mps.lang.constraints.rules.kinds" version="0" />
    <use id="ea3159bf-f48e-4720-bde2-86dba75f0d34" name="jetbrains.mps.lang.context.defs" version="0" />
    <use id="e51810c5-7308-4642-bcb6-469e61b5dd18" name="jetbrains.mps.lang.constraints.msg.specification" version="0" />
    <use id="134c38d4-e3af-4d9e-b069-1c7df0a4005d" name="jetbrains.mps.lang.constraints.rules.skeleton" version="0" />
    <use id="b3551702-269c-4f05-ba61-58060cef4292" name="jetbrains.mps.lang.rulesAndMessages" version="0" />
    <use id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints" version="6" />
    <use id="13744753-c81f-424a-9c1b-cf8943bf4e86" name="jetbrains.mps.lang.sharedConcepts" version="0" />
    <use id="3ad5badc-1d9c-461c-b7b1-fa2fcd0a0ae7" name="jetbrains.mps.lang.context" version="0" />
    <use id="ad93155d-79b2-4759-b10c-55123e763903" name="jetbrains.mps.lang.messages" version="0" />
    <devkit ref="00000000-0000-4000-0000-5604ebd4f22c(jetbrains.mps.devkit.aspect.constraints)" />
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
    <language id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints">
      <concept id="8966504967485224688" name="jetbrains.mps.lang.constraints.structure.ConstraintFunctionParameter_contextNode" flags="nn" index="2rP1CM" />
      <concept id="5564765827938091039" name="jetbrains.mps.lang.constraints.structure.ConstraintFunction_ReferentSearchScope_Scope" flags="ig" index="3dgokm" />
      <concept id="1213093968558" name="jetbrains.mps.lang.constraints.structure.ConceptConstraints" flags="ng" index="1M2fIO">
        <reference id="1213093996982" name="concept" index="1M2myG" />
        <child id="1213100494875" name="referent" index="1Mr941" />
      </concept>
      <concept id="1148687176410" name="jetbrains.mps.lang.constraints.structure.NodeReferentConstraint" flags="ng" index="1N5Pfh">
        <reference id="1148687202698" name="applicableLink" index="1N5Vy1" />
        <child id="1148687345559" name="searchScopeFactory" index="1N6uqs" />
      </concept>
    </language>
  </registry>
  <node concept="1M2fIO" id="tFdZYj$b8Q">
    <ref role="1M2myG" to="jqai:tFdZYjorSw" resolve="Actuador" />
    <node concept="1N5Pfh" id="tFdZYj$b8R" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorT1" resolve="inicial" />
      <node concept="3dgokm" id="tFdZYj$b8S" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$b9l" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$b9i" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$b9n" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwg9" resolve="estados" />
              <node concept="2rP1CM" id="tFdZYj$b9o" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="tFdZYj$b8T">
    <ref role="1M2myG" to="jqai:tFdZYjorSA" resolve="CondicionEstado" />
    <node concept="1N5Pfh" id="tFdZYj$b8U" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTw" resolve="actuador" />
      <node concept="3dgokm" id="tFdZYj$b8V" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$bfB" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$bf$" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$bfD" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwh_" resolve="actuadores" />
              <node concept="2rP1CM" id="tFdZYj$bfE" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1N5Pfh" id="tFdZYj$b8W" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTx" resolve="estado" />
      <node concept="3dgokm" id="tFdZYj$b8X" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$bmn" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$bmk" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$bmp" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwg9" resolve="estados" />
              <node concept="2rP1CM" id="tFdZYj$bmq" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="tFdZYj$b8Y">
    <ref role="1M2myG" to="jqai:tFdZYjorSG" resolve="AccionCambiarEstado" />
    <node concept="1N5Pfh" id="tFdZYj$b8Z" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTw" resolve="actuador" />
      <node concept="3dgokm" id="tFdZYj$b90" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$bu5" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$bu2" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$bu7" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwh_" resolve="actuadores" />
              <node concept="2rP1CM" id="tFdZYj$bu8" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1N5Pfh" id="tFdZYj$b91" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTx" resolve="estado" />
      <node concept="3dgokm" id="tFdZYj$b92" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$b$P" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$b$M" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$b$R" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwg9" resolve="estados" />
              <node concept="2rP1CM" id="tFdZYj$b$S" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="tFdZYj$b93">
    <ref role="1M2myG" to="jqai:tFdZYjorS$" resolve="CondicionNumerica" />
    <node concept="1N5Pfh" id="tFdZYj$b94" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorT9" resolve="sensor" />
      <node concept="3dgokm" id="tFdZYj$b95" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$bGz" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$bGw" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$bG_" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwhh" resolve="sensoresNumericos" />
              <node concept="2rP1CM" id="tFdZYj$bGA" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="tFdZYj$b96">
    <ref role="1M2myG" to="jqai:tFdZYjorSM" resolve="EventoNumerico" />
    <node concept="1N5Pfh" id="tFdZYj$b97" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTs" resolve="sensor" />
      <node concept="3dgokm" id="tFdZYj$b98" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$bMP" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$bMM" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$bMR" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwhh" resolve="sensoresNumericos" />
              <node concept="2rP1CM" id="tFdZYj$bMS" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="tFdZYj$b99">
    <ref role="1M2myG" to="jqai:tFdZYjorS_" resolve="CondicionBinaria" />
    <node concept="1N5Pfh" id="tFdZYj$b9a" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTc" resolve="sensor" />
      <node concept="3dgokm" id="tFdZYj$b9b" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$bT7" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$bT4" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$bT9" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwhr" resolve="sensoresBinarios" />
              <node concept="2rP1CM" id="tFdZYj$bTa" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="tFdZYj$b9c">
    <ref role="1M2myG" to="jqai:tFdZYjorSN" resolve="EventoBinario" />
    <node concept="1N5Pfh" id="tFdZYj$b9d" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTu" resolve="sensor" />
      <node concept="3dgokm" id="tFdZYj$b9e" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYj$bZp" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYj$bZm" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYj$bZr" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwhr" resolve="sensoresBinarios" />
              <node concept="2rP1CM" id="tFdZYj$bZs" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="tFdZYjJpfB">
    <ref role="1M2myG" to="jqai:tFdZYjJpfu" resolve="EstadoEsperado" />
    <node concept="1N5Pfh" id="tFdZYjJpfC" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTw" resolve="actuador" />
      <node concept="3dgokm" id="tFdZYjJpfD" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYjJpfN" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYjJpfK" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYjJpfP" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwh_" resolve="actuadores" />
              <node concept="2rP1CM" id="tFdZYjJpfQ" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1N5Pfh" id="tFdZYjJpfE" role="1Mr941">
      <ref role="1N5Vy1" to="jqai:tFdZYjorTx" resolve="estado" />
      <node concept="3dgokm" id="tFdZYjJpfF" role="1N6uqs">
        <node concept="3clFbS" id="tFdZYjJpm$" role="2VODD2">
          <node concept="3cpWs6" id="tFdZYjJpmx" role="3cqZAp">
            <node concept="2YIFZM" id="tFdZYjJpmA" role="3cqZAk">
              <ref role="1Pybhc" to="ds4e:tFdZYjww9F" resolve="Domus" />
              <ref role="37wK5l" to="ds4e:tFdZYjwwg9" resolve="estados" />
              <node concept="2rP1CM" id="tFdZYjJpmB" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

