#!/bin/bash

export name="Something Random"
export description="Get a random pick."

do_thing () {
    choice_rand=$(find data/perks/ -type f | shuf -n 1)
    source $choice_rand
    $do_thing
}; export -f do_thing
