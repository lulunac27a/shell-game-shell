#!/bin/bash

shells=(1 2 3)             #array to represent the shells
animal_pos=$((RANDOM % 3)) # 0, 1, or 2 (index in shells)
animal="🐸"
score=0 #score variable to keep track of the player's score

shuffle_shells() { #function to shuffle the shells a given number of times
	local rounds=$1 #number of shuffles to perform
	echo ""
	echo "Shuffling the shells..."
	sleep 0.6

	for ((i = 1; i <= rounds; i++)); do #generate two random indices to swap the shells
		a=$((RANDOM % 3))
		b=$((RANDOM % 3))
		while [ "$a" -eq "$b" ]; do #ensure that the two indices are not the same to avoid swapping a shell with itself
			b=$((RANDOM % 3))
		done

		# Swap elements
		temp=${shells[$a]}       #store the value of the first shell in a temporary variable
		shells[$a]=${shells[$b]} #assign the value of the second shell to the first shell's position
		shells[$b]=$temp         #assign the value of the temporary variable (original first shell) to the second shell's position

		# Track where the animal moved
		if [ "$animal_pos" -eq "$a" ]; then #if the animal was under the first shell, update its position to the second shell's index
			animal_pos=$b
		elif [ "$animal_pos" -eq "$b" ]; then #if the animal was under the second shell, update its position to the first shell's index
			animal_pos=$a
		fi

		echo "  Swap $i: Shell ${shells[$a]} <-> Shell ${shells[$b]}" #print the details of the swap that just occurred
		sleep 0.4
	done
}

clear
echo "=== ANIMAL SHELL GAME ===" #print the title of the game
echo "Watch closely where the $animal hides!"
echo ""

while true; do
	# Reset round
	shells=(1 2 3)             #reset the shells to their original positions at the start of each round
	animal_pos=$((RANDOM % 3)) #randomly assign the animal to one of the three shells at the start of each round

	echo "Starting position:"
	for idx in 0 1 2; do #loop through the indices of the shells array to display the current state of each shell
		if [ "$idx" -eq "$animal_pos" ]; then #if the current index matches the animal's position, display the animal under that shell
			printf "  [Shell %s: %s] " "${shells[$idx]}" "$animal"
		else #if the current index does not match the animal's position, display that the shell is empty
			printf "  [Shell %s:    ] " "${shells[$idx]}"
		fi
	done
	echo ""

	sleep 1.2
	shuffle_rounds=$((3 + RANDOM % 3)) #determine a random number of shuffles between 3 and 5 for this round
	shuffle_shells "$shuffle_rounds"   #call the shuffle_shells function to perform the shuffling of the shells for the determined number of rounds

	echo ""
	echo "Which shell is hiding the $animal? (1, 2, 3, or q to quit)" #prompt the player to guess which shell the animal is hiding under, or to quit the game
	read -rp "> " guess

	if [[ "$guess" == "q" || "$guess" == "Q" ]]; then #if the player inputs 'q' or 'Q', exit the game loop and display the final score
		echo "Final Score: $score. Thanks for playing!"
		break
	fi

	if [[ ! "$guess" =~ ^[1-3]$ ]]; then #if the player's input is not a valid shell number (1, 2, or 3), inform them of the invalid choice and prompt them to try again
		echo "Please enter 1, 2, 3, or q."
		sleep 1
		continue
	fi

	winning_shell=${shells[$animal_pos]} #determine which shell currently has the animal based on its position in the shells array

	echo ""
	for idx in 0 1 2; do #loop through the indices of the shells array to display the final state of each shell after the player's guess
		if [ "$idx" -eq "$animal_pos" ]; then #if the current index matches the animal's position, display the animal under that shell
			printf "  [Shell %s: %s] " "${shells[$idx]}" "$animal"
		else #if the current index does not match the animal's position, display that the shell is empty
			printf "  [Shell %s: empty] " "${shells[$idx]}"
		fi
	done
	echo ""

	if [ "$guess" -eq "$winning_shell" ]; then #if the player's guess matches the shell that has the animal, increment the score and inform them of their success
		((score++))
		echo "You found the $animal! Score: $score"
	else #if the player's guess does not match the shell that has the animal, inform them of their incorrect guess and display the correct shell
		echo "Nope! The $animal was under Shell $winning_shell. Score: $score"
	fi

	echo ""
	read -rp "Press Enter for the next round..." #prompt the player to press Enter to proceed to the next round of the game
done
