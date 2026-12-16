#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Package a sample for its release: out/<id>-<version>.tar.gz, built by the curator's own
# packer, which gives the same bytes from the same folder every time and runs the check
# the catalogue runs. Needs gexis-curator installed (pip install gexis-curator from its
# repository) for `python -m gexis_curator.packages`.
#   ./package.sh sample-short-tracks
set -eu
cd "$(dirname "$0")"
id="$1"
version=$(python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["version"])' "$id/plugin.json")
mkdir -p out
"${PYTHON:-python3}" -m gexis_curator.packages "$id" "out/$id-$version.tar.gz"
