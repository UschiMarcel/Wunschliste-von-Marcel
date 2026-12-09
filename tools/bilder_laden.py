"""Laedt die Produktbilder aus bilder-quellen.json und legt sie als JPG in .bilder/ ab.
Laeuft per GitHub Action. Vorhandene Bilder werden nicht erneut geladen."""
import io, json, pathlib, urllib.request
from PIL import Image

ROOT = pathlib.Path(__file__).resolve().parent.parent
ZIEL = ROOT / ".bilder"
ZIEL.mkdir(exist_ok=True)
quellen = json.loads((ROOT / "bilder-quellen.json").read_text(encoding="utf-8"))
UA = "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36"
fehler = []
for name, url in quellen.items():
    datei = ZIEL / f"{name}.jpg"
    if datei.exists():
        continue
    try:
        req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": "image/*,*/*"})
        bild = Image.open(io.BytesIO(urllib.request.urlopen(req, timeout=30).read()))
        bild.load()
        if bild.mode in ("RGBA", "LA", "P"):
            bild = bild.convert("RGBA")
            weiss = Image.new("RGB", bild.size, (255, 255, 255))
            weiss.paste(bild, mask=bild.split()[-1])
            bild = weiss
        else:
            bild = bild.convert("RGB")
        bild.thumbnail((1000, 1000))
        bild.save(datei, "JPEG", quality=84, optimize=True, progressive=True)
        print(f"ok      {name}")
    except Exception as e:
        fehler.append(name)
        print(f"FEHLER  {name}: {e}")
print(f"{len(quellen) - len(fehler)} von {len(quellen)} Bildern vorhanden.")
if fehler:
    print("Fehlgeschlagen:", ", ".join(fehler))
