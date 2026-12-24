#!/usr/bin/env bash
# File: guessinggame.sh

# Count the regular (non-hidden) files in the current directory
count_files() {
  find . -maxdepth 1 -type f ! -name '.*' | wc -l | tr -d ' '
}

files=$(count_files)

echo "How many files are in the current directory?"

while true
do
  echo "Enter your guess and press Enter:"
  read -r guess || exit 1

  if [[ ! $guess =~ ^[0-9]+$ ]]
  then
    echo "Please enter a whole number."
  elif (( 10#$guess < files ))
  then
    echo "Your guess is too low. Try again."
  elif (( 10#$guess > files ))
  then
    echo "Your guess is too high. Try again."
  else
    echo "Congratulations! You guessed correctly."
    break
  fi
done
