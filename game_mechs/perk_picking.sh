#!/bin/bash
clear

source sub/text_utils.sh

create_page_break
text="pick one"

padding=''
for ((i=0; i<$(( $horizontal_middle - $(( ${#text} / 2 )) )); i++)); do padding+=' '; done
echo "$padding$text"
create_page_break

choice_1=$(find data/perks/ -type f | shuf -n 1)
    source $choice_1
    choice_1_name=$name
    choice_1_desc=$description
    choice_1_func=do_thing

choice_2=$(find data/perks/ -type f | shuf -n 1)
    source $choice_2
    choice_2_name=$name
    choice_2_desc=$description
    choice_2_func=do_thing

choice_3=$(find data/perks/ -type f | shuf -n 1)
    source $choice_3
    choice_3_name=$name
    choice_3_desc=$description
    choice_3_func=do_thing

card_1="
_________________________
|
| Name: $choice_1_name
| Description:
|   $choice_1_desc
|
|  /#
|   #
|  _#_
|  
|
|
L______________________/
"

card_2="
_________________________
|
| Name: $choice_2_name
| Description:
|   $choice_2_desc
|
|  /-\\
|    /
|  ___
|  
|
|
L______________________/
"

card_3="
_________________________
|
| Name: $choice_3_name
| Description:
|   $choice_3_desc
|
|  /-\\
|   _/
|    \\
|  \-/
|
|
L______________________/
"

echo
echo "$card_1 $card_2 $card_3"

while true; do
    echo
    declare -i choice
    read -n 1 -p "Which one?: " choice

    case $choice in
        1)$choice_1_func; break;;
        2)$choice_2_func; break;;
        3)$choice_3_func; break;;
        *)continue;;
    esac
done

attack_seq_i+=1

./game_mechs/game_view_gen.sh