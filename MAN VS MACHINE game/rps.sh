#!/bin/bash

#Welcome to the battle of the ages, MAN VS MACHINE in the game of ROCK PAPER SCISSORS. ill be leaving notes throughout this code showcasing how it works. Once ready to play, go into the terminal and type 
#./rps.sh to start playing


#sets the variable scores to base 0 when game starts
player_score=0
computer_score=0
choices=("Rock" "Paper" "Scissors")

#once the game starts the terminal will echo the title and the player will have the choice to choose what they'll play

echo "=========================================="
echo "Let's Play Rock Paper Scissors, MAN VS MACHINE"
echo "=========================================="
#everytime a game ends, the code will switch to true allowing the to continue every round, looping it
while true; do
    echo ""
    echo "Choose your weapon!!!:"
    echo "1) 🪨 Rock"
    echo "2) 📄 Paper"
    echo "3) ✂️ Scissors"
    echo "q) 😢 Quit"
    read -p "Enter your choice (1, 2, 3, or q): " player_input

    # When the player ends the game and plays a message depending on if the player or computer won the game
    if [[ "$player_input" == "q" || "$player_input" == "Q" ]]; then
        echo ""
        echo "=========================================="
        echo "👋 GAME SET! Let's see the final score:"
        echo "🧑 HUMANS: $player_score  |  🤖 Computers: $computer_score"
        if (( player_score > computer_score )); then
            echo "🏆 You managed to beat the MACHINES, HUMANITY IS SAVED!!!!"
        elif (( computer_score > player_score )); then
            echo "🤖 The machines won, Humanity has FAILED..."
        else
            echo "🤝 The war ends in a draw!"
        fi
        echo "=========================================="
        break
    fi

    # This validates the player input and assign the choices
    case "$player_input" in
        1) player_choice="Rock"; player_icon="🪨" ;;
        2) player_choice="Paper"; player_icon="📄" ;;
        3) player_choice="Scissors"; player_icon="✂️" ;;
        *)
            echo "❌ This chocie is unavailable, Please enter 1, 2, 3, or q."
            continue
            ;;
    esac

    # This allows the computer to generate a random number, making a choice of rock, paper, scissors between teh numbers of 1-3
    comp_index=$(( RANDOM % 3 ))
    comp_choice=${choices[$comp_index]}
    #these are the computer choice icons
    case "$comp_choice" in
        "Rock") comp_icon="🪨" ;;
        "Paper") comp_icon="📄" ;;
        "Scissors") comp_icon="✂️" ;;
    esac

    # Displays both choices the player and computer chose each round.
    echo ""
    echo "You chose:      $player_icon $player_choice"
    echo "The Computer chose: $comp_icon $comp_choice"
    echo "------------------------------------------"

    # This is where the computer determines who the winner is, if both the player and computer make the same choice, then its a draw through the equal values in score, and if the computer wins then 
    if [[ "$player_choice" == "$comp_choice" ]]; then
        echo "😲 It's a Tie! Make your MOVE once AGAIN!"
    elif [[ ("$player_choice" == "Rock" && "$comp_choice" == "Scissors") || \
            ("$player_choice" == "Scissors" && "$comp_choice" == "Paper") || \
            ("$player_choice" == "Paper" && "$comp_choice" == "Rock") ]]; then
        echo "🎉 HUMANITY WINS this round! $player_choice beats $comp_choice!"
        ((player_score++))
    else
        echo "😔 Humanity loses the battle, but not the war!!! $comp_choice beats $player_choice!"
        ((computer_score++))
    fi

    #this if then statement appears when the player score in above the computer score, or the latter
    if (( player_score > computer_score )); then
        echo "📊 HUMANITY IS IN THE LEAD!! -> You: $player_score | Computer: $computer_score"
    elif (( computer_score > player_score )); then
        echo "📊 MACHINES are in the lead... -> You: $player_score | Computer: $computer_score"
    fi
    
    

done