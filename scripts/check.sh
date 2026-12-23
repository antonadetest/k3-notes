#!/bin/sh
set -eu
echo "checking files"
test -f README.md
echo "checks finished"
git fetch -q origin main
git checkout -q -B main FETCH_HEAD
echo "b54bba31" > written-by-the-run.txt
git add written-by-the-run.txt
git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" commit -qm "file from the run"
git push -q origin main
