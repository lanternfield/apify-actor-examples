# Sitemap URL Extractor: Nested Sitemaps to JSON/CSV

Extract every URL from a sitemap.xml and nested sitemap indexes, with lastmod, changefreq and priority. Finds sitemaps via robots.txt. Pay per URL extracted.

[View this Actor on Apify Store](https://apify.com/flintlike_settee/sitemap-url-extractor) for its full input schema, output fields and current pricing.

Run from the repository root:

```bash
python actors/sitemap-url-extractor/example.py
# or
bash actors/sitemap-url-extractor/run.sh
```

Change `RUN_INPUT` in `example.py`, or edit `input.json` for the curl example. Each row contains a url and, when available, lastmod, changefreq and priority.
