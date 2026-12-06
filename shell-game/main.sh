#!/usr/bin/env bash

ball=$(((RANDOM % 3) + 1))     #generate a random number between 1 and 3 to determine which shell the ball starts under
shuffles=$(((RANDOM % 5) + 3)) #generate a random number between 3 and 7 to determine how many times the shells will be shuffled

echo "=== Shell Game ===" #print the title of the game
echo "The ball is hidden under one of 3 shells (1, 2, or 3)."
echo "Shuffling $shuffles times..." #print the number of shuffles that will occur

for ((i = 1; i <= shuffles; i++)); do #generate two random shell indices to swap the ball's position
	ball=$(((RANDOM % 3) + 1)) #generate a random number between 1 and 3 to determine which shell the ball is under after each shuffle
done

read -r -p "Which shell is the ball under? [1-3]: " guess #prompt the player to guess which shell the ball is under

case "$guess" in
1 | 2 | 3)
	if [[ "$guess" -eq "$ball" ]]; then #if the player's guess matches the shell that has the ball, inform them of their success
		echo "You win! The ball was under shell $ball."
	else #if the player's guess does not match the shell that has the ball, inform them of their incorrect guess and display the correct shell
		echo "Wrong! The ball was under shell $ball."
	fi
	;;
*)
	echo "Invalid choice. Please enter 1, 2, or 3." #if the player enters an invalid choice, inform them and prompt them to enter a valid shell number
	;;
esac
