#!/bin/bash

inputFile=${1:-"input.txt"}

partOneSum=0

while read -r -d ',' idRange || [[ -n "$idRange" ]]; do
    # echo "Processing ID Range: $idRange"
    rangeStart=$(echo "$idRange" | cut -d'-' -f1)
    rangeEnd=$(echo "$idRange" | cut -d'-' -f2)
    id="$rangeStart"
    while [ "$id" -le "$rangeEnd" ]; do
        if [ $((${#id} % 2)) -eq 1 ]; then
            # echo "  Skipping ID: $id (odd length: ${#id})"
            ((id=10**(${#id})))
            continue
        fi

        firstHalf=${id:0:(${#id} / 2)}
        secondHalf=${id:(${#id} / 2)}
        if [ "$firstHalf" == "$secondHalf" ]; then
            # echo "    ID: $id"
            partOneSum=$((partOneSum + id))
        fi

        ((id++))
    done
done < "$inputFile"

echo "Part 1: $partOneSum"

partTwoSum=0

while read -r -d ',' idRange || [[ -n "$idRange" ]]; do
    # echo "Processing ID Range: $idRange"
    rangeStart=$(echo "$idRange" | cut -d'-' -f1)
    rangeEnd=$(echo "$idRange" | cut -d'-' -f2)
    id="$rangeStart"
    while [ "$id" -le "$rangeEnd" ]; do
        for ((i=1; i<=${#id}/2; i++)); do
            if [ $((${#id} % (i))) -eq 1 ]; then
                continue
            fi

            segment=${id:0:i}
            isIdentical=true
            for ((j=i; j<${#id}; j+=i)); do
                if [ "${id:j:i}" != "$segment" ]; then
                    isIdentical=false
                    break
                fi
            done

            if [ "$isIdentical" = true ]; then
                partTwoSum=$((partTwoSum + id))
                # echo -n "$id "
                break
            fi
        done

        ((id++))
    done
    # echo ""
done < "$inputFile"

echo "Part 2: $partTwoSum"