# Merge Datasets & Remove Duplicates: Dedupe, Filter, CSV/JSON

Merge Apify datasets, CSV and JSON files and remove duplicates by any field. Filter rows and keep only new ones. Pay per row kept; duplicates are free.

[View this Actor on Apify Store](https://apify.com/flintlike_settee/dataset-merge-dedupe) for its full input schema, output fields and current pricing.

Run from the repository root:

```bash
python actors/dataset-merge-dedupe/example.py
# or
bash actors/dataset-merge-dedupe/run.sh
```

Change `RUN_INPUT` in `example.py`, or edit `input.json` for the curl example. Removes duplicate rows by id. The first row with each id is kept.
