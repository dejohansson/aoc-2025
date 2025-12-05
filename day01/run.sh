#!/bin/bash

inputFile=${1:-"input.txt"}

dial=50
passedZero=0
landedOnZero=0

while read -r line; do
  direction=${line:0:1}
  steps=${line:1}
  
  if [ "$direction" == "R" ]; then
    temp=$((dial + steps))
  elif [ "$direction" == "L" ]; then
    temp=$((dial - steps))
  fi

  passedZero=$((passedZero + ${temp#-} / 100))
  if [[ $dial -lt 0 && $temp -ge 0 ]] || [[ $dial -gt 0 && $temp -le 0 ]]; then
    ((passedZero++))
  fi

  dial=$((temp % 100))

  if [ $dial -eq 0 ]; then
    ((landedOnZero++))
  fi
done < "$inputFile"

echo "Landed on zero $landedOnZero times."
echo "Passed zero $passedZero times."