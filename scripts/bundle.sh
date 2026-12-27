#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ "$#" -eq 0 ]]; then
  swift build -c release --product Snag
  executable="$(swift build -c release --show-bin-path)/Snag"
else
  executable="$1"
fi
app="dist/Snag.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/Demo"
cp "$executable" "$app/Contents/MacOS/Snag"
cp -R "$(dirname "$executable")/Snag_PerchCore.bundle" "$app/Contents/Resources/"
cp Demo/cart.ts Demo/cartView.tsx "$app/Contents/Resources/Demo/"
cp media/Snag.icns "$app/Contents/Resources/Snag.icns"
cp docs/vendor/babel-parser-LICENSE.txt "$app/Contents/Resources/"
cat > "$app/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Snag</string>
<key>CFBundleDisplayName</key><string>Snag</string>
<key>CFBundleExecutable</key><string>Snag</string>
<key>CFBundleIconFile</key><string>Snag</string>
<key>CFBundleIdentifier</key><string>io.github.salmanfariz-26.Snag</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleVersion</key><string>42</string>
<key>CFBundleShortVersionString</key><string>3.9.0</string>
<key>LSUIElement</key><true/>
<key>NSHighResolutionCapable</key><true/>
<key>LSMinimumSystemVersion</key><string>14.0</string>
</dict></plist>
PLIST
/usr/bin/codesign --force --sign - "$app"
/usr/bin/codesign --verify --strict "$app"
printf 'Built %s\n' "$PWD/$app"
