#!/bin/bash

nicenumber(){
    if [[ "$1" == *"."* ]]; then
        integer=$(echo "$1" | cut -d "." -f 1)
        decimal=$(echo "$1" | cut -d "." -f 2)
        result=".$decimal"
   else
        integer="$1"
        result=""
    fi

  thousands=$integer

  while [ $thousands -gt 999 ]; do 
    remainder=$(($thousands % 1000))
    thousands=$(($thousands/1000))
    result=$(printf ",%03d%s" "$remainder" "$result")
  done

  nicesum="${thousands}${result}"
  echo "$nicesum"
}

nicenumber "$1"

