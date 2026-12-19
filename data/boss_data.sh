#!/bin/bash
source sub/text_utils.sh

declare -i attack_seq_i=0

declare -i boss_attack_x=20
declare -i boss_attack_y=-1

declare -i boss_move_speed=1
declare -i boss_attack_width=20
print_boss_attack () {
    echo "AttackPos:($boss_attack_x, $boss_attack_y)"
    echo "width:$boss_attack_width"
}; export -f print_boss_attack

declare -ix number_of_attacks=$(jq --arg jq_seq_i "$attack_seq_i" '.attackSequences[$jq_seq_i|tonumber] | length'  data/attack_order.json)
number_of_attacks=$(( $number_of_attacks - 1 ))

declare -ix attack_index=0
next_attack () {
    attack_index+=1
    boss_attack_y=-1

    boss_attack_x=$(jq --arg jq_i "$attack_index"\
                        --arg jq_seq_i "$attack_seq_i"\
    '.attackSequences[$jq_seq_i|tonumber][$jq_i|tonumber].x' data/attack_order.json)
    
    boss_attack_width=$(jq --arg jq_i "$attack_index"\
                        --arg jq_seq_i "$attack_seq_i"\
    '.attackSequences[$jq_seq_i|tonumber][$jq_i|tonumber].width' data/attack_order.json)
}; export -f print_boss_attack