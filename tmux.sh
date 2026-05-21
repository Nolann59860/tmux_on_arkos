#!/bin/bash

chmod +x /roms/tools/tmux/tmux.linux-arm64
/roms/tools/tmux/tmux.linux-arm64 kill-session -t main 2>/dev/null

# create a tmp tmux .sh
cat > /tmp/launch_tmux.sh << 'EOF'
#!/bin/bash
export TERM=xterm-256color
/roms/tools/tmux/tmux.linux-arm64 new-session -s main -A
EOF
chmod +x /tmp/launch_tmux.sh

# fix reback to es directly
sudo nohup openvt -c 4 -s -f -- /tmp/launch_tmux.sh &

# waiting 2s to start tmux
sleep 2

# start tty4 mode
sudo chvt 4

# wait tty4
while sudo /roms/tools/tmux/tmux.linux-arm64 has-session -t main 2>/dev/null; do
    sleep 2
done

# reback to es when tmux as command "exit"
sudo systemctl restart emulationstation
