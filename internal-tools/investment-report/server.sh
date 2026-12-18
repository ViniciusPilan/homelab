#!/bin/bash


set -euo pipefail


function server {
    python3 -m http.server 8888
}

server
