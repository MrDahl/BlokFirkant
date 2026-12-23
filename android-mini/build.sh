#!/usr/bin/env bash
# Bygger en signeret APK uden Gradle. Ubuntu/Debian:
#   sudo apt install aapt apksigner zipalign libandroid-23-java dalvik-exchange openjdk-21-jdk-headless
# Brug: KEYSTORE=/sti/til/noegle.keystore KEYPASS=... ./build.sh ud.apk
set -euo pipefail
cd "$(dirname "$0")"
OUT="$(realpath -m "${1:-block-blast-fair.apk}")"
JAR=/usr/lib/android-sdk/platforms/android-23/android.jar
B="$(mktemp -d)"; trap 'rm -rf "$B"' EXIT
mkdir -p "$B/assets" "$B/classes" "$B/apk"
cp ../block-blast-fair.html "$B/assets/index.html"
javac -encoding UTF-8 -Xlint:-options -source 8 -target 8 -bootclasspath "$JAR" -d "$B/classes" $(find src -name '*.java')
dalvik-exchange --dex --min-sdk-version=24 --output="$B/apk/classes.dex" "$B/classes"
aapt package -f -M AndroidManifest.xml -S res -A "$B/assets" -I "$JAR" -0 arsc -F "$B/raw.apk"
(cd "$B/apk" && aapt add "$B/raw.apk" classes.dex >/dev/null)
zipalign -f -p 4 "$B/raw.apk" "$B/aligned.apk"
apksigner sign --ks "$KEYSTORE" --ks-pass env:KEYPASS --out "$OUT" "$B/aligned.apk"
rm -f "$OUT.idsig"
echo "Færdig: $OUT"
