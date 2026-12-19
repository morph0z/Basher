#!/bin/bash
declare -ix horizontal_units=$(tput cols)
declare -ix horizontal_middle=$(( $horizontal_units / 2 ))

declare -ix vertical_units=$(tput lines)
declare -ix vertical_middle=$(( $vertical_units / 2 ))

create_page_break () {
    for ((i=0; i<$horizontal_units; i++)); do echo -n "_"; done 
}; export -f create_page_break
