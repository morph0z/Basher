#!/bin/bash
source ./data/player_data.sh

export name="Read Speed Boost"
export description="Increase the spead at which your input are read."

do_thing () {
    if [[ $read_speed -lt 100 ]]; then read_speed+=10; fi
}; export -f do_thing

