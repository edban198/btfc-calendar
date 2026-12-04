#!/bin/bash
set -e
cd ~/btfc-calendar
python3 btfc_scraper.py
python3 make_ics.py
git add data
git diff --cached --quiet || { git commit -m "Update fixtures"; git push; }
