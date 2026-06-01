# Pseudonimizacija radova učenika za rad s AI-em

Cilj: ono što napušta tvoj laptop (ide Claude Codeu / AI-u) ne sadrži imena
učenika, ali ti na kraju i dalje možeš svaki rad i ocjenu povezati s pravim
učenikom — preko tablice mapiranja koja **ostaje samo kod tebe**.

## Što ti treba (jednom)

```bash
pip install pymupdf
```

## Kako trebaju izgledati mape (ulaz)

Svaka podmapa je nazvana po učeniku, a u njoj su PDF-ovi:

```
zadaci/
├── Ivan Horvat/
│   └── zadaca1.pdf
├── Marko Marić/
│   └── rad.pdf
└── Đorđe Žužić/
    └── zadatak.pdf
```

---

## Korak 1 — Pseudonimiziraj

```bash
python pseudonimiziraj.py zadaci zadaci_pseudo -m mapiranje.csv
```

Što radi:
- stvara `zadaci_pseudo/` s mapama `U01`, `U02`, `U03` … umjesto imena;
- **iz teksta PDF-ova uklanja imena** (prava redakcija — tekst se briše, ne samo
  prekriva) i upisuje oznaku (npr. `U01`); radi i s hrvatskim dijakriticima
  (č, ć, š, ž, đ) i neovisno o velikim/malim slovima;
- briše ime iz naziva datoteka i iz PDF metapodataka (autor/naslov);
- stvara `mapiranje.csv` s vezom `oznaka → ime`.

Provjeri ispis: ako uz neki PDF piše `0 pojava imena`, znači da ime nije nađeno
u tekstu — taj rad otvori i provjeri ručno (vidi „Ograničenja" dolje).

**`mapiranje.csv` je osjetljiv — drži ga lokalno i NIKADA ga ne šalji AI-u.**

## Korak 2 — Ispravljanje AI-em

Claude Codeu / AI-u daješ **samo mapu `zadaci_pseudo/`**. Reci mu da rezultate
spremi u CSV s prvim stupcem `oznaka`, npr.:

> Pregledaj radove u mapama U01, U02, … i za svaki upiši redak u `ocjene.csv`
> sa stupcima: `oznaka,ocjena,komentar`. Koristi oznaku iz naziva mape.

Dobiješ npr. `ocjene.csv`:

```
oznaka,ocjena,komentar
U01,4,Dobro riješeno
U02,5,Odlično
```

## Korak 3 — Poveži natrag s imenima

```bash
python povezi.py mapiranje.csv ocjene.csv konacno.csv
```

Dobiješ `konacno.csv` s dodanim stupcem `ime`:

```
oznaka,ime,ocjena,komentar
U01,Ivan Horvat,4,Dobro riješeno
U02,Marko Marić,5,Odlično
```

Ako tvoj stupac s oznakom nije „oznaka", reci koji je:
`python povezi.py mapiranje.csv ocjene.csv konacno.csv -s sifra`

---

## Ograničenja (dobro je znati)

- **Skenirani PDF-ovi** (slika bez tekstualnog sloja): redakcija ih ne hvata jer
  nemaju tekst. Takve prvo prepusti OCR-u ili ih izuzmi.
- **Padeži:** hvata se ime u obliku iz naziva mape („Ivan", „Horvat"). Ako se u
  radu pojavi „Ivanu", „Horvata" i slično, to neće biti uhvaćeno — zato barem
  jedan rad po razredu otvori i provjeri.
- Skripta **kopira**, ne briše originale — `zadaci/` ostaje netaknut.

## Privatnost na strani AI-a (preporuka)

- Ako koristiš Claude Code preko Free/Pro/Max računa, u
  `claude.ai/settings/data-privacy-controls` **isključi** opciju korištenja
  podataka za treniranje (tad je zadržavanje 30 dana, bez treniranja).
- Za rad sa stvarnim podacima učenika najčišći je komercijalni API ključ,
  idealno s „zero data retention".
- Sve ovo dogovori i sa službenikom za zaštitu podataka (DPO) škole — odluku o
  korištenju AI-a za radove učenika formalno pokriva škola kao voditelj obrade.
