#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Prompt: prefer Starship if available, else fall back to a simple PS1
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
else
  PS1='[\u@\h \W]\$ '
fi

# Optional: common colored tools
alias ls='ls --color=auto'
alias grep='grep --color=auto'


 alias edithypr='xed ~/.config/hypr/hyprland.conf'                                                                                                                                                              
 alias backuphypr='cp /etc/hypr/hyprconfig.conf /etc/hypr/hyprconfig.conf.bak'                                                                                                                            
                                                                                                                                                                                                                  
 # Starship config file editing aliases                                                                                                                                                                           
 alias editstarship='xed ~/.config/starship.toml'                                                                                                                                                                
 alias backupstarship='cp ~/.config/starship.toml ~/.config/starship.toml.bak'                                                                                                                                    
                                                                                                                                                                                                                  
 # Wayland config file editing aliases                                                                                                                                                                            
 alias editwayland='xed ~/.config/wayland.conf'                                                                                                                                                                  
 alias backupwayland='cp ~/.config/wayland.conf ~/.config/wayland.conf.bak'       

 alias apollo='python3 hacker/bot.py'       

 alias brc='xed ~/.bashrc'
 alias src='source ~/.bashrc'
 alias telehack='ssh -p 2222 x421@telehack.com'
 alias hack='python3 ~/hacker/apollo.py'
 alias chronos='python3 ~/hacker/chronos.py'
 alias radio='python3 ~/hacker/stream.py'
 alias mon='python3 ~/hacker/apmon.py'
 alias cast='bash ~/hacker/cast.sh'
 alias polly='python3 ~/hacker/speakbot.py'
 alias thr='python3 ~/hacker/telehack.py'

# ╔══════════════════════════════════════════════════════════════╗
# ║             🚀  APOLLO-CYBER UTILITY PACK v1.0              ║
# ║        Neon Blue / White Themed Functions & Aliases         ║
# ╚══════════════════════════════════════════════════════════════╝

# ─── COLORS ───────────────────────────────────────────────
CYAN="\033[1;96m"
WHITE="\033[97m"
RESET="\033[0m"

screenshot() {
    timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
    mkdir -p ~/Pictures/Screenshots
    hyprshot -m output -o ~/Pictures/Screenshots -f "screenshot_$timestamp.png"
}

 function escp() {                                                                                                                                                                                      
     echo "local path to the folder/file: "                                                                                                                                       
     read local_path                                                                                                                                                                                            
     echo "username on the remote host: "                                                                                                                                                              
     read username                                                                                                                                                                                              
     echo "remote host address:"                                                                                                                                                                      
     read remote_host                                                                                                                                                                                           
     echo "path on the remote server where you want to copy the folder/file:"                                                                                                                         
     read remote_path                                                                                                                                                                                           
     scp -r "$local_path" "$username"@"$remote_host":"$remote_path"                                                                                                                                             
     echo "Transfer initiated!"                                                                                                                                                                                 
 }    


# ─── PACKAGE MANAGEMENT ───────────────────────────────────
getpac()     { sudo pacman -S --needed "$@"; }      # install pacman packages
getmod()     { pip install --break-system-packages "$@"; }  # install python modules
getaur()     { yay -S --needed "$@"; }              # AUR installs
findpac()    { pacman -Ss "$@"; }                   # search pacman repos
findaur()    { yay -Ss "$@"; }                      # search AUR
rempac()     { sudo pacman -Rns "$@"; }             # remove package
upall()      { sudo pacman -Syu; }                  # full system upgrade
pkglist()    { pacman -Qe > ~/pkglist.txt && apollo_msg "Saved to ~/pkglist.txt"; }
cleancache() { sudo paccache -r; }

# ─── PYTHON / DEV TOOLS ───────────────────────────────────
pyoutdated() { pip list --outdated; }
pyup()       { pip list --outdated --format=freeze | cut -d= -f1 | xargs -n1 pip install -U; }
mkvenv()     { python -m venv "$1" && source "$1/bin/activate"; }
pyrun()      { time python "$@"; }

# ─── NETWORK / RECON SHORTCUTS ─────────────────────────────
myip()       { curl -s ifconfig.me; echo; }
lanip()      { hostname -I | awk '{print $1}'; }
fping()      { ping -c 4 "$@"; }
fastscan()   { sudo nmap -F "$@"; }
portscan()   { sudo nmap -sS "$@"; }
whosrv()     { whois "$@"; }
dnsq()       { dig +short "$@"; }
portcheck()  { nc -zv "$1" "$2"; }
trace()      { traceroute "$@"; }

# ─── SYSTEM / PROCESS HELPERS ──────────────────────────────
sysmon()     { btop || htop; }
du1()        { du -h --max-depth=1 "$@" | sort -hr | head; }
memtop()     { ps aux --sort=-%mem | head; }
cputemp()    { sensors | grep 'Core'; }
upt()        { uptime -p; }

# ─── CONFIG / UTILITY / THEME ──────────────────────────────
relo()       { source ~/.bashrc && apollo_msg "Reloaded .bashrc"; }
neonfetch()  { neofetch --ascii_distro Arch --colors 6 7 6 7 6 7; }
cfgbash()    { nano ~/.bashrc; }
cfghypr()    { nano ~/.config/hypr/hyprland.conf; }
cfgstar()    { nano ~/.config/starship.toml; }
recent()     { history | tail -20; }
lock()       { hyprlock; }

# Play videos from almost any site at medium quality
video() {
    if [ -z "$1" ]; then
        echo "Usage: video <url>"
        return 1
    fi

    # Use yt-dlp to get medium-quality streams
    local URL="$1"

    # Medium-quality selector (720p or closest)
    local QUALITY="bestvideo[height<=720]+bestaudio/best[height<=720]"

    mpv "$(yt-dlp -g -f "$QUALITY" "$URL")"
}

ascii() {
    if [ -z "$1" ]; then
        echo "Usage: ascii <url>"
        return 1
    fi

    tplay -b brave -g -f 24 "$1"
}

yts() {
    if [ $# -eq 0 ]; then
        echo "Usage: yts <search terms>"
        return 1
    fi

    local query="$*"

    # 1. Search YouTube: get 10 results as "TITLE | URL"
    local selection=$(
        yt-dlp "ytsearch10:${query}" \
            --print "%(title)s | %(webpage_url)s" 2>/dev/null \
        | fzf --prompt="YouTube > " --height=80% --border
    )

    # If nothing chosen, bail
    [ -z "$selection" ] && return 0

    # 2. Extract URL after " | "
    local url="${selection##* | }"

    # 3. Ask how to play
    echo "Play with: [m]pv, [t]play (ascii), [q]uit?"
    read -r choice

    case "$choice" in
        m|M|"")
            mpv --msg-level=ffmpeg=no "$url"
            ;;
        t|T)
            tplay -b brave "$url"
            ;;
        *)
            echo "Aborted."
            ;;
    esac
}

# --- Secure Copy Helper ---
send() {
    if [[ $# -ne 2 ]]; then
        echo "Usage: send <file> <user@ip>"
        echo "For Authorized Users Only"
        return 1
    fi

    local file="$1"
    local target="$2"

    if [[ ! -f "$file" ]]; then
        echo "Error: File '$file' not found."
        return 1
    fi

    echo "Sending '$file' to '$target:~/' ..."
    scp "$file" "$target:~/"
}
# --- end ---





export PATH="$HOME/.cabal/bin:$PATH"
export PATH="$HOME/.cabal/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
