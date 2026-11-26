#!/usr/bin/env bash
set -euo pipefail

# MSYS2 Bash launched from PowerShell may lack GCC and coreutils on PATH.
if [[ -x /ucrt64/bin/g++.exe ]]; then
    export PATH="/ucrt64/bin:/usr/bin:$PATH"
fi

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source_file="$script_dir/../exercises/pearson_problem.cpp"
results_dir="$script_dir/../results"

mkdir -p -- "$results_dir"
timestamp="$(date +'%Y%m%d_%H%M%S')"
build_dir="$(mktemp -d "$results_dir/.pearson-build-XXXXXX")"
trap 'rm -f -- "$build_dir/pearson.exe"; rmdir -- "$build_dir"' EXIT
binary="$build_dir/pearson.exe"
log_file="$(mktemp --suffix=.txt "$results_dir/pearson_${timestamp}_XXXXXX")"

run_pearson() {
    printf 'Started: %s\n' "$(date +'%Y-%m-%d %H:%M:%S %z')"
    printf 'Source: %s\n\n' "$source_file"

    printf '%s\n' '--- Compile ---'
    local status=0
    "${CXX:-g++}" -o "$binary" "$source_file" || status=$?
    printf 'Compile exit code: %s\n' "$status"
    if (( status != 0 )); then
        return "$status"
    fi

    printf '\n%s\n' '--- Run ---'
    "$binary" || status=$?
    printf 'Run exit code: %s\n' "$status"
    return "$status"
}

printf 'Log: %s\n' "$log_file"
run_pearson 2>&1 | tee -- "$log_file"
