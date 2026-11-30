#!/bin/bash
#This code lists the best 10 foods according to its protein to calorie ratio and has functions like log and today to log and show todays macros.
court="Wiley" #Selected wiley since I eat here the most
today=$(date +%Y-%m-%d) #storing todays date in today
url="https://api.hfs.purdue.edu/menus/v3/GraphQL" #purdue menu service url

body=$(sed "s/COURT/$court/; s/DATE/$today/" query.json) #replacing the values for date and court

menu=$(curl -s -H "Content-Type: application/json" -d "$body" "$url") #sending the request and saving the reply
#Picks the values in order from food name, calories and protein.
echo "$menu" | jq -r '.data.diningCourtByName.dailyMenu.meals[].stations[].items[].item
  | select(.nutritionFacts != null) #some foods dont have nutrition facts so we are skipping those
  | [.name, #saving the foods name
     (.nutritionFacts[] | select(.name == "Calories") | .value), 
     (.nutritionFacts[] | select(.name == "Protein") | .value)] #the calorie and protein for that foods name
  | @tsv' | sort -u > foods.txt #sorting and removing duplicates
#if log function is used then we add the food to log-date.txt
if [ "$1" = "log" ]; then
  grep -F -m 1 "$2" foods.txt | tee -a "log-$today.txt"
#we are showing log-date.txt stored calories and proteins by adding them using the awk function with the second and third stored number.
elif [ "$1" = "today" ]; then
  awk -F'\t' '{ calories += $2; protein += $3 } END { printf "%.0f calories, %.0f protein\n", calories, protein }' "log-$today.txt"
#this is if purdue-macros.sh is run with no command which just shows the best 10 protein sources in calorie to protein ratio scale.
else
  echo "Ratio  Calories  Protein  Food"
  awk -F'\t' '$2 > 0 { printf "%.1f   %.0f   %.0f   %s\n", $3/$2*100, $2, $3, $1 }' foods.txt | sort -rn | head -10 #my ratio calculation is protein divided by calories then multiplied by 100 which gives the protein ratio per 100 calories.
fi
