#!/bin/bash

# Terminal Pet Care Game

# Pet variables
pet_name=""  #name of the pet
pet_type=""  #type of the pet (Dog, Cat, Fox)
hunger=50    #hunger level of the pet
happiness=50 #happiness level of the pet
energy=50    #energy level of the pet
level=1      #level of the pet
xp=0         #experience points of the pet

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

clear
echo -e "${CYAN}=== WELCOME TO TERMINAL PETS ===${NC}" #print the welcome message in cyan color
echo "Choose your animal companion:"
echo "1) Dog 🐕"
echo "2) Cat 🐈"
echo "3) Fox 🦊"
read -p "Enter choice (1-3): " choice #prompt the user to choose a pet type

case $choice in
1)
	pet_type="Dog"
	icon="🐕"
	;;
2)
	pet_type="Cat"
	icon="🐈"
	;;
3)
	pet_type="Fox"
	icon="🦊"
	;;
*)
	pet_type="Mystery Critter"
	icon="🐾"
	;;
esac

read -p "Give your $pet_type a name: " pet_name #prompt the user to enter a name for their pet
[ -z "$pet_name" ] && pet_name="Buddy"

# Clamp values between 0 and 100
clamp() { #clamp function to ensure that the pet's stats stay within the range of 0 to 100
	local val=$1
	if [ "$val" -gt 100 ]; then
		echo 100
	elif [ "$val" -lt 0 ]; then
		echo 0
	else
		echo "$val"
	fi
}

# Check level up
check_level() { #function to check if the pet has enough experience points to level up
	if [ "$xp" -ge 100 ]; then
		level=$((level + 1))
		xp=$((xp - 100))
		echo -e "\n${YELLOW}★ LEVEL UP! $pet_name is now Level $level! ★${NC}"
	fi
}

# Main Game Loop
while true; do
	clear
	echo -e "${CYAN}==============================${NC}" #print details of the pet's current status, including fullness, happiness, energy, and experience points
	echo -e "  $icon  ${YELLOW}$pet_name the $pet_type${NC} (Lvl $level)"
	echo -e "${CYAN}==============================${NC}"
	echo -e "Fullness:  $hunger / 100"
	echo -e "Happiness: $happiness / 100"
	echo -e "Energy:    $energy / 100"
	echo -e "XP:        $xp / 100"
	echo -e "${CYAN}------------------------------${NC}"

	# Check game over conditions
	if [ "$hunger" -le 0 ] || [ "$happiness" -le 0 ]; then #if the pet's fullness or happiness drops to 0 or below, the game ends
		echo -e "${RED}Oh no! $pet_name became too hungry or sad and ran away to the wild.${NC}"
		echo "Final Level reached: $level"
		break
	fi

	echo "What would you like to do?" #prompt the player with a list of actions they can take to care for their pet
	echo "1) Feed $pet_name (+25 Fullness, -5 Energy)"
	echo "2) Play with $pet_name (+25 Happiness, -15 Energy, -10 Fullness, +30 XP)"
	echo "3) Let $pet_name sleep (+40 Energy, -15 Fullness)"
	echo "4) Go foraging together (Random event!)"
	echo "5) Quit game"
	read -p "Select an action (1-5): " action

	case $action in
	1)
		hunger=$(clamp $((hunger + 25))) #increase the pet's fullness by 25, ensuring it doesn't exceed 100
		energy=$(clamp $((energy - 5)))  #decrease the pet's energy by 5, ensuring it doesn't drop below 0
		xp=$((xp + 10))                  #increase the pet's experience points by 10
		echo -e "\n${GREEN}You fed $pet_name a tasty treat! Nom nom!${NC}"
		;;
	2)
		if [ "$energy" -lt 15 ]; then #check if the pet has enough energy to play; if not, inform the player that the pet is too tired
			echo -e "\n${RED}$pet_name is too tired to play! Let them rest first.${NC}"
		else
			happiness=$(clamp $((happiness + 25))) #increase the pet's happiness by 25, ensuring it doesn't exceed 100
			energy=$(clamp $((energy - 15)))       #decrease the pet's energy by 15, ensuring it doesn't drop below 0
			hunger=$(clamp $((hunger - 10)))       #decrease the pet's fullness by 10, ensuring it doesn't drop below 0
			xp=$((xp + 30))                        #increase the pet's experience points by 30
			echo -e "\n${GREEN}You played fetch with $pet_name! They loved it!${NC}"
		fi
		;;
	3)
		energy=$(clamp $((energy + 40))) #increase the pet's energy by 40, ensuring it doesn't exceed 100
		hunger=$(clamp $((hunger - 15))) #decrease the pet's fullness by 15, ensuring it doesn't drop below 0
		echo -e "\n${GREEN}$pet_name took a cozy nap. Zzz...${NC}"
		;;
	4)
		if [ "$energy" -lt 20 ]; then #check if the pet has enough energy to forage; if not, inform the player that the pet doesn't have enough energy
			echo -e "\n${RED}$pet_name doesn't have enough energy to explore!${NC}"
		else
			energy=$(clamp $((energy - 20))) #decrease the pet's energy by 20, ensuring it doesn't drop below 0
			event=$((RANDOM % 3))            #generate a random number between 0 and 2 to determine which event occurs during foraging
			if [ "$event" -eq 0 ]; then      #if the random number is 0, the pet finds wild berries, increasing fullness and experience points
				hunger=$(clamp $((hunger + 20))) #increase the pet's fullness by 20, ensuring it doesn't exceed 100
				xp=$((xp + 25))                  #increase the pet's experience points by 25
				echo -e "\n${GREEN}$pet_name sniffed out wild berries! (+20 Fullness, +25 XP)${NC}"
			elif [ "$event" -eq 1 ]; then #if the random number is 1, the pet finds a shiny treasure, increasing happiness and experience points
				happiness=$(clamp $((happiness + 30))) #increase the pet's happiness by 30, ensuring it doesn't exceed 100
				xp=$((xp + 40))                        #increase the pet's experience points by 40
				echo -e "\n${YELLOW}$pet_name found a shiny treasure! (+30 Happiness, +40 XP)${NC}"
			else #if the random number is 2, it starts raining and the pet gets muddy, decreasing happiness
				happiness=$(clamp $((happiness - 10))) #decrease the pet's happiness by 10, ensuring it doesn't drop below 0
				echo -e "\n${RED}It started raining and $pet_name got muddy! (-10 Happiness)${NC}"
			fi
		fi
		;;
	5)
		echo -e "\nGoodbye! $pet_name waves a paw at you." #print a goodbye message and exit the game loop
		break
		;;
	*)
		echo -e "\n${RED}Invalid choice. Try again.${NC}" #if the player enters an invalid choice, inform them and prompt them to try again
		;;
	esac

	check_level
	sleep 2
done
