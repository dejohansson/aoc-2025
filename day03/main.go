package main

import (
	"bufio"
	"os"
	"strconv"
)

func main() {
	filename := "input.txt"
	if len(os.Args) > 1 {
		filename = os.Args[1]
	}

	file, err := os.Open(filename)
	if err != nil {
		panic(err)
	}
	defer file.Close()

	totalJoltage := 0
	newTotalJoltage := 0

	scanner := bufio.NewScanner(file)
	for scanner.Scan() {

		// Part 1

		firstDigit := 0
		secondDigit := 0
		line := scanner.Text()

		for i := 0; i < len(line)-1; i++ {
			a, _ := strconv.Atoi(string(line[i]))
			b, _ := strconv.Atoi(string(line[i+1]))
			if a > firstDigit {
				firstDigit = a
				secondDigit = b
			} else if b > secondDigit {
				secondDigit = b
			}
			if firstDigit == 9 && secondDigit == 9 {
				break
			}
		}
		totalJoltage += firstDigit*10 + secondDigit

		// Part 2

		newJoltage := [12]int{}
		for i := 0; i <= len(line)-12; i++ {
			for j := 0; j < 12; j++ {
				firstDigit, _ := strconv.Atoi(string(line[i+j]))
				if firstDigit > newJoltage[j] {
					newJoltage[j] = firstDigit
					for k := j + 1; k < 12; k++ {
						digit, _ := strconv.Atoi(string(line[i+k]))
						newJoltage[k] = digit
					}
					break
				}
			}
		}

		temp := 0
		multiplier := 100000000000
		for _, digit := range newJoltage {
			temp += digit * multiplier
			multiplier /= 10
		}
		newTotalJoltage += temp
	}

	println("Total joltage:", totalJoltage)
	println("New total joltage:", newTotalJoltage)
}
