#!/bin/bash
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[0;37m'
NC='\033[0m' # No Color (reset)

BOLD='\033[1m'
UNDERLINE='\033[4m'

BG_RED='\033[41m'
BG_GREEN='\033[42m'
BG_BLUE='\033[44m'

source .env

read_log_file() {
    > $1


    while IFS= read -r line; do
        echo "Name: $line"
    done < $1
}

log_file() {
    for i in "$1"; do
        echo "$(basename "$i")" >> backup_list_movies.log
    done
        echo "Movies added to log file"
}

backup() {
    for i in "$1"; do 
            while IFS= read -r line; do
                if [[ $line == $(basename "$i") ]]; then
                    echo "found:" $line
                    echo "BACKING UP" $line...
                    cp -r "$1" $3
                    echo -n "["
                    for i in {1..50}; do
                        echo -n "#"
                        sleep 0.2
                    done
                    echo -n "]"
                    echo -en "${BOLD}${GREEN}BACKUP COMPLETED...${NC}"

                    break
                else 
                    echo -e "${BG_RED} ERROR ${NC} Something went wrong"
                    break
                fi
            done < $2
    done
}

if [ -e /dev/disk/by-label/$SSD_NAME ]; then
    echo -e "${BOLD}${GREEN}SSD CONNECTED...${NC}"

    # log_file "$MEDIA_PATH/streaming/movies/*"

    # read_log_file backup_list_movies.log

    # backup "/home/ubuntu/Documents/2001 - A Space Odyssey (1968)" backup_list_movies.log /run/media/ubuntu/500GB  
    
else   
    echo -e "${BOLD}${BG_RED}SSD NOT CONNECTED...${NC}"
fi

# ls /home/ubuntu/Documents/"2001 - A Space Odyssey (1968)"

