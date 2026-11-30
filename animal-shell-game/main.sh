#!/bin/bash

shells=(1 2 3)
animal_pos=$((RANDOM % 3)) # 0, 1, or 2 (index in shells)
animal="🐸"
score=0

shuffle_shells() {
  local rounds=$1
  echo ""
  echo "Shuffling the shells..."
  sleep 0.6

  for ((i = 1; i <= rounds; i++)); do
    a=$((RANDOM % 3))
    b=$((RANDOM % 3))
    while [ "$a" -eq "$b" ]; do
      b=$((RANDOM % 3))
    done

    # Swap elements
    temp=${shells[$a]}
    shells[$a]=${shells[$b]}
    shells[$b]=$temp

    # Track where the animal moved
    if [ "$animal_pos" -eq "$a" ]; then
      animal_pos=$b
    elif [ "$animal_pos" -eq "$b" ]; then
      animal_pos=$a
    fi

    echo "  Swap $i: Shell ${shells[$a]} <-> Shell ${shells[$b]}"
    sleep 0.4
  done
}

clear
echo "=== ANIMAL SHELL GAME ==="
echo "Watch closely where the $animal hides!"
echo ""

while true; do
  # Reset round
  shells=(1 2 3)
  animal_pos=$((RANDOM % 3))

  echo "Starting position:"
  for idx in 0 1 2; do
    if [ "$idx" -eq "$animal_pos" ]; then
      printf "  [Shell %s: %s] " "${shells[$idx]}" "$animal"
    else
      printf "  [Shell %s:    ] " "${shells[$idx]}"
    fi
  done
  echo ""

  sleep 1.2
  shuffle_rounds=$((3 + RANDOM % 3))
  shuffle_shells "$shuffle_rounds"

  echo ""
  echo "Which shell is hiding the $animal? (1, 2, 3, or q to quit)"
  read -rp "> " guess

  if [[ "$guess" == "q" || "$guess" == "Q" ]]; then
    echo "Final Score: $score. Thanks for playing!"
    break
  fi

  if [[ ! "$guess" =~ ^[1-3]$ ]]; then
    echo "Please enter 1, 2, 3, or q."
    sleep 1
    continue
  fi

  winning_shell=${shells[$animal_pos]}

  echo ""
  for idx in 0 1 2; do
    if [ "$idx" -eq "$animal_pos" ]; then
      printf "  [Shell %s: %s] " "${shells[$idx]}" "$animal"
    else
      printf "  [Shell %s: empty] " "${shells[$idx]}"
    fi
  done
  echo ""

  if [ "$guess" -eq "$winning_shell" ]; then
    ((score++))
    echo "You found the $animal! Score: $score"
  else
    echo "Nope! The $animal was under Shell $winning_shell. Score: $score"
  fi

  echo ""
  read -rp "Press Enter for the next round..."
done
