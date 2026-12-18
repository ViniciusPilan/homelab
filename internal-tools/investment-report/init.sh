#!/bin/bash


set -euo pipefail


function main {
    bash scrapper.sh
    bash server.sh
}

main
