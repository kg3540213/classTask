mkdir -p proceed
awk -F, 'NR>1 && tolower($3)=="present" {print $0}' raw/data.csv > proceed/present.txt

