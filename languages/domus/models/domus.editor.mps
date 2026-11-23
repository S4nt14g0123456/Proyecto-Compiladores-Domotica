<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:6c5e635d-3bd4-44b8-b6b3-5333a1252562(domus.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <use id="aee9cad2-acd4-4608-aef2-0004f6a1cdbd" name="jetbrains.mps.lang.actions" version="4" />
    <use id="0272d3b4-4cc8-481e-9e2f-07793fbfcb41" name="jetbrains.mps.lang.editor.table" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="jqai" ref="r:f4b58eb7-879c-4d6a-a0ec-881f75e20218(domus.structure)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
    <import index="ds4e" ref="r:aedb19e1-75cc-4260-9d8f-4b6d1e4eb672(domus.runtime)" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi" />
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <property id="1140524450557" name="separatorText" index="2czwfO" />
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
        <child id="1140524464359" name="emptyCellModel" index="2czzBI" />
      </concept>
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
      <concept id="1237303669825" name="jetbrains.mps.lang.editor.structure.CellLayout_Indent" flags="nn" index="l2Vlx" />
      <concept id="1237307900041" name="jetbrains.mps.lang.editor.structure.IndentLayoutIndentStyleClassItem" flags="ln" index="lj46D" />
      <concept id="1142886811589" name="jetbrains.mps.lang.editor.structure.ConceptFunctionParameter_node" flags="nn" index="pncrf" />
      <concept id="1237385578942" name="jetbrains.mps.lang.editor.structure.IndentLayoutOnNewLineStyleClassItem" flags="ln" index="pVoyu" />
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
      <concept id="1186403694788" name="jetbrains.mps.lang.editor.structure.ColorStyleClassItem" flags="ln" index="VaVBg">
        <property id="1186403713874" name="color" index="Vb096" />
      </concept>
      <concept id="1186403751766" name="jetbrains.mps.lang.editor.structure.FontStyleStyleClassItem" flags="ln" index="Vb9p2">
        <property id="1186403771423" name="style" index="Vbekb" />
      </concept>
      <concept id="1186404549998" name="jetbrains.mps.lang.editor.structure.ForegroundColorStyleClassItem" flags="ln" index="VechU" />
      <concept id="1186414536763" name="jetbrains.mps.lang.editor.structure.BooleanStyleSheetItem" flags="ln" index="VOi$J">
        <property id="1186414551515" name="flag" index="VOm3f" />
      </concept>
      <concept id="1186414860679" name="jetbrains.mps.lang.editor.structure.EditableStyleClassItem" flags="ln" index="VPxyj" />
      <concept id="1233758997495" name="jetbrains.mps.lang.editor.structure.PunctuationLeftStyleClassItem" flags="ln" index="11L4FC" />
      <concept id="1233759184865" name="jetbrains.mps.lang.editor.structure.PunctuationRightStyleClassItem" flags="ln" index="11LMrY" />
      <concept id="1088013125922" name="jetbrains.mps.lang.editor.structure.CellModel_RefCell" flags="sg" stub="730538219795941030" index="1iCGBv">
        <child id="1088186146602" name="editorComponent" index="1sWHZn" />
      </concept>
      <concept id="1088185857835" name="jetbrains.mps.lang.editor.structure.InlineEditorComponent" flags="ig" index="1sVBvm" />
      <concept id="1139848536355" name="jetbrains.mps.lang.editor.structure.CellModel_WithRole" flags="ng" index="1$h60E">
        <property id="1140017977771" name="readOnly" index="1Intyy" />
        <reference id="1140103550593" name="relationDeclaration" index="1NtTu8" />
      </concept>
      <concept id="1073389446423" name="jetbrains.mps.lang.editor.structure.CellModel_Collection" flags="sn" stub="3013115976261988961" index="3EZMnI">
        <child id="1106270802874" name="cellLayout" index="2iSdaV" />
        <child id="1073389446424" name="childCellModel" index="3EZMnx" />
      </concept>
      <concept id="1073389577006" name="jetbrains.mps.lang.editor.structure.CellModel_Constant" flags="sn" stub="3610246225209162225" index="3F0ifn">
        <property id="1082639509531" name="nullText" index="ilYzB" />
        <property id="1073389577007" name="text" index="3F0ifm" />
      </concept>
      <concept id="1073389658414" name="jetbrains.mps.lang.editor.structure.CellModel_Property" flags="sg" stub="730538219796134133" index="3F0A7n" />
      <concept id="1219418625346" name="jetbrains.mps.lang.editor.structure.IStyleContainer" flags="ngI" index="3F0Thp">
        <child id="1219418656006" name="styleItem" index="3F10Kt" />
      </concept>
      <concept id="1073389882823" name="jetbrains.mps.lang.editor.structure.CellModel_RefNode" flags="sg" stub="730538219795960754" index="3F1sOY" />
      <concept id="1073390211982" name="jetbrains.mps.lang.editor.structure.CellModel_RefNodeList" flags="sg" stub="2794558372793454595" index="3F2HdR" />
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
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
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk" />
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <property id="1193676396447" name="virtualPackage" index="3GE5qa" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
    <language id="0272d3b4-4cc8-481e-9e2f-07793fbfcb41" name="jetbrains.mps.lang.editor.table">
      <concept id="4490468428501056077" name="jetbrains.mps.lang.editor.table.structure.QueryFunction_TableModel" flags="in" index="2XI2dN" />
      <concept id="4677325677876400523" name="jetbrains.mps.lang.editor.table.structure.CellModel_Table" flags="ng" index="1CiYdB">
        <child id="4490468428501048483" name="tableModel" index="2XI0mt" />
      </concept>
    </language>
  </registry>
  <node concept="24kQdi" id="tFdZYjoC2a">
    <property role="TrG5h" value="Hogar_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSq" resolve="Hogar" />
    <node concept="3EZMnI" id="tFdZYjoC2b" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC2c" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC2d" role="3EZMnx">
        <property role="3F0ifm" value="hogar" />
        <node concept="VechU" id="tFdZYjoC2e" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC2f" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC2g" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC2h" role="3EZMnx">
        <property role="3F0ifm" value="{" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC2i" role="3EZMnx">
        <property role="3F0ifm" value="habitaciones" />
        <node concept="pVoyu" id="tFdZYjoC2j" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC2k" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="tFdZYjoC2l" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC2m" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F2HdR" id="tFdZYjoC2n" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorSR" resolve="habitaciones" />
        <node concept="2iRkQZ" id="tFdZYjoC2p" role="2czzBx" />
        <node concept="pVoyu" id="tFdZYjoC2q" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC2r" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3F0ifn" id="tFdZYjoC2s" role="2czzBI">
          <property role="ilYzB" value="&lt;sin habitaciones&gt;" />
          <node concept="VPxyj" id="tFdZYjoC2t" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="VechU" id="tFdZYjoC2u" role="3F10Kt">
            <property role="Vb096" value="fLJRk5_/gray" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC2v" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="tFdZYjoC2w" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC2x" role="3EZMnx">
        <property role="3F0ifm" value="reglas" />
        <node concept="pVoyu" id="tFdZYjoC2y" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC2z" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="tFdZYjoC2$" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC2_" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F2HdR" id="tFdZYjoC2A" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorSS" resolve="reglas" />
        <node concept="2iRkQZ" id="tFdZYjoC2C" role="2czzBx" />
        <node concept="pVoyu" id="tFdZYjoC2D" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC2E" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3F0ifn" id="tFdZYjoC2F" role="2czzBI">
          <property role="ilYzB" value="&lt;sin reglas&gt;" />
          <node concept="VPxyj" id="tFdZYjoC2G" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="VechU" id="tFdZYjoC2H" role="3F10Kt">
            <property role="Vb096" value="fLJRk5_/gray" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC2I" role="3EZMnx">
        <property role="3F0ifm" value="}" />
        <node concept="pVoyu" id="tFdZYjoC2J" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC2K">
    <property role="TrG5h" value="Habitacion_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSr" resolve="Habitacion" />
    <node concept="3EZMnI" id="tFdZYjoC2L" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC2M" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC2N" role="3EZMnx">
        <property role="3F0ifm" value="habitacion" />
        <node concept="VechU" id="tFdZYjoC2O" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC2P" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC2Q" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC2R" role="3EZMnx">
        <property role="3F0ifm" value="{" />
      </node>
      <node concept="3F2HdR" id="tFdZYjoC2S" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorSU" resolve="dispositivos" />
        <node concept="2iRkQZ" id="tFdZYjoC2U" role="2czzBx" />
        <node concept="pVoyu" id="tFdZYjoC2V" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC2W" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="3F0ifn" id="tFdZYjoC2X" role="2czzBI">
          <property role="ilYzB" value="&lt;sin dispositivos&gt;" />
          <node concept="VPxyj" id="tFdZYjoC2Y" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="VechU" id="tFdZYjoC2Z" role="3F10Kt">
            <property role="Vb096" value="fLJRk5_/gray" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC30" role="3EZMnx">
        <property role="3F0ifm" value="}" />
        <node concept="pVoyu" id="tFdZYjoC31" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC32">
    <property role="TrG5h" value="SensorNumerico_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSu" resolve="SensorNumerico" />
    <node concept="3EZMnI" id="tFdZYjoC33" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC34" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC35" role="3EZMnx">
        <property role="3F0ifm" value="sensor numerico" />
        <node concept="VechU" id="tFdZYjoC36" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC37" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC38" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC39" role="3EZMnx">
        <property role="3F0ifm" value=":" />
      </node>
      <node concept="3F0A7n" id="tFdZYjoC3a" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorSX" resolve="unidad" />
        <node concept="VechU" id="tFdZYjoC3b" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3c" role="3EZMnx">
        <property role="3F0ifm" value="rango" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3d" role="3EZMnx">
        <property role="3F0ifm" value="[" />
        <node concept="11LMrY" id="tFdZYjoC3e" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC3f" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorSY" resolve="minimo" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3g" role="3EZMnx">
        <property role="3F0ifm" value=".." />
      </node>
      <node concept="3F0A7n" id="tFdZYjoC3h" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorSZ" resolve="maximo" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3i" role="3EZMnx">
        <property role="3F0ifm" value="]" />
        <node concept="11L4FC" id="tFdZYjoC3j" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC3k">
    <property role="TrG5h" value="SensorBinario_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSv" resolve="SensorBinario" />
    <node concept="3EZMnI" id="tFdZYjoC3l" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC3m" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC3n" role="3EZMnx">
        <property role="3F0ifm" value="sensor binario" />
        <node concept="VechU" id="tFdZYjoC3o" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC3p" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC3q" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC3r">
    <property role="TrG5h" value="Actuador_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSw" resolve="Actuador" />
    <node concept="3EZMnI" id="tFdZYjoC3s" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC3t" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC3u" role="3EZMnx">
        <property role="3F0ifm" value="actuador" />
        <node concept="VechU" id="tFdZYjoC3v" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC3w" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC3x" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3y" role="3EZMnx">
        <property role="3F0ifm" value="estados" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3z" role="3EZMnx">
        <property role="3F0ifm" value="{" />
        <node concept="11LMrY" id="tFdZYjoC3$" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F2HdR" id="tFdZYjoC3_" role="3EZMnx">
        <property role="2czwfO" value="," />
        <ref role="1NtTu8" to="jqai:tFdZYjorT0" resolve="estados" />
        <node concept="l2Vlx" id="tFdZYjoC3B" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3C" role="3EZMnx">
        <property role="3F0ifm" value="}" />
        <node concept="11L4FC" id="tFdZYjoC3D" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3E" role="3EZMnx">
        <property role="3F0ifm" value="inicial" />
      </node>
      <node concept="1iCGBv" id="tFdZYjoC3F" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorT1" resolve="inicial" />
        <node concept="1sVBvm" id="tFdZYjoC3G" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC3H" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC3I" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC3J">
    <property role="TrG5h" value="Estado_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSx" resolve="Estado" />
    <node concept="3EZMnI" id="tFdZYjoC3K" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC3L" role="2iSdaV" />
      <node concept="3F0A7n" id="tFdZYjoC3M" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="VechU" id="tFdZYjoC3N" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC3O">
    <property role="TrG5h" value="Regla_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSy" resolve="Regla" />
    <node concept="3EZMnI" id="tFdZYjoC3P" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC3Q" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC3R" role="3EZMnx">
        <property role="3F0ifm" value="regla" />
        <node concept="VechU" id="tFdZYjoC3S" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC3T" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC3U" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3V" role="3EZMnx">
        <property role="3F0ifm" value="prioridad" />
        <node concept="VechU" id="tFdZYjoC3W" role="3F10Kt">
          <property role="Vb096" value="fLJRk5_/gray" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC3X" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorT3" resolve="prioridad" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC3Y" role="3EZMnx">
        <property role="3F0ifm" value="si" />
        <node concept="pVoyu" id="tFdZYjoC3Z" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC40" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="tFdZYjoC41" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC42" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F1sOY" id="tFdZYjoC43" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorT4" resolve="condicion" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC44" role="3EZMnx">
        <property role="3F0ifm" value="entonces" />
        <node concept="pVoyu" id="tFdZYjoC45" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC46" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="tFdZYjoC47" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC48" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F2HdR" id="tFdZYjoC49" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorT5" resolve="acciones" />
        <node concept="2iRkQZ" id="tFdZYjoC4b" role="2czzBx" />
        <node concept="pVoyu" id="tFdZYjoC4c" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjoC4d" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC4e" role="3EZMnx">
        <property role="3F0ifm" value="" />
        <node concept="pVoyu" id="tFdZYjoC4f" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC4g">
    <property role="TrG5h" value="CondicionNumerica_Editor" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorS$" resolve="CondicionNumerica" />
    <node concept="3EZMnI" id="tFdZYjoC4h" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC4i" role="2iSdaV" />
      <node concept="1iCGBv" id="tFdZYjoC4j" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorT9" resolve="sensor" />
        <node concept="1sVBvm" id="tFdZYjoC4k" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC4l" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC4m" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC4n" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorT7" resolve="operador" />
      </node>
      <node concept="3F1sOY" id="tFdZYjoC4o" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorT8" resolve="valor" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC4p">
    <property role="TrG5h" value="CondicionBinaria_Editor" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorS_" resolve="CondicionBinaria" />
    <node concept="3EZMnI" id="tFdZYjoC4q" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC4r" role="2iSdaV" />
      <node concept="1iCGBv" id="tFdZYjoC4s" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTc" resolve="sensor" />
        <node concept="1sVBvm" id="tFdZYjoC4t" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC4u" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC4v" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC4w" role="3EZMnx">
        <property role="3F0ifm" value="==" />
      </node>
      <node concept="3F0A7n" id="tFdZYjoC4x" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTb" resolve="activo" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC4y">
    <property role="TrG5h" value="CondicionEstado_Editor" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorSA" resolve="CondicionEstado" />
    <node concept="3EZMnI" id="tFdZYjoC4z" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC4$" role="2iSdaV" />
      <node concept="1iCGBv" id="tFdZYjoC4_" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTw" resolve="actuador" />
        <node concept="1sVBvm" id="tFdZYjoC4A" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC4B" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC4C" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC4D" role="3EZMnx">
        <property role="3F0ifm" value="esta" />
        <node concept="VechU" id="tFdZYjoC4E" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC4F" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="tFdZYjoC4G" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTx" resolve="estado" />
        <node concept="1sVBvm" id="tFdZYjoC4H" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC4I" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC4J" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC4K">
    <property role="TrG5h" value="CondicionY_Editor" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorSC" resolve="CondicionY" />
    <node concept="3EZMnI" id="tFdZYjoC4L" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC4M" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC4N" role="3EZMnx">
        <property role="3F0ifm" value="(" />
        <node concept="11LMrY" id="tFdZYjoC4O" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F1sOY" id="tFdZYjoC4P" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTg" resolve="izquierda" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC4Q" role="3EZMnx">
        <property role="3F0ifm" value="y" />
        <node concept="VechU" id="tFdZYjoC4R" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC4S" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F1sOY" id="tFdZYjoC4T" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTh" resolve="derecha" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC4U" role="3EZMnx">
        <property role="3F0ifm" value=")" />
        <node concept="11L4FC" id="tFdZYjoC4V" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC4W">
    <property role="TrG5h" value="CondicionO_Editor" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorSD" resolve="CondicionO" />
    <node concept="3EZMnI" id="tFdZYjoC4X" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC4Y" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC4Z" role="3EZMnx">
        <property role="3F0ifm" value="(" />
        <node concept="11LMrY" id="tFdZYjoC50" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F1sOY" id="tFdZYjoC51" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTg" resolve="izquierda" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC52" role="3EZMnx">
        <property role="3F0ifm" value="o" />
        <node concept="VechU" id="tFdZYjoC53" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC54" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F1sOY" id="tFdZYjoC55" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTh" resolve="derecha" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC56" role="3EZMnx">
        <property role="3F0ifm" value=")" />
        <node concept="11L4FC" id="tFdZYjoC57" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC58">
    <property role="TrG5h" value="CondicionNo_Editor" />
    <property role="3GE5qa" value="condiciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorSE" resolve="CondicionNo" />
    <node concept="3EZMnI" id="tFdZYjoC59" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC5a" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC5b" role="3EZMnx">
        <property role="3F0ifm" value="no" />
        <node concept="VechU" id="tFdZYjoC5c" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC5d" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC5e" role="3EZMnx">
        <property role="3F0ifm" value="(" />
        <node concept="11LMrY" id="tFdZYjoC5f" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F1sOY" id="tFdZYjoC5g" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTi" resolve="operando" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC5h" role="3EZMnx">
        <property role="3F0ifm" value=")" />
        <node concept="11L4FC" id="tFdZYjoC5i" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC5j">
    <property role="TrG5h" value="AccionCambiarEstado_Editor" />
    <property role="3GE5qa" value="acciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorSG" resolve="AccionCambiarEstado" />
    <node concept="3EZMnI" id="tFdZYjoC5k" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC5l" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC5m" role="3EZMnx">
        <property role="3F0ifm" value="poner" />
        <node concept="VechU" id="tFdZYjoC5n" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC5o" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="tFdZYjoC5p" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTw" resolve="actuador" />
        <node concept="1sVBvm" id="tFdZYjoC5q" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC5r" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC5s" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC5t" role="3EZMnx">
        <property role="3F0ifm" value="en" />
        <node concept="VechU" id="tFdZYjoC5u" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC5v" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="tFdZYjoC5w" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTx" resolve="estado" />
        <node concept="1sVBvm" id="tFdZYjoC5x" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC5y" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC5z" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC5$">
    <property role="TrG5h" value="AccionNotificar_Editor" />
    <property role="3GE5qa" value="acciones" />
    <ref role="1XX52x" to="jqai:tFdZYjorSH" resolve="AccionNotificar" />
    <node concept="3EZMnI" id="tFdZYjoC5_" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC5A" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC5B" role="3EZMnx">
        <property role="3F0ifm" value="notificar" />
        <node concept="VechU" id="tFdZYjoC5C" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC5D" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC5E" role="3EZMnx">
        <property role="3F0ifm" value="&quot;" />
        <node concept="11LMrY" id="tFdZYjoC5F" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC5G" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTk" resolve="mensaje" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC5H" role="3EZMnx">
        <property role="3F0ifm" value="&quot;" />
        <node concept="11L4FC" id="tFdZYjoC5I" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC5J">
    <property role="TrG5h" value="Cantidad_Editor" />
    <ref role="1XX52x" to="jqai:tFdZYjorSI" resolve="Cantidad" />
    <node concept="3EZMnI" id="tFdZYjoC5K" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC5L" role="2iSdaV" />
      <node concept="3F0A7n" id="tFdZYjoC5M" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTl" resolve="valor" />
      </node>
      <node concept="3F0A7n" id="tFdZYjoC5N" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTm" resolve="unidad" />
        <node concept="VechU" id="tFdZYjoC5O" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC5P">
    <property role="TrG5h" value="TipoUnidad_Editor" />
    <property role="3GE5qa" value="tipos" />
    <ref role="1XX52x" to="jqai:tFdZYjorSJ" resolve="TipoUnidad" />
    <node concept="3EZMnI" id="tFdZYjoC5Q" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC5R" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC5S" role="3EZMnx">
        <property role="3F0ifm" value="magnitud" />
        <node concept="VechU" id="tFdZYjoC5T" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC5U" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC5V" role="3EZMnx">
        <property role="3F0ifm" value="&lt;" />
        <node concept="11LMrY" id="tFdZYjoC5W" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC5X" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTn" resolve="unidad" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC5Y" role="3EZMnx">
        <property role="3F0ifm" value="&gt;" />
        <node concept="11L4FC" id="tFdZYjoC5Z" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC60">
    <property role="TrG5h" value="Escenario_Editor" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1XX52x" to="jqai:tFdZYjorSK" resolve="Escenario" />
    <node concept="3EZMnI" id="tFdZYjoC61" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC62" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC63" role="3EZMnx">
        <property role="3F0ifm" value="escenario" />
        <node concept="VechU" id="tFdZYjoC64" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC65" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="3F0A7n" id="tFdZYjoC66" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="tFdZYjoC67" role="3EZMnx">
        <property role="3F0ifm" value="sobre" />
        <node concept="VechU" id="tFdZYjoC68" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC69" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="tFdZYjoC6a" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTp" resolve="hogar" />
        <node concept="1sVBvm" id="tFdZYjoC6b" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC6c" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC6d" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC6e" role="3EZMnx">
        <property role="3F0ifm" value="{" />
      </node>
      <node concept="1CiYdB" id="tFdZYjJpA9" role="3EZMnx">
        <node concept="2XI2dN" id="tFdZYjJpAa" role="2XI0mt">
          <node concept="3clFbS" id="tFdZYjJpAl" role="2VODD2">
            <node concept="3cpWs6" id="tFdZYjJpAi" role="3cqZAp">
              <node concept="2ShNRf" id="tFdZYjJpAn" role="3cqZAk">
                <node concept="1pGfFk" id="tFdZYjJpAG" role="2ShVmc">
                  <ref role="37wK5l" to="ds4e:tFdZYjJfWV" resolve="TablaEscenario" />
                  <node concept="pncrf" id="tFdZYjJpAH" role="37wK5m" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="pVoyu" id="tFdZYjJpAc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="tFdZYjJpAd" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC6n" role="3EZMnx">
        <property role="3F0ifm" value="}" />
        <node concept="pVoyu" id="tFdZYjoC6o" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC6p">
    <property role="TrG5h" value="EventoNumerico_Editor" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1XX52x" to="jqai:tFdZYjorSM" resolve="EventoNumerico" />
    <node concept="3EZMnI" id="tFdZYjoC6q" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC6r" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC6s" role="3EZMnx">
        <property role="3F0ifm" value="medir" />
        <node concept="VechU" id="tFdZYjoC6t" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC6u" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="tFdZYjoC6v" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTs" resolve="sensor" />
        <node concept="1sVBvm" id="tFdZYjoC6w" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC6x" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC6y" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC6z" role="3EZMnx">
        <property role="3F0ifm" value=":=" />
      </node>
      <node concept="3F1sOY" id="tFdZYjoC6$" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTr" resolve="valor" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjoC6_">
    <property role="TrG5h" value="EventoBinario_Editor" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1XX52x" to="jqai:tFdZYjorSN" resolve="EventoBinario" />
    <node concept="3EZMnI" id="tFdZYjoC6A" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjoC6B" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjoC6C" role="3EZMnx">
        <property role="3F0ifm" value="senal" />
        <node concept="VechU" id="tFdZYjoC6D" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjoC6E" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="tFdZYjoC6F" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTu" resolve="sensor" />
        <node concept="1sVBvm" id="tFdZYjoC6G" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjoC6H" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjoC6I" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjoC6J" role="3EZMnx">
        <property role="3F0ifm" value=":=" />
      </node>
      <node concept="3F0A7n" id="tFdZYjoC6K" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTt" resolve="activo" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="tFdZYjJp_R">
    <property role="TrG5h" value="EstadoEsperado_Editor" />
    <property role="3GE5qa" value="simulacion" />
    <ref role="1XX52x" to="jqai:tFdZYjJpfu" resolve="EstadoEsperado" />
    <node concept="3EZMnI" id="tFdZYjJp_S" role="2wV5jI">
      <node concept="l2Vlx" id="tFdZYjJp_T" role="2iSdaV" />
      <node concept="3F0ifn" id="tFdZYjJp_U" role="3EZMnx">
        <property role="3F0ifm" value="espera" />
        <node concept="VechU" id="tFdZYjJp_V" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
        <node concept="Vb9p2" id="tFdZYjJp_W" role="3F10Kt">
          <property role="Vbekb" value="g1_k_vY/BOLD" />
        </node>
      </node>
      <node concept="1iCGBv" id="tFdZYjJp_X" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTw" resolve="actuador" />
        <node concept="1sVBvm" id="tFdZYjJp_Y" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjJp_Z" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjJpA0" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="tFdZYjJpA1" role="3EZMnx">
        <property role="3F0ifm" value="=" />
      </node>
      <node concept="1iCGBv" id="tFdZYjJpA2" role="3EZMnx">
        <ref role="1NtTu8" to="jqai:tFdZYjorTx" resolve="estado" />
        <node concept="1sVBvm" id="tFdZYjJpA3" role="1sWHZn">
          <node concept="3F0A7n" id="tFdZYjJpA4" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
            <node concept="VechU" id="tFdZYjJpA5" role="3F10Kt">
              <property role="Vb096" value="g1_qVrt/darkMagenta" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

