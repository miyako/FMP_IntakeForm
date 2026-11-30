#!/usr/bin/env python3
"""Build Resources/seed.json from the FileMaker dump (survey/fmp.json).

Run:  python3 scripts/build_seed.py

Input : survey/fmp.json  -- fmp2json dump of fm/問診票作成ツール.fmp12
Output: Resources/seed.json, Resources/logo.jpg

- Strips FileMaker Private Use Area characters (U+E000-U+F8FF).
- Keeps the original FileMaker UUIDs verbatim in fmID / fk* columns;
  the 4D import method (SeedDatabase) resolves them to longint IDs.
- Records whose FileMaker FK points at a deleted parent keep the verbatim
  UUID and get a resolved ID of 0 (orphan rows exist in the source data).
"""
import base64
import json
import os
import re
import sys

PUA = re.compile("[\ue000-\uf8ff]")


def clean(value):
    if isinstance(value, str):
        return PUA.sub("", value)
    return value


def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    src = os.path.join(root, "survey", "fmp.json")
    if not os.path.exists(src):
        sys.exit("survey/fmp.json not found -- see README (4dfmp12 dump step)")
    with open(src, encoding="utf-8") as fh:
        tables = {t["name"]: t for t in json.load(fh)}

    def rows(name, keep):
        cols = [c["name"] for c in tables[name]["columns"]]
        out = []
        for row in tables[name]["values"]:
            rec = {}
            for col in cols:
                if col in keep:
                    rec[col] = clean(row.get(col))
            out.append(rec)
        return out

    seed = {
        "settings": rows("tbl_問診票作成ツール", ["PrimaryKey", "スタッフ確認コード", "MainHTML"])[0],
        "forms": rows("tbl_問診票", ["PrimaryKey", "タイトル"]),
        "questions": rows("tbl_質問", ["PrimaryKey", "fk問診票", "タイプ", "質問", "選択項目", "並び順"]),
        "items": rows("tbl_質問細目", ["PrimaryKey", "項目名", "fk質問"]),
        "results": rows("tbl_結果", ["PrimaryKey", "名前", "患者ID", "fk問診票", "fk質問"]),
        "answers": rows("tbl_回答", ["PrimaryKey", "回答", "fk結果", "fk質問", "質問作成スタンプ"]),
    }

    # numeric order field: keep null when absent
    for q in seed["questions"]:
        q["並び順"] = int(q["並び順"]) if q["並び順"] not in (None, "") else None

    logo = tables["tbl_問診票作成ツール"]["values"][0].get("logo")
    if logo:
        with open(os.path.join(root, "Resources", "logo.jpg"), "wb") as fh:
            fh.write(base64.b64decode(logo))

    os.makedirs(os.path.join(root, "Resources"), exist_ok=True)
    with open(os.path.join(root, "Resources", "seed.json"), "w", encoding="utf-8") as fh:
        json.dump(seed, fh, ensure_ascii=False, indent=1)

    counts = {k: len(v) for k, v in seed.items() if k != "settings"}
    print("seed.json written:", counts)


if __name__ == "__main__":
    main()
