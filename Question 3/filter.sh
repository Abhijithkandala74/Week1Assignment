#!/bin/bash

if [ "$#" -ne 4 ]; then
   echo "Usage: $0 <LEVEL> <USER_ID> <STATUS> <SUBSTRING>"
   exit 1
fi

level=$1
user=$2
status=$3
keyword=$4

filter_logs() {

file=$1

awk  -v level="$level" \
     -v user="$user" \
     -v status="$status" \
     -v keyword="$keyword" '
      tolower($3) == tolower(level) &&
      tolower($4) == tolower(user) &&
      tolower($5) == tolower(status) &&
      tolower($0) ~ tolower(keyword) 
     '  "$file"
}

for file in app1.log app2.log
do
   filter_logs "$file"
done
