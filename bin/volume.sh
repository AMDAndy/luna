#!/bin/bash

# Destroy existing links to avoid conflicts
pw-link -d AUX:monitor_FL VAIO:playback_FL
pw-link -d AUX:monitor_FR VAIO:playback_FR

# Set volume for AUX to VAIO at 40%
pw-link AUX:monitor_FL VAIO:playback_FL props='{link.volume:0.4}'
pw-link AUX:monitor_FR VAIO:playback_FR props='{link.volume:0.4}'

# Set volume for AUX to Headphones at 80%
# Replace "Headphones" with your actual headphone sink name
# You can find the name by running `pw-link -O -l`
# pw-link -d AUX:monitor_FL Headphones:playback_FL
# pw-link -d AUX:monitor_FR Headphones:playback_FR
# pw-link AUX:monitor_FL Headphones:playback_FL props='{link.volume:0.8}'
# pw-link AUX:monitor_FR Headphones:playback_FR props='{link.volume:0.8}'

# Set volume for Microphone to VAIO at 80%
# Replace "Microphone" with your actual microphone source name
# You can find the name by running `pw-link -I -l`
# pw-link -d Microphone:capture_FL VAIO:playback_FL
# pw-link -d Microphone:capture_FR VAIO:playback_FR
# pw-link Microphone:capture_FL VAIO:playback_FL props='{link.volume:0.8}'
# pw-link Microphone:capture_FR VAIO:playback_FR props='{link.volume:0.8}'

echo "Volume levels set."
echo "AUX -> VAIO: 40%"
# echo "AUX -> Headphones: 80%"
# echo "Microphone -> VAIO: 80%"