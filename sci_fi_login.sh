#!/bin/bash
clear
# ================== PROJECT SHEILD: KEYBOARD INTERRUPT PROTECTION ==================
# Disable CTRL+C (SIGINT), CTRL+Z (SIGTSTP), CTRL+\ (SIGQUIT)
trap "" SIGINT   # Block CTRL+C
trap "" SIGTSTP  # Block CTRL+Z
trap "" SIGQUIT  # Block CTRL+\

# Display the custom banner


echo -e "┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓"
echo -e "┃                                                                                    ┃"
echo -e "┃  ██████ ██    ██ ██████  ██   ██ ███████ ██████  ████████ ██████   █████  ██   ██  ┃"
echo -e "┃ ██       ██  ██  ██   ██ ██   ██ ██      ██   ██    ██    ██   ██ ██   ██  ██ ██   ┃"
echo -e "┃ ██        ████   ██████  ███████ █████   ██████     ██    ██████  ███████   ███    ┃"
echo -e "┃ ██         ██    ██      ██   ██ ██      ██   ██    ██    ██   ██ ██   ██  ██ ██   ┃"
echo -e "┃  ██████    ██    ██      ██   ██ ███████ ██   ██    ██    ██   ██ ██   ██ ██   ██  ┃"
echo -e "┃                                                                                    ┃"
echo -e "┃    ████████████████████████████████████████████████████████████████████████████    ┃"
echo -e "┃    ████████████████████████████████████████████████████████████████████████████    ┃"
echo -e "┃    ███  ████████ █████████████████████████████████████████████████ ████████  ██    ┃"
echo -e "┃    ███  ████████ █████████████████████████████████████████████████ ████████  ██    ┃"
echo -e "┃    ███   ──────────  UNAUTHORIZED ACCESS IS STRICTLY PROHIBITED ──────────   ██    ┃"
echo -e "┃    ███   ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   ██    ┃"
echo -e "┃    ███   █████████████████████████████████████████████████████████████████   ██    ┃"
echo -e "┃    ███   ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   ██    ┃"
echo -e "┃    ███   █████████████████████████████████████████████████████████████████   ██    ┃"
echo -e "┃    ████████████████████████████████████████████████████████████████████████████    ┃"
echo -e "┃    ████████████████████████████████████████████████████████████████████████████    ┃"
echo -e "┃    ████████████████████████████████████████████████████████████████████████████    ┃"
echo -e "┃    ████████████████████████████████████████████████████████████████████████████    ┃"
echo -e "┃                                                                                    ┃"
echo -e "┃                    Access attempts are being monitored and logged                  ┃"
echo -e "┃ Unauthorized access will result in immediate system lockdown and data destruction  ┃"
echo -e "┃                   Proceed only if you have legitimate authorization                ┃"
echo -e "┃                                                                                    ┃"
echo -e "┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛"


attempts=3
audio_played=false

while [ $attempts -gt 0 ]; do
    echo -e "\e[1;34m"
    read -p "Username: " username
    echo -e "\e[0m"
    read -sp "Password: " password
    echo ""

    # Check if the entered credentials match
    if [ "$username" == "CYPHERTRAX" ] && [ "$password" == "IAMCYPHERTRAX" ]; then

clear

# Play audio after the success message
/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -c "(New-Object Media.SoundPlayer 'C:\Users\CypherTrax\Documents\Project_SHEILD\AccessGranted.wav').PlaySync();" & disown

sleep 0.5

# Moved banner and success message before playing the audio
echo -e "      \e[1;32mAccess Granted. Welcome, Cyphertrax. System resources are now available.\e[0m"





#        clear

 #       if [ "$audio_played" = false ]; then  # Added missing 'then'
  #          powershell.exe -c "(New-Object Media.SoundPlayer 'C:\Users\CYBERTRON\Documents\Project_SHEILD\AccessGranted.wav').PlaySync()"  # Corrected 'PlayS>' to 'PlaySync()' &
   #         audio_played=true
    #    fi

     #   echo -e "      \e[1;32mAccess Granted. Welcome, Cyphertrax. System resources are now available.\e[0m"
        break
    else
        attempts=$((attempts-1))

sleep 0.5


if [ $attempts -gt 0 ]; then

            echo -e "          \e[1;31mAccess Denied. $attempts attempt(s) remaining. Please verify your credentials.\e[0m"
/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -c "(New-Object Media.SoundPlayer 'C:\Users\CypherTrax\Documents\Project_SHEILD\AccessDenied.wav').PlaySync();" \ >/dev/null 2>&1 & disown

sleep 0.5
        else
            echo -e "\e[1;31m"
            echo "          ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓"
            echo "          ┃  Critical Security Breach Detected         ┃"
            echo "          ┃  Unauthorized access has reached threshold ┃"
            echo "          ┃  Initiating System Corruption Protocol...  ┃"
            echo "          ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛"
            echo -e "\e[0m"

            # Play audio via PowerShell
# Set volume to 100% using PowerShell once

# Play audio via PowerShell in background
/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -c "
    # Load the necessary COM object to control audio
    Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;
public class Audio {
    [DllImport(\"user32.dll\")]
    public static extern void keybd_event(byte bVk, byte bScan, int dwFlags, int dwExtraInfo);

    public const int KEYEVENTF_EXTENDEDKEY = 0x1;
    public const int KEYEVENTF_KEYUP = 0x2;
    public const int VK_VOLUME_UP = 0xAF;
    public const int VK_VOLUME_MUTE = 0xAD;

    public static void MuteAndSetVolumeTo100() {
        // Mute the volume to ensure a consistent starting point
        keybd_event(VK_VOLUME_MUTE, 0, KEYEVENTF_EXTENDEDKEY, 0);
        keybd_event(VK_VOLUME_MUTE, 0, KEYEVENTF_KEYUP, 0);

        // Increase volume to 100%
        for (int i = 0; i < 50; i++) {
            keybd_event(VK_VOLUME_UP, 0, KEYEVENTF_EXTENDEDKEY, 0);
            keybd_event(VK_VOLUME_UP, 0, KEYEVENTF_KEYUP, 0);
        }
    }
}
'@;
    # Mute and set volume to 100%
    [Audio]::MuteAndSetVolumeTo100();

    # Play the sound
    Add-Type -TypeDefinition @'
using System.Media;
public class Sound {
    public static void Play(string path) {
        SoundPlayer player = new SoundPlayer(path);
        player.PlaySync();
    }
}
'@;
    [Sound]::Play('C:\Users\CypherTrax\Documents\Project_SHEILD\FinalAudio.wav')
" &





           # Delay for 4 seconds before starting the corruption simulation
            sleep 6

            # Corruption simulation running in the foreground
            total_duration=8
            for ((i=1; i<=total_duration; i++)); do
                bar=$(printf "%-${i}s" "#")
                echo -ne "\e[1;31mCorruption in Progress... [${bar// /#}] $((i*100/total_duration))%\r"
                sleep 1
            done

            echo -e "\n\e[1;31mSystem Corrupted Successfully. All data has been erased.\e[0m"
            echo -e "\e[1;31mExiting Terminal...\e[0m"
            exit 1
        fi
    fi
done

