#!/bin/bash
clear

source ./sub/text_utils.sh
source ./data/player_data.sh
source ./data/boss_data.sh

BLACK=$(tput setaf 0)
RED=$(tput setaf 1)
RESET=$(tput sgr0)

ground_char="${BLACK}X${RESET}"
wall_char="H"
attack_char="${RED}H${RESET}"

init_pos=false
damage_once=false
move_attack_once=false

create_map () {
    level_map=''

    declare -i width=$1
    declare -i hight=$2

    if [[ $init_pos == false ]]; then
        set_player_pos $(( $width / 2 )) $(( $hight / 2 )) 
        init_pos=true
    fi


    #if [[ $width -gt $(tput cols) ]]; then width=$(( $(tput cols) - 1 )); fi
    padding=''
    for ((j=0; j<$(( $horizontal_middle - $(( $width / 2 )) )); j++)); do padding+=' '; done

    for ((y=0; y<$hight; y++)); do
        
        level_map+="$padding $wall_char"

        for ((x=0; x<$width; x++)); do

            #Walls
            if [[ $y -eq 0 ]]; then level_map+=$wall_char; continue; fi
            if [[ $y -eq $(( $hight - 1 )) ]]; then level_map+=$wall_char; continue; fi
            if [[ $x -eq $player_char_x && $y -eq $player_char_y ]]; then level_map+=$player_char
            #Attacks
            elif [[ $y -eq $boss_attack_y ]]; then
                if [[ $x -ge $boss_attack_x && $x -lt $(( $boss_attack_x + $boss_attack_width )) ]]; then
                    level_map+=$attack_char
                else
                    level_map+=$ground_char
                fi
            #Ground
            else level_map+=$ground_char; fi

            #Player
            if [[ $player_char_x -ge $width ]]; then set_player_pos $width $player_char_y; fi
            if [[ $player_char_x -le 0 ]]; then set_player_pos 1 $player_char_y; fi

            if [[ $player_char_y -le 0 ]]; then set_player_pos $player_char_x 1; fi
            if [[ $player_char_y -ge $(( $hight - 2 )) ]]; then set_player_pos $player_char_x $(( $hight - 2 )); fi

            #Damage player
            if [[ $damage_once == false && $player_char_x -ge $boss_attack_x && $player_char_x -lt $(( $boss_attack_x + $boss_attack_width )) && $player_char_y -eq boss_attack_y ]]; then
                damage_once=true
                health=$(( $health - 1 ))
            elif [[ $damage_once == true && $player_char_y -ne boss_attack_y ]]; then damage_once=false; fi

            #Attacks move
            if [[ $move_attack_once == false ]]; then
                boss_attack_y+=1
                move_attack_once=true

                if [[ $boss_attack_y -gt $(( $hight - 2 )) ]]; then
                    next_attack
                    if [[ $attack_index -gt $number_of_attacks ]]; then
                        echo You Win
                        exit
                    fi
                fi
            fi
        done
        level_map+=$wall_char
        level_map+="\n"
    done
    move_attack_once=false

    echo -e "$level_map"
}

while true; do
    clear

    if [[ $health -le 0 ]]; then
        echo Game Over
        break
    fi


    #boss_view
    
    echo 

    create_page_break
    echo
    echo
    create_map 40 8

    echo 

    print_player_data
    player_inputs

done

