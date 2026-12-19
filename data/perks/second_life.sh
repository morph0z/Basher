#!/bin/bash
source ./data/player_data.sh


export name="Extra Health"
export description="Get 1 more health point."

do_thing () {
    health+=1
    echo done
}; export -f do_thing
