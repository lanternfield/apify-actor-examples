# Apify Actor examples

Small examples for running the public Apify Actors of `flintlike_settee` (https://apify.com/flintlike_settee) with Python and curl.

Disclosure: this repository is maintained by the publisher of these Actors. The Actors are paid (pay per event), and the publisher earns fees when they run.

| Actor | Examples |
| --- | --- |
| [Bulk Image Compressor & Converter: WebP, AVIF, JPEG](https://apify.com/flintlike_settee/bulk-image-compressor) | [Python](actors/bulk-image-compressor/example.py) · [curl](actors/bulk-image-compressor/run.sh) |
| [Bulk On-Page SEO Audit: Titles, Meta, H1, Canonical](https://apify.com/flintlike_settee/bulk-on-page-seo-audit) | [Python](actors/bulk-on-page-seo-audit/example.py) · [curl](actors/bulk-on-page-seo-audit/run.sh) |
| [Bulk URL Status Checker: Redirects & Broken Links](https://apify.com/flintlike_settee/bulk-url-status-checker) | [Python](actors/bulk-url-status-checker/example.py) · [curl](actors/bulk-url-status-checker/run.sh) |
| [Merge Datasets & Remove Duplicates: Dedupe, Filter, CSV/JSON](https://apify.com/flintlike_settee/dataset-merge-dedupe) | [Python](actors/dataset-merge-dedupe/example.py) · [curl](actors/dataset-merge-dedupe/run.sh) |
| [Domain Availability Checker (RDAP)](https://apify.com/flintlike_settee/domain-availability-checker-rdap) | [Python](actors/domain-availability-checker-rdap/example.py) · [curl](actors/domain-availability-checker-rdap/run.sh) |
| [Image to Text OCR: Extract Text from Image URLs in Bulk](https://apify.com/flintlike_settee/image-ocr-bulk) | [Python](actors/image-ocr-bulk/example.py) · [curl](actors/image-ocr-bulk/run.sh) |
| [PDF Text Extractor with Metadata](https://apify.com/flintlike_settee/pdf-text-extractor) | [Python](actors/pdf-text-extractor/example.py) · [curl](actors/pdf-text-extractor/run.sh) |
| [Sitemap URL Extractor: Nested Sitemaps to JSON/CSV](https://apify.com/flintlike_settee/sitemap-url-extractor) | [Python](actors/sitemap-url-extractor/example.py) · [curl](actors/sitemap-url-extractor/run.sh) |
| [Website Screenshot API: Bulk URLs to PNG, JPEG, WebP](https://apify.com/flintlike_settee/website-screenshot-api) | [Python](actors/website-screenshot-api/example.py) · [curl](actors/website-screenshot-api/run.sh) |

## Setup

You need Python 3.11 or later for the Python examples, or Bash, curl and jq for the curl examples.

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
export APIFY_TOKEN="<YOUR_API_TOKEN>"
```

Replace `<YOUR_API_TOKEN>` with your own token from [Apify Console → Settings → API & Integrations](https://console.apify.com/settings/integrations). Do not commit your token.

## Run an example

From the repository root:

```bash
python actors/website-screenshot-api/example.py
```

or:

```bash
bash actors/website-screenshot-api/run.sh
```

Both print the resulting dataset as JSON. Each Actor folder has a README explaining which values to change.

## Costs and limits

Running an example starts a paid Actor run on your Apify account. Each example sets `maxTotalChargeUsd` to $0.05, which is enough for the small sample inputs. If you increase the input size, check the Actor's pricing and adjust the limit.

A successful run can still contain individual rows that report an error, so check each row. Images and files are stored in the run's key-value store; open the run on Apify Console to see them. Storage retention depends on your Apify plan.

Only use URLs and files you are allowed to process. The examples leave each Actor's default robots.txt settings unchanged.

## Checks

GitHub Actions lints and compiles the Python examples. It does not run any Actor and does not need a token.

```bash
pip install -r requirements-dev.txt
ruff check .
python -m compileall -q actors
```

## License

The example code in this repository is released under the [MIT License](LICENSE). The Actors themselves run as hosted services on Apify.
