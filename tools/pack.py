"""Pack Build/web into one HTML file. Usage: python tools/pack.py [output.html]"""
import base64, gzip, os, sys
root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(root), "CasualtiesUnknown.html")
b = os.path.join(root, "Build", "web", "Build")
head, tail = open(os.path.join(root, "tools", "template.html"), encoding="utf8").read().replace("<!--WATERMARK-->", "data:image/png;base64," + base64.b64encode(open(os.path.join(root, "tools", "watermark.png"), "rb").read()).decode()).split("<!--CHUNKS-->")
CH = 6 * 1024 * 1024  # multiple of 3 keeps every base64 chunk self-contained
with open(out, "wb") as o:
    o.write(head.encode())
    for key, f in (("loader", "web.loader.js"), ("framework", "web.framework.js"), ("wasm", "web.wasm"), ("data", "web.data")):
        raw = open(os.path.join(b, f), "rb").read()
        z = gzip.compress(raw, 6, mtime=0)
        print(f"{f}: {len(raw)/1e6:.1f} MB -> {len(z)/1e6:.1f} MB")
        for i in range(0, len(z), CH):
            o.write(b'<script type="text/plain" data-f="%s">' % key.encode() + base64.b64encode(z[i:i + CH]) + b"</script>\n")
    o.write(tail.encode())
print(out, f"{os.path.getsize(out)/1e6:.1f} MB")
