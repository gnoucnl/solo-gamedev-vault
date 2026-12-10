#!/usr/bin/env python3
"""
Pseudo-localization: sinh locale gia de phat hien UI tran/vỡ layout truoc khi dich that.

Y tuong: thay moi ky tu bang ky tu co dau (hoac them padding) de chuoi dai hon ~30-50%,
giong nhu tieng Duc/Phan Lan/Ba Lan. Sau do chay game o locale nay va tim text bi cat.

Ho tro input:
  - JSON phang:  {"MENU_START": "Start", ...}
  - CSV 2 cot:   key,text  (co header hoac khong)
  - PO (gettext): msgid/msgstr

Cach dung:
  python pseudo_localize.py --in strings.csv --out strings_pseudo.csv
  python pseudo_localize.py --in vi.json --out qps.json --expand 0.4
  python pseudo_localize.py --in strings.csv --check      # chi bao cao do dai
  python pseudo_localize.py --in strings.csv --out qps.csv --wrap "⟦{text}⟧"

Exit code: 0 OK, 1 co chuoi vuot nguong (khi dung --check --max-ratio).
"""

import argparse
import csv
import json
import os
import re
import sys

# Ky tu thay the: giu do dai tuong duong nhung co dau -> de nhin thay text chua dich.
ACCENTS = str.maketrans({
    "a": "á", "b": "ƀ", "c": "ç", "d": "ð", "e": "é", "f": "ƒ", "g": "ĝ", "h": "ĥ",
    "i": "í", "j": "ĵ", "k": "ķ", "l": "ļ", "m": "ɱ", "n": "ñ", "o": "ó", "p": "þ",
    "q": "ǫ", "r": "ŕ", "s": "š", "t": "ţ", "u": "ú", "v": "ṽ", "w": "ŵ", "x": "ẋ",
    "y": "ý", "z": "ž",
    "A": "Á", "B": "Ɓ", "C": "Ç", "D": "Ð", "E": "É", "F": "Ƒ", "G": "Ĝ", "H": "Ĥ",
    "I": "Í", "J": "Ĵ", "K": "Ķ", "L": "Ļ", "M": "Ṁ", "N": "Ñ", "O": "Ó", "P": "Þ",
    "Q": "Ǫ", "R": "Ŕ", "S": "Š", "T": "Ţ", "U": "Ú", "V": "Ṽ", "W": "Ŵ", "X": "Ẋ",
    "Y": "Ý", "Z": "Ž",
})

PLACEHOLDER_RE = re.compile(r"\{[^}]*\}|%[0-9]*\$?[sdif@]|\[[A-Za-z_]+\]|\\n")
TAG_RE = re.compile(r"<[^>]+>|\[img\][^[]*\[/img\]")


def _segments(text):
    """Tach placeholder/tag ra de khong lam hong format string."""
    parts = []
    last = 0
    for m in PLACEHOLDER_RE.finditer(text):
        if m.start() > last:
            parts.append((text[last:m.start()], True))
        parts.append((m.group(0), False))
        last = m.end()
    if last < len(text):
        parts.append((text[last:], True))
    if not parts:
        parts = [(text, True)]
    return parts


def pseudo(text, expand=0.4, wrap=None):
    """Bien doi 1 chuoi, giu placeholder. expand = ti le do dai them (0.4 = +40%)."""
    if not text.strip():
        return text
    out = []
    for chunk, translatable in _segments(text):
        if not translatable:
            out.append(chunk)
            continue
        translated = chunk.translate(ACCENTS)
        # Them ky tu de chuoi dai hon, mo phong ngon ngu dai (Duc/Phan Lan).
        extra = max(1, int(len(chunk) * expand)) if expand > 0 else 0
        if extra and chunk.strip():
            translated += "·" * extra
        out.append(translated)
    result = "".join(out)
    if wrap:
        result = wrap.replace("{text}", result)
    return result


def load_strings(path):
    ext = os.path.splitext(path)[1].lower()
    if ext == ".json":
        with open(path, encoding="utf-8") as fh:
            data = json.load(fh)
        if not isinstance(data, dict):
            raise SystemExit("JSON phai la object phang {key: string}")
        return [(k, str(v)) for k, v in data.items()]
    if ext == ".csv":
        with open(path, encoding="utf-8-sig", newline="") as fh:
            rows = list(csv.reader(fh))
        if not rows:
            return []
        pairs = []
        start = 0
        if len(rows[0]) >= 2 and rows[0][0].strip().lower() in ("key", "id", "msgid"):
            start = 1
        for row in rows[start:]:
            if len(row) >= 2 and row[0].strip():
                pairs.append((row[0], row[1]))
        return pairs
    if ext in (".po", ".pot"):
        return _load_po(path)
    raise SystemExit(f"Khong ho tro dinh dang: {ext}")


def _load_po(path):
    pairs = []
    msgid = None
    with open(path, encoding="utf-8") as fh:
        for line in fh:
            line = line.strip()
            if line.startswith("msgid "):
                msgid = _unquote(line[6:])
            elif line.startswith("msgstr ") and msgid is not None:
                pairs.append((msgid, _unquote(line[7:])))
                msgid = None
    return pairs


def _unquote(raw):
    raw = raw.strip()
    if len(raw) >= 2 and raw[0] == '"' and raw[-1] == '"':
        raw = raw[1:-1]
    return raw.replace('\\"', '"').replace("\\n", "\n")


def save_strings(pairs, path):
    ext = os.path.splitext(path)[1].lower()
    if ext == ".json":
        with open(path, "w", encoding="utf-8") as fh:
            json.dump(dict(pairs), fh, ensure_ascii=False, indent=2)
        return
    if ext == ".csv":
        with open(path, "w", encoding="utf-8-sig", newline="") as fh:
            writer = csv.writer(fh)
            writer.writerow(["key", "text"])
            writer.writerows(pairs)
        return
    if ext in (".po", ".pot"):
        with open(path, "w", encoding="utf-8") as fh:
            for key, value in pairs:
                fh.write(f'msgid "{_escape(key)}"\nmsgstr "{_escape(value)}"\n\n')
        return
    raise SystemExit(f"Khong ho tro dinh dang output: {ext}")


def _escape(text):
    return text.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def report_lengths(pairs, max_ratio, top):
    rows = []
    for key, text in pairs:
        if not text.strip():
            continue
        visible = PLACEHOLDER_RE.sub("", TAG_RE.sub("", text))
        rows.append((len(visible), key, text))
    rows.sort(reverse=True)

    print(f"Tong chuoi: {len(rows)}")
    if rows:
        print(f"Dai nhat: {rows[0][0]} ky tu -> {rows[0][1]}")
    if max_ratio and rows:
        avg = sum(r[0] for r in rows) / len(rows)
        print(f"Trung binh: {avg:.1f} ky tu")
        print(f"Nguong canh bao: > {max_ratio * 100:.0f}% so voi trung binh")
    print(f"\nTop {min(top, len(rows))} chuoi dai nhat:")
    for length, key, text in rows[:top]:
        print(f"  {length:4d}  {key:32s} {text[:60]!r}")

    if max_ratio and rows:
        avg = sum(r[0] for r in rows) / len(rows)
        over = [r for r in rows if r[0] > avg * (1 + max_ratio)]
        if over:
            print(f"\n[WARN] {len(over)} chuoi dai hon trung binh {max_ratio:.0%} - kiem tra lai layout:")
            for length, key, _ in over[:top]:
                print(f"  {length:4d}  {key}")
            return 1
    return 0


def main():
    parser = argparse.ArgumentParser(description="Sinh/giam sat pseudo-localization cho game UI.")
    parser.add_argument("--in", dest="input", required=True, help="File nguon: .json | .csv | .po")
    parser.add_argument("--out", dest="output", help="File pseudo-locale output (cung dinh dang)")
    parser.add_argument("--expand", type=float, default=0.4, help="Ti le dai them (mac dinh 0.4 = +40%%)")
    parser.add_argument("--wrap", help='Boc chuoi, vi du "⟦{text}⟧" de thay text chua dich')
    parser.add_argument("--check", action="store_true", help="Chi bao cao do dai, khong xuat file")
    parser.add_argument("--max-ratio", type=float, default=0.0,
                        help="Canh bao chuoi dai hon trung binh X lan (vi du 1.0 = 100%%), exit 1 neu vuot")
    parser.add_argument("--top", type=int, default=10, help="So chuoi dai nhat can in")
    args = parser.parse_args()

    pairs = load_strings(args.input)
    if args.check or not args.output:
        return report_lengths(pairs, args.max_ratio, args.top)

    pseudo_pairs = [(key, pseudo(value, args.expand, args.wrap)) for key, value in pairs]
    save_strings(pseudo_pairs, args.output)
    print(f"[OK] Da ghi {len(pseudo_pairs)} chuoi -> {args.output}")
    if args.max_ratio:
        return report_lengths(pseudo_pairs, args.max_ratio, args.top)
    return 0


if __name__ == "__main__":
    sys.exit(main())
