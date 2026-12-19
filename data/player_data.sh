#!/bin/bash
export player_char="\e[32m@\e[0m"


declare -i health=3
declare -i read_speed=90

declare -i player_char_x=4
declare -i player_char_y=4

reset_player_pos () {
    player_char_x=0
    player_char_y=0
}; export -f reset_player_pos

set_player_pos () {

    declare -i x_val=$1
    declare -i y_val=$2

    player_char_x=$x_val
    player_char_y=$y_val
}; export -f set_player_pos

print_player_data () {
    #pos data
    echo "Position: ($player_char_x, $player_char_y)"
    echo "Health: $health"

}; export -f print_player_data

#Movement functions
player_move_up () {
    player_char_y=$(( $player_char_y - 1 ))
}; export -f player_move_up

player_move_down () {
    player_char_y+=1
}; export -f player_move_down

player_move_left () {
    player_char_x=$(( $player_char_x - 1 ))
}; export -f player_move_left

player_move_right () {
    player_char_x+=1
}; export -f player_move_right

player_inputs () {
    inverse=100

    read -n 1 -p "Move: " movement
    case $movement in
        'w')player_move_up;;
        's')player_move_down;;
        'a')player_move_left;;
        'd')player_move_right;;
    esac
    sleep 0.$(( $inverse - $read_speed ))
}; export -f player_inputs