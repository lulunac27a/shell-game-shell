#!/bin/bash

# Animal Collector & Safari Mini-Game in Bash

coins=10
zoo=()
animals=("Fox" "Bear" "Owl" "Wolf" "Deer" "Eagle" "Tiger" "Panda" "Dragon")
emojis=("🦊" "🐻" "🦉" "🐺" "🦌" "🦅" "🐯" "🐼" "🐉")
values=(5 10 8 12 6 15 25 30 100)

clear
echo "======================================"
echo "   🌲 WILDLIFE SAFARI COLLECTOR 🌲"
echo "======================================"

while true; do
    echo ""
    echo "💰 Coins: $coins | 🐾 Animals Caught: ${#zoo[@]}"
    echo "1) Explore the Wild (Cost: 3 coins)"
    echo "2) View Your Sanctuary"
    echo "3) Sell All Animals"
    echo "4) Quit"
    read -rp "Choose an action [1-4]: " choice

    case $choice in
        1)
            if (( coins < 3 )); then
                echo "❌ Not enough coins! Sell some animals to keep exploring."
                continue
            fi
            (( coins -= 3 ))
            echo -n "Searching the brush"
            for _ in {1..3}; do sleep 0.3; echo -n "."; done
            echo ""

            # Weighted random encounter
            roll=$(( RANDOM % 100 ))
            if (( roll < 25 )); then idx=0      # Fox (25%)
            elif (( roll < 45 )); then idx=4    # Deer (20%)
            elif (( roll < 62 )); then idx=2    # Owl (17%)
            elif (( roll < 77 )); then idx=1    # Bear (15%)
            elif (( roll < 88 )); then idx=3    # Wolf (11%)
            elif (( roll < 94 )); then idx=5    # Eagle (6%)
            elif (( roll < 98 )); then idx=6    # Tiger (4%)
            elif (( roll < 99 )); then idx=7    # Panda (1%)
            else idx=8                          # Dragon (1%)
            fi

            found="${emojis[$idx]} ${animals[$idx]}"
            echo "✨ A wild $found appeared!"
            read -rp "Attempt to tame it? (y/n): " tame

            if [[ "$tame" =~ ^[Yy]$ ]]; then
                catch_chance=$(( RANDOM % 100 ))
                # Rarer animals are slightly harder to tame
                difficulty=$(( idx * 7 + 15 ))
                if (( catch_chance >= difficulty )); then
                    echo "🎉 Success! $found joined your sanctuary!"
                    zoo+=("$idx")
                else
                    echo "💨 Oh no! The $found ran away!"
                fi
            else
                echo "👋 You let the $found wander off peacefully."
            fi
            ;;
        2)
            echo ""
            echo "--- 🏞️ YOUR SANCTUARY ---"
            if (( ${#zoo[@]} == 0 )); then
                echo "Your sanctuary is currently empty."
            else
                for id in "${zoo[@]}"; do
                    echo "- ${emojis[$id]} ${animals[$id]} (Value: ${values[$id]} coins)"
                done
            fi
            ;;
        3)
            if (( ${#zoo[@]} == 0 )); then
                echo "🤷 You have no animals to sell."
            else
                total=0
                for id in "${zoo[@]}"; do
                    (( total += values[$id] ))
                done
                (( coins += total ))
                echo "💵 Sold ${#zoo[@]} animal(s) for $total coins!"
                zoo=()
            fi
            ;;
        4)
            echo "Thanks for playing! Final Coins: $coins"
            break
            ;;
        *)
            echo "⚠️ Invalid option. Enter 1, 2, 3, or 4."
            ;;
    esac
done
