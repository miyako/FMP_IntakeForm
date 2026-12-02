# FMP_IntakeForm — 問診票作成ツール (4D版)

A 4D port of the Claris/FileMaker sample
[問診票作成ツール](https://content.claris.com/japps/0128) (patient intake
form tool).

A patient-intake questionnaire app: staff pick a 問診票 (questionnaire
form), the patient fills it in an embedded web view, and the answers are
stored back into the database. 管理者モード edits the questionnaires and
browses the results.

## Requirements

- 4D 20 R5 or later (developed and tested with 21.2 LTS)
- macOS or Windows

## Running

Open `Project/IntakeForm.4DProject` with 4D. On first launch the app seeds
its data file from `Resources/seed.json` (the original FileMaker sample's
records, dumped with `fmp2json`): 4 問診票, 23 質問, 74 質問細目, 5 結果,
69 回答, and the settings row that carries the web-page template and logo.

- **ホーム** — pick a questionnaire (double-click) to open the answer sheet.
- **設定** — 管理者モード (staff code; the sample data sets none, so the
  prompt accepts anything): edit questionnaires, browse 結果.

## Layout

```
Project/            4D project (catalog, methods, forms)
Resources/          seed.json + logo.jpg (first-run seed)
Documentation/      PORT-NOTES.md — mapping decisions and chokepoints
scripts/            build_seed.py — regenerates Resources/seed.json from the fmptools dump
fm/, survey/        original FileMaker source + fmp2json dump (not needed to run)
```

The `fm/` and `survey/` folders are the survey material the port was built
from; they are gitignored — see `Documentation/PORT-NOTES.md` for the full
mapping and the list of 4D-vs-FileMaker chokepoints hit on the way.

## Screenshots

Captured with 4D 21.2 on macOS (OCR-verified against the FileMaker
original's strings); see `Documentation/screenshots/`.

![回答フォーム](<Documentation/screenshots/answer.png>)
![ホーム](<Documentation/screenshots/home.png>)
![管理者モード](<Documentation/screenshots/admin.png>)

## Original

© 2025 Claris International Inc. — FileMaker sample 「問診票作成ツール」.
This port keeps the original's data, page template and logo; the 4D
implementation is new.
