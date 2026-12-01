$ErrorActionPreference = "Stop"
$ID = Read-Host "Mod ID (lowercase-dashes, e.g. rainbow-clock)"
$NAME = Read-Host "Mod Name (e.g. Rainbow Clock)"
$AUTHOR = Read-Host "Your GitHub Username"
$VER = Read-Host "Version [1.0]"; if ([string]::IsNullOrWhiteSpace($VER)) { $VER = "1.0" }
$DESC = Read-Host "Short Description"

New-Item -ItemType Directory -Force -Path "mods" | Out-Null
$ModFile = "mods\$ID.js"
if (-not (Test-Path $ModFile)) {
@"
(function(){
  // Write your Beandroid OS mod code here!
  // Available globals: document, window.Beandroid, toast("message")
  toast('$NAME v$VER loaded!');
})();
"@ | Set-Content -Encoding UTF8 $ModFile
  Write-Host "✅ Created starter script: $ModFile"
}

$d = [char]46
$Url = "https://raw${d}githubusercontent${d}com/kikibeaniambean/BeandroidMods/main/mods/$ID.js"
$List = @(Get-Content "mods\index.json" -Raw | ConvertFrom-Json | Where-Object { $_.id -ne $ID })
$List += [PSCustomObject]@{ id = $ID; name = $NAME; author = $AUTHOR; version = $VER; desc = $DESC; codeUrl = $Url }
$List | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 "mods\index.json"
Write-Host "✅ Registered '$NAME' in mods\index.json!"

if (Get-Command gh -ErrorAction SilentlyContinue) {
  $PR = Read-Host "Create branch & open GitHub Pull Request now? [y/N]"
  if ($PR -match "^[Yy]$") {
    git checkout -b "mod-$ID"
    git add $ModFile "mods\index.json"
    git commit -m "Add mod: $NAME ($ID)"
    git push -u origin "mod-$ID"
    gh pr create --fill
  }
}
