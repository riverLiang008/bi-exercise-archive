#!/usr/bin/env bash
set -euo pipefail

if [[ -x /ucrt64/bin/g++.exe ]]; then
    export PATH="/ucrt64/bin:/usr/bin:$PATH"
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source_file="$script_dir/../exercises/fourth_most_frequent.cpp"
results_dir="$script_dir/../results"

mkdir -p -- "$results_dir"
timestamp="$(date +'%Y%m%d_%H%M%S')"
build_dir="$(mktemp -d "$results_dir/.fourth-build-XXXXXX")"
binary="$build_dir/fourth_most_frequent.exe"
trap 'rm -f -- "$binary"; rmdir -- "$build_dir"' EXIT
log_file="$(mktemp --suffix=.txt "$results_dir/fourth_most_frequent_${timestamp}_XXXXXX")"

{
    "${CXX:-g++}" -std=c++17 -o "$binary" "$source_file" &&
        "$binary"
} 2>&1 | tee -- "$log_file"
