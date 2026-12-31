#!/bin/bash
# Usage: tools/build.sh [debug]  - builds with Unity, then packs CasualtiesUnknown.html
cd "$(dirname "$0")/.."; [ "$1" = debug ] && export WEBPORT_DEBUG=1
"/c/Program Files/Unity/Hub/Editor/2022.3.31f1/Editor/Unity.exe" -batchmode -buildTarget WebGL -projectPath "$(cygpath -w "$PWD")" -executeMethod WebBuild.Build -logFile Logs/build.log; r=$?
grep -aE "error CS|WEBBUILD|Shader error|RendererFeatures|Exception:" Logs/build.log | sort | uniq -c | cut -c1-240 | head -20
[ $r = 0 ] && python tools/pack.py; exit $r
