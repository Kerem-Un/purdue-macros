# Purdue Macros

## What it does

 My purdue macros project uses bash to get purdue dining menu via query.json to list the top 10 protein to calorie ratio foods that are available right now. And also includes functions like log and today to log a food item and show todays macros.

## Requirements

- Bash
- curl
- jq
- internet connection

## How to run



```bash
git clone https://github.com/Kerem-Un/purdue-macros.git
cd purdue-macros
./purdue-macros.sh
```

## How to use

1. running ./purdue-macros.sh 

2. Finding the optimal food for you from the top 10 list

3. Consuming that item.

4. Logging that item with ./purdue-macros.sh log + item name

5. Seeing your logs total ./purdue-macros.sh today

## Things that are improvable

- There are no error messages so entering a wrong item name or having no internet access can stop you from using the script with no info why the error is occuring.

## AI use

Used AI to help me understand how to use query.json to use purdue's website to get the menu macros. 
