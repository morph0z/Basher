#!/bin/bash

source sub/text_utils.sh

clear


info="Fullscreen your terminal for the best experience."
info_len=$(( ${#info} / 2 ))
padding=''
for ((i=0; i<$(( $horizontal_middle - $info_len )); i++)); do padding+=' '; done

for ((i=0; i<$(( $vertical_units / 2 )); i++)); do echo;done

create_page_break
echo "$padding$info"
create_page_break

sleep 3

./game_mechs/game_view_gen.sh