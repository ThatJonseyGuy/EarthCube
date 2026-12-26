#!/data/data/com.termux/files/usr/bin/bash
# Build EarthCube.apk on the phone itself. Run from inside the EarthCube folder.
set -e
[ -f src/Core.h ] || { echo "Run this inside the EarthCube folder"; exit 1; }

case "$(uname -m)" in
  aarch64) ABI=arm64-v8a;   SYS=/system/lib64 ;;
  armv7*|armv8l) ABI=armeabi-v7a; SYS=/system/lib ;;
  *) echo "Unsupported CPU: $(uname -m)"; exit 1 ;;
esac

OUT=build/termux
JAR=$HOME/android-30.jar
KEY=$HOME/earthcube.keystore
APP=misc/android/app/src/main
rm -rf "$OUT"; mkdir -p "$OUT/obj" "$OUT/classes" "$OUT/apk/lib/$ABI"

[ -s "$JAR" ] || curl -fL -o "$JAR" \
  https://raw.githubusercontent.com/Sable/android-platforms/master/android-30/android.jar

# Mute the game if the OpenSL ES headers are missing
AUDIO=
echo '#include <SLES/OpenSLES_Android.h>' | clang -E -x c - >/dev/null 2>&1 || {
  echo "WARNING: OpenSL ES headers not found, building without sound"
  AUDIO=-DCC_AUD_BACKEND=4
}

echo "== Compiling C code (takes a few minutes)"
for f in src/*.c src/android/*.c third_party/bearssl/*.c; do
  o="$OUT/obj/$(echo "${f%.c}" | tr / _).o"
  clang -fPIC -O2 -fvisibility=hidden -fno-math-errno $AUDIO -c "$f" -o "$o"
done
# Link against the phone's own libraries, not Termux's desktop-style ones
clang -shared -s "$OUT"/obj/*.o -o "$OUT/apk/lib/$ABI/libclassicube.so" \
  $SYS/libEGL.so $SYS/libGLESv2.so $SYS/liblog.so -lm

echo "== Compiling Java code"
javac --release 8 -classpath "$JAR" -d "$OUT/classes" $APP/java/com/classicube/*.java
d8 --min-api 21 --lib "$JAR" --output "$OUT/apk" $(find "$OUT/classes" -name '*.class')

echo "== Packaging"
# Own package ID and name, so it installs next to ClassiCube
sed -e 's/com\.classicube\.android\.client/com.earthcube.android.client/g' \
    -e 's/android:label="ClassiCube"/android:label="EarthCube"/g' \
    $APP/AndroidManifest.xml > "$OUT/AndroidManifest.xml"
aapt package -f -M "$OUT/AndroidManifest.xml" -S $APP/res -I "$JAR" -F "$OUT/unsigned.apk"
(cd "$OUT/apk" && zip -qr ../unsigned.apk classes.dex lib)
zipalign -p -f 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"

[ -f "$KEY" ] || keytool -genkeypair -keystore "$KEY" -storepass android -keypass android \
  -alias key -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=EarthCube"
apksigner sign --ks "$KEY" --ks-pass pass:android --out EarthCube.apk "$OUT/aligned.apk"

echo "== Done: $PWD/EarthCube.apk"
