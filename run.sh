#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

OUT="out/production/MVC"
if [ ! -f "$OUT/view/View.class" ]; then
  mkdir -p "$OUT"
  javac -d "$OUT" -sourcepath src \
    src/view/View.java \
    src/controller/Controller.java \
    src/model/*/*.java \
    src/GameDimensions/*.java
fi

java -cp "$OUT" view.View
