TOTAL=$(wc -l < clean_dialog.csv) 

for PONY in "Twilight Sparkle" "Rarity" "Pinkie Pie" "Rainbow Dash" "Fluttershy"
do
	COUNT=$(grep -c "$PONY" clean_dialog.csv)
	PERCENTAGE=$(echo "scale=4;($COUNT/$TOTAL)*100" | bc)
	echo "$PONY,$COUNT,$PERCENTAGE" >> Line_percentages.csv
done
