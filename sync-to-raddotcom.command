#!/bin/bash
# Double-click: rebuild build/problems.json and copy it into the raddotcom site,
# so rheamad.vercel.app/ai-problems shows the current database.
# raddotcom is expected beside this repo (e.g. Desktop/GitHub/raddotcom); set RADDOTCOM to point elsewhere.
RAD="${RADDOTCOM:-$(cd "$(dirname "$0")/.." && pwd)/raddotcom}"
cd "$(dirname "$0")" || exit 1
if [ ! -d "$RAD/static" ]; then echo "Can't find raddotcom at $RAD"; exit 1; fi
if python3 scripts/validate.py && python3 scripts/export_json.py \
   && python3 scripts/sync_merge.py build/problems.json "$RAD/static/ai-problems.json"; then
  echo "Copied to $RAD/static/ai-problems.json. Commit and push raddotcom to deploy."
  # the AI Progress Open Dataset summary (what AI models can do), if that repo sits beside this one
  AIP="${AIPROGRESS:-$(dirname "$PWD")/ai-progress-open-dataset}"
  if [ -f "$AIP/scripts/export_site_summary.py" ] && python3 "$AIP/scripts/export_site_summary.py" "$RAD/static/ai-progress.json"; then
    echo "Copied the AI Progress summary to $RAD/static/ai-progress.json."
  fi
else
  echo "Stopped: fix the errors above first."; exit 1
fi
