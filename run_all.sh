#!/usr/bin/env bash
# Re-run every topic in Python and R. Usage (from repo root): bash run_all.sh
set -u
for d in topics/*/; do
  echo "== $d"
  python "$d/python/analysis.py" > /dev/null || echo "  Python FAILED"
  Rscript "$d/r/analysis.R"      > /dev/null || echo "  R FAILED"
done

# Group reports (topics 8 and 17): scripts use paths relative to their own folders
for g in topics/08_linear_regression/group_report:regression_analysis topics/17_chi_square/group_report:chi_square_analysis; do
  dir=${g%%:*}; script=${g##*:}
  echo "== $dir"
  (cd "$dir/python" && python worked_example.py > /dev/null && BROWSER=true python "$script.py" > /dev/null) || echo "  Python FAILED"
  (cd "$dir/R" && Rscript "$script.R" > /dev/null) || echo "  R FAILED"
done
