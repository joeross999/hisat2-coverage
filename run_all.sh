#!/bin/bash
set -eu

cd "$(dirname "$0")"
export PATH="$PWD/hisat2:$PATH"

./sampler.sh
./create_indexes.sh > create_indexes.log 2>&1
./aligner.sh
./run_scorer.sh
