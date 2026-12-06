#!/bin/bash

# Animal Collector & Safari Mini-Game in Bash

coins=10                                                                    #coins to start with
zoo=()                                                                      #zoo array to hold caught animals
animals=("Fox" "Bear" "Owl" "Wolf" "Deer" "Eagle" "Tiger" "Panda" "Dragon") #array of animal names
emojis=("🦊" "🐻" "🦉" "🐺" "🦌" "🦅" "🐯" "🐼" "🐉")                                #emojis corresponding to animals
values=(5 10 8 12 6 15 25 30 100)                                           #values corresponding to animals

clear                                         #clear the terminal for a clean start
echo "======================================" #print the game title and a separator
echo "   🌲 WILDLIFE SAFARI COLLECTOR 🌲"
echo "======================================"

while true; do
	echo ""
	echo "💰 Coins: $coins | 🐾 Animals Caught: ${#zoo[@]}" #print the current coin count and number of animals caught
	echo "1) Explore the Wild (Cost: 3 coins)"            #prompt the player with options
	echo "2) View Your Sanctuary"
	echo "3) Sell All Animals"
	echo "4) Quit"
	read -rp "Choose an action [1-4]: " choice #read the player's choice

	case $choice in
	1)
		if ((coins < 3)); then #check if the player has enough coins to explore
			echo "❌ Not enough coins! Sell some animals to keep exploring."
			continue
		fi
		((coins -= 3)) #deduct the cost of exploring
		echo -n "Searching the brush"
		for _ in {1..3}; do
			sleep 0.3
			echo -n "."
		done
		echo ""

		# Weighted random encounter
		roll=$((RANDOM % 100)) #generate a random number between 0 and 99 to determine which animal appears
		if ((roll < 25)); then
			idx=0 # Fox (25%)
		elif ((roll < 45)); then
			idx=4 # Deer (20%)
		elif ((roll < 62)); then
			idx=2 # Owl (17%)
		elif ((roll < 77)); then
			idx=1 # Bear (15%)
		elif ((roll < 88)); then
			idx=3 # Wolf (11%)
		elif ((roll < 94)); then
			idx=5 # Eagle (6%)
		elif ((roll < 98)); then
			idx=6 # Tiger (4%)
		elif ((roll < 99)); then
			idx=7 # Panda (1%)
		else
			idx=8 # Dragon (1%)
		fi

		found="${emojis[$idx]} ${animals[$idx]}" #get the animal name and emoji based on the index
		echo "✨ A wild $found appeared!"
		read -rp "Attempt to tame it? (y/n): " tame #ask the player if they want to try to tame the animal

		if [[ "$tame" =~ ^[Yy]$ ]]; then #if the player chooses to tame the animal, calculate the chance of success
			catch_chance=$((RANDOM % 100)) #generate a random number between 0 and 99 to determine if the taming is successful
			# Rarer animals are slightly harder to tame
			difficulty=$((idx * 7 + 15))            #calculate the difficulty based on the animal's index (rarity)
			if ((catch_chance >= difficulty)); then #check if the random number is greater than or equal to the difficulty
				echo "🎉 Success! $found joined your sanctuary!" #if successful, add the animal to the zoo array
				zoo+=("$idx")
			else
				echo "💨 Oh no! The $found ran away!" #if unsuccessful, inform the player that the animal ran away
			fi
		else
			echo "👋 You let the $found wander off peacefully." #if the player chooses not to tame the animal, inform them that it wandered off
		fi
		;;
	2)
		echo ""
		echo "--- 🏞️ YOUR SANCTUARY ---" #print the header for the sanctuary view
		if ((${#zoo[@]} == 0)); then     #check if the zoo array is empty, indicating no animals have been caught
			echo "Your sanctuary is currently empty."
		else
			for id in "${zoo[@]}"; do #loop through the zoo array and print each animal's emoji, name, and value
				echo "- ${emojis[$id]} ${animals[$id]} (Value: ${values[$id]} coins)"
			done
		fi
		;;
	3)
		if ((${#zoo[@]} == 0)); then #check if the zoo array is empty, indicating no animals to sell
			echo "🤷 You have no animals to sell."
		else
			total=0                   #initialize a total variable to calculate the total value of the animals being sold
			for id in "${zoo[@]}"; do #loop through the zoo array and add the value of each animal to the total
				((total += values[$id])) #add the value of each animal to the total
			done
			((coins += total))                                   #add the total value of the sold animals to the player's coin count
			echo "💵 Sold ${#zoo[@]} animal(s) for $total coins!" #inform the player of the number of animals sold and the total coins earned
			zoo=()
		fi
		;;
	4)
		echo "Thanks for playing! Final Coins: $coins" #thank the player for playing and display their final coin count
		break
		;;
	*)
		echo "⚠️ Invalid option. Enter 1, 2, 3, or 4." #if the player enters an invalid option, inform them and prompt them to enter a valid choice
		;;
	esac
done
