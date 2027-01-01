"""Run the dataset-merge-dedupe Actor and print its dataset.

Usage (from the repository root):
    python actors/dataset-merge-dedupe/example.py
"""

import json
import os
from decimal import Decimal

from apify_client import ApifyClient

ACTOR_ID = "flintlike_settee/dataset-merge-dedupe"
RUN_INPUT = {
    "items": [
        {"id": 1, "name": "First sample"},
        {"id": 2, "name": "Second sample"},
        {"id": 1, "name": "Duplicate sample"},
    ],
    "dedupeBy": ["id"],
}


def main():
    token = os.environ.get("APIFY_TOKEN") or "<YOUR_API_TOKEN>"
    if token == "<YOUR_API_TOKEN>":
        raise SystemExit("Set APIFY_TOKEN or replace <YOUR_API_TOKEN> with your token.")

    client = ApifyClient(token)
    run = client.actor(ACTOR_ID).call(
        run_input=RUN_INPUT,
        max_total_charge_usd=Decimal("0.05"),
    )
    if run is None:
        raise SystemExit("The Actor did not return a run.")

    print(f"Run: https://console.apify.com/actors/runs/{run.id}")
    items = list(client.dataset(run.default_dataset_id).iterate_items())
    print(json.dumps(items, indent=2, ensure_ascii=False))
    if run.status != "SUCCEEDED":
        raise SystemExit(f"Run finished with status {run.status}.")


if __name__ == "__main__":
    main()
