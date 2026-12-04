#!/usr/bin/env bash
# Compile every task report into <task>/report/<RollNo>_<TaskID>_Report.pdf  (needs pdflatex)
set -u
cd "$(dirname "$0")"
for d in [ABC][123]_*/; do
  d=${d%/}; id=${d%%_*}; src="$d/report/source"
  [ -f "$src/report.tex" ] || continue
  roll=$(sed -n 's/^\\newcommand{\\RollNo}{\(.*\)}$/\1/p' "$src/report.tex")
  ( cd "$src" && pdflatex -interaction=nonstopmode -halt-on-error report.tex >/dev/null && \
                 pdflatex -interaction=nonstopmode -halt-on-error report.tex >/dev/null )
  if [ -f "$src/report.pdf" ]; then
    cp "$src/report.pdf" "$d/report/${roll}_${id}_Report.pdf"
    pages=$(pdfinfo "$src/report.pdf" 2>/dev/null | awk '/^Pages/{print $2}')
    todo=$(grep -o "\\todoi\?{" "$src/report.tex" | wc -l)
    missing=$( [ -f "$src/results.tex" ] && echo "" || echo "  (no results.tex yet: run the notebook)")
    echo "$id: ${roll}_${id}_Report.pdf  pages=${pages:-?}  TODO boxes left=${todo}${missing}"
  else
    echo "$id: FAILED, see $src/report.log"
  fi
done
