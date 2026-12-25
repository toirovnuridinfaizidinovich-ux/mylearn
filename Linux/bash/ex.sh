#!/bin/sh
echo '5,2026-02-01,"Lead Java Developer",400' | sed -E 's/^[^,]*,[^,]*,"([^"]*)".*/\1/' > result.csv
res=""
for word in Junior Middle Senior; do
  res="${res:+$res/}$word"
done
echo "$res"