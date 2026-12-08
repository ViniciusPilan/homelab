#!/bin/bash


set -euo pipefail


function scrapper {
    local TARGETS="bdrs commodities crypto currencies fiis stock"

    for target in $TARGETS; do
        echo "Scrapping $target"
        python3 extractor/$target/main.py;
    done
}

function server {
    python3 -m http.server 8888
}

function main {
    scrapper
    server
}

main
