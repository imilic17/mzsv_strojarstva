#!/usr/bin/env python3
"""
Pseudonimizacija radova ucenika prije slanja umjetnoj inteligenciji.

Ulaz:  mapa u kojoj je svaka PODMAPA nazvana po imenu ucenika,
       a unutar nje su PDF-ovi (i eventualno druge datoteke).
Izlaz: kopija te mape u kojoj su imena zamijenjena oznakama (U01, U02, ...)
         - u nazivima mapa i datoteka
         - unutar samog teksta PDF-ova (prava redakcija - tekst se uklanja)
Plus:  CSV tablica mapiranja (oznaka -> pravo ime) koja se NIKAD ne salje AI-u.

Pokretanje:
    python pseudonimiziraj.py zadaci zadaci_pseudo
    python pseudonimiziraj.py zadaci zadaci_pseudo -m mapiranje.csv
"""

import argparse
import csv
import re
import shutil
import sys
import unicodedata
from pathlib import Path

try:
    import fitz  # PyMuPDF
except ImportError:
    print("Nedostaje PyMuPDF. Instaliraj sa:  pip install pymupdf", file=sys.stderr)
    sys.exit(1)


def name_variants(name: str):
    """Varijante imena za pretragu: cijelo ime, obrnuto, pojedini dijelovi."""
    name = name.strip()
    parts = [p for p in re.split(r"[\s_]+", name) if len(p) >= 3]
    variants = set()
    if name:
        variants.add(name)
    if len(parts) >= 2:
        variants.add(" ".join(parts))
        variants.add(" ".join(reversed(parts)))
    variants.update(parts)
    out = set()
    for v in variants:
        out.update({v, v.lower(), v.upper(), v.title()})
    return sorted((v for v in out if v.strip()), key=len, reverse=True)


def _norm(s: str) -> str:
    """Mala slova bez dijakritika (Maric == Maric, Covic == Covic)."""
    s = s.replace("\u0111", "d").replace("\u0110", "D")  # d s crtom
    s = unicodedata.normalize("NFKD", s)
    s = "".join(c for c in s if not unicodedata.combining(c))
    return s.casefold().strip()


def name_tokens(name: str):
    """Normalizirani dijelovi imena (npr. {'ivan','horvat'})."""
    return {_norm(t) for t in re.split(r"[\s_]+", name) if len(t) >= 3}


def redact_pdf(src_pdf: Path, dst_pdf: Path, name: str, code: str) -> int:
    """Ukloni pojave imena iz PDF-a i zamijeni ih oznakom. Vrati broj pogodaka."""
    tokens = name_tokens(name)
    doc = fitz.open(src_pdf)
    hits = 0
    for page in doc:
        rects = []
        # 1) usporedba rijec-po-rijec, neovisno o dijakriticima i velicini slova
        for w in page.get_text("words"):
            cleaned = _norm(w[4].strip(".,;:()[]{}<>\"'!?-/"))
            if cleaned and cleaned in tokens:
                rects.append(fitz.Rect(w[:4]))
        # 2) cijelo ime kao niz (ako je sve u jednom "wordu")
        for v in {name, name.title(), name.upper()}:
            rects.extend(page.search_for(v))
        for r in rects:
            page.add_redact_annot(r, text=code, fontsize=8, fill=(1, 1, 1))
            hits += 1
        if rects:
            page.apply_redactions()
    doc.set_metadata({})  # ocisti autor/naslov koji mogu sadrzavati ime
    dst_pdf.parent.mkdir(parents=True, exist_ok=True)
    doc.save(dst_pdf)
    doc.close()
    return hits


def sanitize_filename(fname: str, variants, code: str) -> str:
    new = fname
    for v in variants:  # vec sortirano od duljih prema kracima
        new = re.sub(re.escape(v), code, new, flags=re.IGNORECASE)
    return new


def main():
    ap = argparse.ArgumentParser(description="Pseudonimizacija radova ucenika.")
    ap.add_argument("ulaz", help="Mapa s podmapama nazvanim po ucenicima")
    ap.add_argument("izlaz", help="Mapa u koju se sprema pseudonimizirana kopija")
    ap.add_argument("-m", "--mapiranje", default="mapiranje.csv",
                    help="CSV s mapiranjem oznaka->ime (default: mapiranje.csv)")
    ap.add_argument("-p", "--prefiks", default="U", help="Prefiks oznake (default: U)")
    ap.add_argument("--force", action="store_true",
                    help="Prepisi izlaznu mapu ako vec postoji")
    args = ap.parse_args()

    ulaz, izlaz = Path(args.ulaz), Path(args.izlaz)
    if not ulaz.is_dir():
        print(f"Ulazna mapa ne postoji: {ulaz}", file=sys.stderr); sys.exit(1)
    if izlaz.exists():
        if args.force:
            shutil.rmtree(izlaz)
        else:
            print(f"Izlazna mapa vec postoji: {izlaz} (koristi --force)", file=sys.stderr)
            sys.exit(1)
    izlaz.mkdir(parents=True)

    ucenici = sorted((d for d in ulaz.iterdir() if d.is_dir()),
                     key=lambda p: p.name.lower())
    if not ucenici:
        print("Nema podmapa u ulaznoj mapi.", file=sys.stderr); sys.exit(1)

    mapiranje = []
    upozorenja = []
    for i, mapa in enumerate(ucenici, start=1):
        code = f"{args.prefiks}{i:02d}"
        ime = mapa.name
        variants = name_variants(ime)
        cilj = izlaz / code
        for src in sorted(mapa.rglob("*")):
            rel = src.relative_to(mapa)
            rel_clean = Path(*[sanitize_filename(p, variants, code) for p in rel.parts])
            dst = cilj / rel_clean
            if src.is_dir():
                dst.mkdir(parents=True, exist_ok=True)
                continue
            if src.suffix.lower() == ".pdf":
                h = redact_pdf(src, dst, ime, code)
                status = f"redakcija ({h} pojava imena)"
                if h == 0:
                    status += "  <-- PROVJERI: ime nije pronadeno u tekstu!"
                    upozorenja.append(f"{code}: {rel} (0 pogodaka)")
                print(f"  {code}  {rel}  -> {status}")
            else:
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(src, dst)
                print(f"  {code}  {rel}  -> kopirano (ne-PDF, provjeri rucno)")
        mapiranje.append((code, ime, str(mapa)))

    with open(args.mapiranje, "w", newline="", encoding="utf-8-sig") as f:
        w = csv.writer(f)
        w.writerow(["oznaka", "ime", "izvorni_put"])
        w.writerows(mapiranje)

    print(f"\nGotovo. {len(mapiranje)} ucenika.")
    print(f"Pseudonimizirani radovi:  {izlaz}")
    print(f"Tablica mapiranja (DRZI LOKALNO, NE SALJI AI-u):  {args.mapiranje}")
    if upozorenja:
        print("\nUPOZORENJA (rucno provjeri ove PDF-ove):")
        for u in upozorenja:
            print("  - " + u)


if __name__ == "__main__":
    main()
