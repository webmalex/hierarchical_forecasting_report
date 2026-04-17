import urllib.request, os, zipfile, io

os.makedirs("fonts", exist_ok=True)

# Inter — статичные TTF из официального релиза
print("Downloading Inter...")
with urllib.request.urlopen("https://github.com/rsms/inter/releases/download/v4.1/Inter-4.1.zip") as r:
    zdata = r.read()
with zipfile.ZipFile(io.BytesIO(zdata)) as z:
    for weight, name in [("Regular","Inter-Regular"), ("SemiBold","Inter-SemiBold"), ("Bold","Inter-Bold")]:
        src = f"extras/ttf/Inter-{weight}.ttf"
        with z.open(src) as src_f, open(f"fonts/{name}.ttf", "wb") as dst:
            dst.write(src_f.read())
        print(f"  fonts/{name}.ttf")

# DM Sans — из fontsource (прямые бинарные ссылки)
base = "https://cdn.jsdelivr.net/npm/@fontsource/dm-sans@5.0.14/files"
for url_name, file_name in [
    ("dm-sans-latin-400-normal.woff2", None),  # skip woff2
]:
    pass

import urllib.request
for weight, fname in [("400","DMSans-Regular"), ("600","DMSans-SemiBold"), ("700","DMSans-Bold")]:
    url = f"https://cdn.jsdelivr.net/npm/@fontsource-variable/dm-sans@5.0.5/files/dm-sans-latin-wght-normal.woff2"
    # Use TTF from google-webfonts-helper
    url = f"https://gwfh.mranftl.com/api/fonts/dm-sans?download=zip&subsets=latin&variants={weight}&formats=ttf"
    print(f"Downloading DM Sans {weight}...")
    with urllib.request.urlopen(url) as r:
        zdata = r.read()
    with zipfile.ZipFile(io.BytesIO(zdata)) as z:
        names = z.namelist()
        print(f"  zip contains: {names}")
        with z.open(names[0]) as src_f, open(f"fonts/{fname}.ttf", "wb") as dst:
            dst.write(src_f.read())
        print(f"  fonts/{fname}.ttf")

print("Done!")