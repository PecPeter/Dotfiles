#!/bin/bash

# Setup configuration file paths
config_file="$HOME/.config/hypr/hyprland.conf"
config_file_source_1="source = ~\/.config\/hypr\/monitors-main-computer.conf"
workspace_source_1="source = ~\/.config\/hypr\/workspaces-monitors-main-computer.conf"
config_file_source_2="source = ~\/.config\/hypr\/monitors-dual-computer.conf"
workspace_source_2="source = ~\/.config\/hypr\/workspaces-monitors-dual-computer.conf"
config_file_source_3="source = ~\/.config\/hypr\/monitors-main-computer-tv.conf"
workspace_source_3="source = ~\/.config\/hypr\/workspaces-monitors-main-computer-tv.conf"
config_file_source_4="source = ~\/.config\/hypr\/monitors-tv.conf"
workspace_source_4="source = ~\/.config\/hypr\/workspaces-monitors-tv.conf"

# Find the line to edit in main config file
# cat -n : add line numbers to the text
# sed -n "/MONITOR CONFIGURATION/p" : finds the line with MONITOR CONFIGURATION and prints line
# sed -n "s/^[ ]*//p" : removes all spaces from the line
# cut -d $'\t' -f 1: splits the line up using tab as a delimiter and returns the first entry
line_number=$(cat -n "$config_file" | sed -n '/MONITOR CONFIGURATION/p' | sed -n 's/^[ ]*//p' | cut -d $'\t' -f 1)
line_number=$(($line_number + 1))
new_configuration=""

if [[ $1 == '1' ]]; then
	new_configuration="$config_file_source_1"
elif [[ $1 == '2' ]]; then
	new_configuration="$config_file_source_2"
elif [[ $1 == '3' ]]; then
	new_configuration="$config_file_source_3"
elif [[ $1 == '4' ]]; then
	new_configuration="$config_file_source_4"
fi

if [[ $new_configuration != "" ]]; then
#	echo "${line_number}s/.*/${new_configuration}/"
	sed -i "${line_number}s/.*/${new_configuration}/" "${config_file}"
fi

# Find the line to edit in main config file
# cat -n : add line numbers to the text
# sed -n "/MONITOR CONFIGURATION/p" : finds the line with MONITOR CONFIGURATION and prints line
# sed -n "s/^[ ]*//p" : removes all spaces from the line
# cut -d $'\t' -f 1: splits the line up using tab as a delimiter and returns the first entry
line_number=$(cat -n "$config_file" | sed -n '/WORKSPACES CONFIGURATION/p' | sed -n 's/^[ ]*//p' | cut -d $'\t' -f 1)
line_number=$(($line_number + 1))
new_configuration=""

if [[ $1 == '1' ]]; then
	new_configuration="$workspace_source_1"
elif [[ $1 == '2' ]]; then
	new_configuration="$workspace_source_2"
elif [[ $1 == '3' ]]; then
	new_configuration="$workspace_source_3"
elif [[ $1 == '4' ]]; then
	new_configuration="$workspace_source_4"
fi

if [[ $new_configuration != "" ]]; then
#	echo "${line_number}s/.*/${new_configuration}/"
	sed -i "${line_number}s/.*/${new_configuration}/" "${config_file}"
fi
