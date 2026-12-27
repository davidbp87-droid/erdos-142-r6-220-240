#!/bin/sh
set -e
python3 verify.py witness_220.json witness_240.json
python3 alt_verify.py witness_220.json witness_240.json
