if status is-interactive
    set -g fish_greeting
end

function ta --description "Attach to the most recent tmux session or create one"
    if not command -q tmux
        echo "tmux is not installed"
        return 1
    end

    if set -q TMUX
        tmux display-message "Already inside tmux"
        return 0
    end

    tmux attach 2>/dev/null; or tmux new-session
end

function tn --description "Create or attach a named tmux session"
    if not command -q tmux
        echo "tmux is not installed"
        return 1
    end

    if test (count $argv) -lt 1
        echo "usage: tn <session-name>"
        return 1
    end

    set -l session $argv[1]
    tmux has-session -t "$session" 2>/dev/null
    and tmux attach -t "$session"
    or tmux new-session -s "$session"
end

function tls --description "List tmux sessions"
    if not command -q tmux
        echo "tmux is not installed"
        return 1
    end

    tmux list-sessions
end
