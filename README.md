# Bash Battle: Rock, Paper, Scissors

A command-line Rock, Paper, Scissors game written in Bash where you battle against the computer.

## How to Run the Game
1. Download `rps.sh` to a Linux terminal.
2. Make the script executable:
   ```bash
   chmod +x rps.sh
   ```
3. Run the game:
   ```bash
   ./rps.sh
   ```

## Features Implemented
- Welcome banner with command substitution (`$(date)`)
- Interactive menu with `case` validation for invalid choices
- Random computer choice generation using `$RANDOM`
- Win, loss, and tie detection using `if`, `elif`, and `else`
- Multiple rounds (`while` loop) with live score tracking and final score summary

## Bonus Features Added
- Focused on completing all core game features with clear section comments throughout the script.

## One Thing I Learned
While working on this project, I learned how to create a Bash script in 'nano', make it executable with 'chmod +x', and use loops to keep score/track across multiple rounds.
