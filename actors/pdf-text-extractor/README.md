# PDF Text Extractor with Metadata

Extract embedded text from PDF URLs page by page, with title, author and dates. Page ranges supported. No OCR. $0.003 per PDF with text; failed PDFs are free.

[View this Actor on Apify Store](https://apify.com/flintlike_settee/pdf-text-extractor) for its full input schema, output fields and current pricing.

Run from the repository root:

```bash
python actors/pdf-text-extractor/example.py
# or
bash actors/pdf-text-extractor/run.sh
```

Change `RUN_INPUT` in `example.py`, or edit `input.json` for the curl example. Extracts embedded text from the PDF. It does not perform OCR on scanned documents.
