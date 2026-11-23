#!/usr/bin/env bash
# Compila el razonador contra las librerías de MPS y ejecuta las pruebas unitarias offline.
set -e
MPS_HOME="${MPS_HOME:-$HOME/Applications/MPS-2026.2}"
JBR="$MPS_HOME/jbr/bin"
CP="$MPS_HOME/lib/mps-openapi.jar:$MPS_HOME/lib/mps-core.jar:$MPS_HOME/lib/annotations.jar:$MPS_HOME/lib/mps-editor-api.jar:$MPS_HOME/plugins/mps-core/languages/languageDesign/jetbrains.mps.lang.editor.table.runtime.jar"
cd "$(dirname "$0")"
rm -rf build && mkdir -p build/out
"$JBR/javac" -encoding UTF-8 --release 11 -Xlint:-options -nowarn -cp "$CP" -d build src/domus/razonador/*.java test/PruebasRazonador.java
"$JBR/java" -cp "build:$CP" PruebasRazonador build/out
