#! bin/bash
awk -F, 'BEGIN{print "NAME"; print "--------"} NR>1 {print $2}' raw/data.csv


