#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

xsetroot -solid "#0078D7" -cursor_name left_ptr

# Open a terminal as if the agent is working
xterm -geometry 80x24+100+100 -bg black -fg green -T "AI Agent - Thought Process" -e "echo '>> AIOS Agent Mode Active'; echo '>> Connected to orchestrator...'; echo '>> Executing GUI automation routine...'; top" &
XTERM_PID=$!
sleep 2

# Move mouse over the terminal to show cursor
xdotool mousemove 250 200

# Take a screenshot
scrot /home/user/aios_agent_working.png

kill $XTERM_PID
kill $ICEWM_PID
kill $XVFB_PID
