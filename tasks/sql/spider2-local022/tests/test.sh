#!/bin/bash
set -euo pipefail
mkdir -p /logs/verifier
python /tests/evaluate.py > /logs/verifier/evaluation.log
tail -n 1 /logs/verifier/evaluation.log > /logs/verifier/reward.txt
