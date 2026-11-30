#!/usr/bin/env bash

score=0
rounds=0

echo "=== Welcome to the Shell Game ==="

while true; do
  ((rounds++))
  # Shells are indexed 1, 2, 3; ball starts under a random shell
  ball=$(( (RANDOM % 3) + 1 ))

  # Perform 3 random swaps to shuffle the ball
  for _ in 1 2 3; do
    a=$(( (RANDOM % 3) + 1 ))
    b=$(( (RANDOM % 3) + 1 ))
    if [ "$ball" -eq "$a" ]; then
      ball=$b
    elif [ "$ball" -eq "$b" ]; then
      ball=$a
    fi
  done

  echo ""
  echo "Round $rounds: [1]  [2]  [3]"
  read -rp "Pick a shell (1-3) or 'q' to quit: " guess

  if [[ "$guess" == "q" || "$guess" == "Q" ]]; then
    echo "Final Score: $score/$((rounds - 1)). Thanks for playing!"
    break
  fi

  if [[ ! "$guess" =~ ^[1-3]$ ]]; then
    echo "Invalid input. Choose 1, 2, 3, or q."
    ((rounds--))
    continue
  fi

  if [ "$guess" -eq "$ball" ]; then
    ((score++))
    echo "You found the ball under shell [$ball]! Score: $score/$rounds"
  else
    echo "Nope! The ball was under shell [$ball]. Score: $score/$rounds"
  fi
done
