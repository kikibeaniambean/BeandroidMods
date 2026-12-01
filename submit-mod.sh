#!/usr/bin/env bash
set -e
read -rp "Mod ID (lowercase-dashes, e.g. rainbow-clock): " ID
read -rp "Mod Name (e.g. Rainbow Clock): " NAME
read -rp "Your GitHub Username: " AUTHOR
read -rp "Version [1.0]: " VER; VER="${VER:-1.0}"
read -rp "Short Description: " DESC

mkdir -p mods
MOD_FILE="mods/${ID}.js"
if [ ! -f "$MOD_FILE" ]; then
  cat << EOF > "$MOD_FILE"
(function(){
  // Write your Beandroid OS mod code here!
  // Available globals: document, window.Beandroid, toast("message")
  toast('${NAME} v${VER} loaded!');
})();
EOF
  echo "✅ Created starter script: $MOD_FILE"
fi

python3 - "$ID" "$NAME" "$AUTHOR" "$VER" "$DESC" << 'PY'
import json, sys
mid, name, author, ver, desc = sys.argv[1:6]
d = chr(46)
url = f"https://raw{d}githubusercontent{d}com/kikibeaniambean/BeandroidMods/main/mods/{mid}.js"
data = json.load(open("mods/index.json"))
data = [m for m in data if m.get("id") != mid]
data.append({"id": mid, "name": name, "author": author, "version": ver, "desc": desc, "codeUrl": url})
json.dump(data, open("mods/index.json", "w"), indent=2)
print(f"✅ Registered '{name}' in mods/index.json!")
PY

if command -v gh >/dev/null 2>&1; then
  read -rp "Create branch & open GitHub Pull Request now? [y/N]: " PR
  if [[ "$PR" =~ ^[Yy]$ ]]; then
    git checkout -b "mod-${ID}"
    git add "$MOD_FILE" mods/index.json
    git commit -m "Add mod: ${NAME} (${ID})"
    git push -u origin "mod-${ID}"
    gh pr create --fill
  fi
fi
