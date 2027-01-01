# Bulk URL Status Checker: Redirects & Broken Links

Check a list of URLs for HTTP status, redirect chain, final URL and response time. Finds 404s and 5xx. Honours robots.txt. Pay per URL; timeouts are free.

[View this Actor on Apify Store](https://apify.com/flintlike_settee/bulk-url-status-checker) for its full input schema, output fields and current pricing.

Run from the repository root:

```bash
python actors/bulk-url-status-checker/example.py
# or
bash actors/bulk-url-status-checker/run.sh
```

Change `RUN_INPUT` in `example.py`, or edit `input.json` for the curl example. Each row contains statusCode, finalUrl, redirectChain and responseTimeMs.
