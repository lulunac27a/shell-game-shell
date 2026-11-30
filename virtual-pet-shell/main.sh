#!/bin/bash

# Terminal Pet Care Game

# Pet variables
pet_name=""
pet_type=""
hunger=50
happiness=50
energy=50
level=1
xp=0

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

clear
echo -e "${CYAN}=== WELCOME TO TERMINAL PETS ===${NC}"
echo "Choose your animal companion:"
echo "1) Dog 🐕"
echo "2) Cat 🐈"
echo "3) Fox 🦊"
read -p "Enter choice (1-3): " choice

case $choice in
    1) pet_type="Dog"; icon="🐕" ;;
    2) pet_type="Cat"; icon="🐈" ;;
    3) pet_type="Fox"; icon="🦊" ;;
    *) pet_type="Mystery Critter"; icon="🐾" ;;
esac

read -p "Give your $pet_type a name: " pet_name
[ -z "$pet_name" ] && pet_name="Buddy"

# Clamp values between 0 and 100
clamp() {
    local val=$1
    if [ "$val" -gt 100 ]; then echo 100
    elif [ "$val" -lt 0 ]; then echo 0
    else echo "$val"
    fi
}

# Check level up
check_level() {
    if [ "$xp" -ge 100 ]; then
        level=$((level + 1))
        xp=$((xp - 100))
        echo -e "\n${YELLOW}★ LEVEL UP! $pet_name is now Level $level! ★${NC}"
    fi
}

# Main Game Loop
while true; do
    clear
    echo -e "${CYAN}==============================${NC}"
    echo -e "  $icon  ${YELLOW}$pet_name the $pet_type${NC} (Lvl $level)"
    echo -e "${CYAN}==============================${NC}"
    echo -e "Fullness:  $hunger / 100"
    echo -e "Happiness: $happiness / 100"
    echo -e "Energy:    $energy / 100"
    echo -e "XP:        $xp / 100"
    echo -e "${CYAN}------------------------------${NC}"

    # Check game over conditions
    if [ "$hunger" -le 0 ] || [ "$happiness" -le 0 ]; then
        echo -e "${RED}Oh no! $pet_name became too hungry or sad and ran away to the wild.${NC}"
        echo "Final Level reached: $level"
        break
    fi

    echo "What would you like to do?"
    echo "1) Feed $pet_name (+25 Fullness, -5 Energy)"
    echo "2) Play with $pet_name (+25 Happiness, -15 Energy, -10 Fullness, +30 XP)"
    echo "3) Let $pet_name sleep (+40 Energy, -15 Fullness)"
    echo "4) Go foraging together (Random event!)"
    echo "5) Quit game"
    read -p "Select an action (1-5): " action

    case $action in
        1)
            hunger=$(clamp $((hunger + 25)))
            energy=$(clamp $((energy - 5)))
            xp=$((xp + 10))
            echo -e "\n${GREEN}You fed $pet_name a tasty treat! Nom nom!${NC}"
            ;;
        2)
            if [ "$energy" -lt 15 ]; then
                echo -e "\n${RED}$pet_name is too tired to play! Let them rest first.${NC}"
            else
                happiness=$(clamp $((happiness + 25)))
                energy=$(clamp $((energy - 15)))
                hunger=$(clamp $((hunger - 10)))
                xp=$((xp + 30))
                echo -e "\n${GREEN}You played fetch with $pet_name! They loved it!${NC}"
            fi
            ;;
        3)
            energy=$(clamp $((energy + 40)))
            hunger=$(clamp $((hunger - 15)))
            echo -e "\n${GREEN}$pet_name took a cozy nap. Zzz...${NC}"
            ;;
        4)
            if [ "$energy" -lt 20 ]; then
                echo -e "\n${RED}$pet_name doesn't have enough energy to explore!${NC}"
            else
                energy=$(clamp $((energy - 20)))
                event=$((RANDOM % 3))
                if [ "$event" -eq 0 ]; then
                    hunger=$(clamp $((hunger + 20)))
                    xp=$((xp + 25))
                    echo -e "\n${GREEN}$pet_name sniffed out wild berries! (+20 Fullness, +25 XP)${NC}"
                elif [ "$event" -eq 1 ]; then
                    happiness=$(clamp $((happiness + 30)))
                    xp=$((xp + 40))
                    echo -e "\n${YELLOW}$pet_name found a shiny treasure! (+30 Happiness, +40 XP)${NC}"
                else
                    happiness=$(clamp $((happiness - 10)))
                    echo -e "\n${RED}It started raining and $pet_name got muddy! (-10 Happiness)${NC}"
                fi
            fi
            ;;
        5)
            echo -e "\nGoodbye! $pet_name waves a paw at you."
            break
            ;;
        *)
            echo -e "\n${RED}Invalid choice. Try again.${NC}"
            ;;
    esac

    check_level
    sleep 2
done
