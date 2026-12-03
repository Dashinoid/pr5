#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export LC_ALL=C
awk -f task1.awk text.txt > result.txt
awk -f task2.awk query2 > task2_result.txt
awk -f task3.awk query3 > task3_result.txt
