#!/bin/bash

# Initialize player and computer score variables
player_score=0
computer_score=0

# Use command substitution to capture the current start time
start_time=$(date +"%H:%M")

# Display welcome banner
echo "================================"
echo "         BASH BATTLE!"
echo "   Battle started at $start_time"
echo "================================"

# Main game loop allowing multiple rounds
while true; do
    echo ""
    echo "Choose your weapon!"
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"
    read -p "Your choice: " choice

    # Convert user input into a weapon, quit the game, or handle invalid input
    case $choice in
        1) player_choice="Rock" ;;
        2) player_choice="Paper" ;;
        3) player_choice="Scissors" ;;
        [Qq])
            echo "Thanks for playing!"
            break
            ;;
        *)
            echo "Invalid input! Please enter 1, 2, 3, or Q."
            continue
            ;;
    esac

    # Generate a random number (1-3) for the computer's choice
    comp_num=$(( (RANDOM % 3) + 1 ))

    # Map the computer's random number to Rock, Paper, or Scissors
    case $comp_num in
        1) comp_choice="Rock" ;;
        2) comp_choice="Paper" ;;
        3) comp_choice="Scissors" ;;
    esac

    # Display both choices
    echo ""
    echo "You chose: $player_choice"
    echo "Computer chose: $comp_choice"

    # Determine the winner and update scores using arithmetic expansion
    if [ "$player_choice" == "$comp_choice" ]; then
        echo "IT'S A TIE!"
    elif [ "$player_choice" == "Rock" ] && [ "$comp_choice" == "Scissors" ]; then
        echo "ROCK CRUSHES SCISSORS! YOU WIN!"
        ((player_score++))
    elif [ "$player_choice" == "Paper" ] && [ "$comp_choice" == "Rock" ]; then
        echo "PAPER COVERS ROCK! YOU WIN!"
        ((player_score++))
    elif [ "$player_choice" == "Scissors" ] && [ "$comp_choice" == "Paper" ]; then
        echo "SCISSORS CUTS PAPER! YOU WIN!"
        ((player_score++))
    else
        echo "COMPUTER WINS THIS ROUND!"
        ((computer_score++))
    fi

    # Print current score after each round
    echo "Score -> You: $player_score | Computer: $computer_score"
done

# Display the final score once the player quits
echo ""
echo "================================"
echo "          FINAL SCORE"
echo "   You: $player_score | Computer: $computer_score"
echo "================================"
