#!/bin/bash
set -euo pipefail
mkdir -p /logs/verifier
python /tests/evaluate.py
