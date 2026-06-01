#!/usr/bin/env python3
"""
Povezivanje rezultata (ocjena / komentara) natrag s pravim imenima ucenika.

Ulaz:  - tablica mapiranja (mapiranje.csv) iz koraka pseudonimizacije
        - CSV s rezultatima u kojem jedan stupac sadrzi oznaku (U01, U02, ...)
Izlaz: CSV u koji je dodan stupac s pravim imenom ucenika.

Pokretanje:
    python povezi.py mapiranje.csv ocjene.csv konacno.csv
    python povezi.py mapiranje.csv ocjene.csv konacno.csv -s oznaka
"""

import argparse
import csv
import sys


def main():
    ap = argparse.ArgumentParser(description="Vrati prava imena u rezultate.")
    ap.add_argument("mapiranje", help="CSV mapiranja (oznaka,ime,...)")
    ap.add_argument("rezultati", help="CSV s rezultatima ocjenjivanja")
    ap.add_argument("izlaz", help="Izlazni CSV s dodanim imenima")
    ap.add_argument("-s", "--stupac", default="oznaka",
                    help="Naziv stupca s oznakom u rezultatima (default: oznaka)")
    args = ap.parse_args()

    code2name = {}
    with open(args.mapiranje, encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            code2name[row["oznaka"].strip()] = row["ime"]

    with open(args.rezultati, encoding="utf-8-sig", newline="") as f:
        reader = csv.DictReader(f)
        if reader.fieldnames is None or args.stupac not in reader.fieldnames:
            print(f"Stupac '{args.stupac}' nije pronaden. "
                  f"Dostupni stupci: {reader.fieldnames}", file=sys.stderr)
            sys.exit(1)
        fields = list(reader.fieldnames)
        rows = list(reader)

    if "ime" not in fields:
        fields.insert(fields.index(args.stupac) + 1, "ime")

    nepoznato = 0
    for row in rows:
        code = (row.get(args.stupac) or "").strip()
        ime = code2name.get(code)
        if ime is None:
            nepoznato += 1
        row["ime"] = ime or "(NEPOZNATO)"

    with open(args.izlaz, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        w.writerows(rows)

    print(f"Spremljeno: {args.izlaz} ({len(rows)} redaka)")
    if nepoznato:
        print(f"Upozorenje: {nepoznato} oznaka nije pronadeno u mapiranju.",
              file=sys.stderr)


if __name__ == "__main__":
    main()
