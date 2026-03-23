#!/bin/bash

clear

==========================

CYBERPUNK COLORS

==========================

GREEN='\033[38;5;46m'
PINK='\033[38;5;198m'
BLUE='\033[38;5;51m'
YELLOW='\033[38;5;226m'
RED='\033[1;91m'
RESET='\033[0m'

MODEL=$(getprop ro.product.model 2>/dev/null)
VENDOR=$(getprop ro.product.manufacturer 2>/dev/null)

PASSWORD="darkdevil"

==========================

TYPEWRITER EFFECT

==========================

type_writer(){

text="$1"

for ((i=0;i<${#text};i++))
do
printf "${GREEN}${text:$i:1}${RESET}"
sleep 0.03
done

echo

}

==========================

MATRIX RAIN

==========================

matrix_rain(){

clear

if command -v cmatrix >/dev/null 2>&1
then
cmatrix -C green -b -u 10
else

cols=$(tput cols)

for i in {1..40}
do
line=""
for ((j=0;j<cols;j++))
do
rand=$((RANDOM%2))
line+=$rand
done
echo -e "${GREEN}$line${RESET}"
sleep 0.03
done

fi

clear

}

==========================

CYBER BANNER

==========================

banner(){

clear

echo -e "${PINK}"

echo "██████╗  █████╗ ██████╗ ██╗  ██╗"
echo "██╔══██╗██╔══██╗██╔══██╗██║ ██╔╝"
echo "██║  ██║███████║██████╔╝█████╔╝ "
echo "██║  ██║██╔══██║██╔══██╗██╔═██╗ "
echo "██████╔╝██║  ██║██║  ██║██║  ██╗"
echo "╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝"

echo
echo -e "${GREEN}       DARK DEVIL SK JARVIS TERMINAL${RESET}"
echo

}

==========================

LOGIN

==========================

login(){

banner

read -s -p "Enter Password : " pass
echo

if [ "$pass" != "$PASSWORD" ]
then
echo -e "${RED}ACCESS DENIED${RESET}"
sleep 2
exit
fi

echo -e "${GREEN}ACCESS GRANTED${RESET}"
sleep 1

}

==========================

SYSTEM SCAN

==========================

system_scan(){

banner

type_writer "[+] Scanning Device"
sleep 1
type_writer "[+] Checking Network"
sleep 1
type_writer "[+] Detecting Hardware"
sleep 1
type_writer "[✓] Scan Complete"

read -p "Press Enter..."

}

==========================

DASHBOARD

==========================

dashboard(){

clear

echo -e "${YELLOW}"
echo "════════════════════════════════"
echo " DARK DEVIL SK SYSTEM DASHBOARD"
echo "════════════════════════════════"
echo -e "${RESET}"

echo
echo "User     : $(whoami)"
echo "Device   : $VENDOR $MODEL"
echo "Kernel   : $(uname -r)"
echo "Shell    : $SHELL"

echo
free -h
echo
df -h /

read -p "Press Enter..."

}

==========================

CYBER HUD

==========================

hud(){

clear

echo -e "${PINK}"

echo "╔════════════════════════════╗"
echo "        CYBER HUD"
echo "╠════════════════════════════╣"

echo " USER   : $(whoami)"
echo " DEVICE : $VENDOR $MODEL"
echo " KERNEL : $(uname -r)"
echo " CPU    : $(uptime)"

echo "╚════════════════════════════╝"

read -p "Press Enter..."

}

==========================

IMPROVED JARVIS WAKE WORD

==========================

jarvis(){

if ! command -v termux-speech-to-text >/dev/null 2>&1
then
pkg install termux-api -y >/dev/null 2>&1
fi

clear
echo -e "${BLUE}Jarvis standby mode... Say 'Jarvis'${RESET}"

while true
do

voice=$(termux-speech-to-text)

voice=$(echo "$voice" | tr '[:upper:]' '[:lower:]')

echo "Heard: $voice"

if [[ "$voice" == "jarvis" ]]
then

termux-tts-speak "Yes hacker, I am listening"

echo "Speak command..."

cmd=$(termux-speech-to-text)

cmd=$(echo "$cmd" | tr '[:upper:]' '[:lower:]')

echo "Command: $cmd"

case "$cmd" in

scan)

termux-tts-speak "Starting system scan"
system_scan
;;

matrix)

termux-tts-speak "Launching matrix rain"
matrix_rain
;;

dashboard)

termux-tts-speak "Opening dashboard"
dashboard
;;

hud)

termux-tts-speak "Opening cyber hud"
hud
;;

terminal)

termux-tts-speak "Launching terminal"
start_terminal
;;

time)

termux-tts-speak "Showing time"
date
;;

exit)

termux-tts-speak "Jarvis going offline"
break
;;

*)

termux-tts-speak "Command not recognized"
;;

esac

fi

done

}

==========================

HACKER TERMINAL

==========================

start_terminal(){

matrix_rain
banner

type_writer "[✓] DARK DEVIL SK TERMINAL READY"

sleep 1
exec $SHELL

}

==========================

ANIMATED MENU

==========================

options=(
"Start Hacker Terminal"
"System Scan"
"System Dashboard"
"Cyber HUD"
"Matrix Rain"
"Jarvis Voice Assistant"
"Exit"
)

selected=0
frames=("▶" "▸" "▹" "▸")
frame=0

menu(){

while true
do

banner

echo "Use ↑ ↓ and Enter"
echo

arrow=${frames[$frame]}

for i in "${!options[@]}"
do
if [ $i -eq $selected ]
then
echo -e "${GREEN}${arrow} ${options[$i]}${RESET}"
else
echo "  ${options[$i]}"
fi
done

frame=$(( (frame+1) % ${#frames[@]} ))

read -rsn1 key

if [[ "$key" == $'\e' ]]
then
read -rsn2 key

case "$key" in

"[A")
((selected--))
if [ $selected -lt 0 ]; then
selected=$((${#options[@]}-1))
fi
;;

"[B")
((selected++))
if [ $selected -ge ${#options[@]} ]; then
selected=0
fi
;;

esac

elif [[ "$key" == "" ]]
then

case $selected in

0) start_terminal ;;
1) system_scan ;;
2) dashboard ;;
3) hud ;;
4) matrix_rain ;;
5) jarvis ;;
6) exit ;;

esac

fi

sleep 0.07
clear

done

}

==========================

START

==========================

login
menu
