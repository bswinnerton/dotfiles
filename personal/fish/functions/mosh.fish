function mosh --wraps mosh -d "mosh into the main tmux session"
    command mosh $argv -- tmux new-session -A -s main
end
