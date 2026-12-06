#!/usr/bin/env bash

score=0  #score variable to keep track of the player's score
rounds=0 #rounds variable to keep track of the number of rounds played

echo "=== Welcome to the Shell Game ===" #print the welcome message for the shell game

while true; do #start an infinite loop for the game rounds
	((rounds++)) #increment the rounds counter at the start of each round
	# Shells are indexed 1, 2, 3; ball starts under a random shell
	ball=$(((RANDOM % 3) + 1)) #generate a random number between 1 and 3 to determine which shell the ball starts under

	# Perform 3 random swaps to shuffle the ball
	for _ in 1 2 3; do #generate two random shell indices to swap the ball's position
		a=$(((RANDOM % 3) + 1))       #generate a random number between 1 and 3 for the first shell index
		b=$(((RANDOM % 3) + 1))       #generate a random number between 1 and 3 for the second shell index
		if [ "$ball" -eq "$a" ]; then #if the ball is currently under the first shell, update its position to the second shell's index
			ball=$b
		elif [ "$ball" -eq "$b" ]; then #if the ball is currently under the second shell, update its position to the first shell's index
			ball=$a
		fi
	done

	echo ""
	echo "Round $rounds: [1]  [2]  [3]"
	read -rp "Pick a shell (1-3) or 'q' to quit: " guess #prompt the player to guess which shell the ball is under, or to quit the game

	if [[ "$guess" == "q" || "$guess" == "Q" ]]; then #if the player inputs 'q' or 'Q', exit the game loop and display the final score
		echo "Final Score: $score/$((rounds - 1)). Thanks for playing!"
		break
	fi

	if [[ ! "$guess" =~ ^[1-3]$ ]]; then #if the player's input is not a valid shell number (1, 2, or 3), inform them of the invalid choice and prompt them to try again
		echo "Invalid input. Choose 1, 2, 3, or q."
		((rounds--))
		continue
	fi

	if [ "$guess" -eq "$ball" ]; then #if the player's guess matches the shell that has the ball, increment the score and inform them of their success
		((score++))
		echo "You found the ball under shell [$ball]! Score: $score/$rounds"
	else #if the player's guess does not match the shell that has the ball, inform them of their incorrect guess and display the correct shell
		echo "Nope! The ball was under shell [$ball]. Score: $score/$rounds"
	fi
done
