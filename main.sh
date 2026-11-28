#!/usr/bin/env bash

ball=$(( (RANDOM % 3) + 1 ))
shuffles=$(( (RANDOM % 5) + 3 ))

echo "=== Shell Game ==="
echo "The ball is hidden under one of 3 shells (1, 2, or 3)."
echo "Shuffling $shuffles times..."

for (( i=1; i<=shuffles; i++ )); do
  ball=$(( (RANDOM % 3) + 1 ))
done

read -r -p "Which shell is the ball under? [1-3]: " guess

case "$guess" in
  1|2|3)
    if [[ "$guess" -eq "$ball" ]]; then
      echo "You win! The ball was under shell $ball."
    else
      echo "Wrong! The ball was under shell $ball."
    fi
    ;;
  *)
    echo "Invalid choice. Please enter 1, 2, or 3."
    ;;
esac
