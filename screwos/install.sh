#!/bin/sh
# Usage: screwos/install.sh path/to/kryoffice.deb
set -e
sudo apt-get install -y "$(realpath "$1")"
sudo sh "$(dirname "$0")/set-default.sh"
