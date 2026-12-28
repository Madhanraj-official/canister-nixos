{
  vimMode = ''
    # Vim mode
    bindkey -v
    export KEYTIMEOUT=1

    # Insert mode
    bindkey -M viins 'jk' vi-cmd-mode
    bindkey -M viins 'jj' vi-cmd-mode

    bindkey -M viins '^h' backward-char
    bindkey -M viins '^l' forward-char
    bindkey -M viins '^j' down-line-or-history
    bindkey -M viins '^k' up-line-or-history

    bindkey -M viins '^a' beginning-of-line
    bindkey -M viins '^e' end-of-line

    bindkey -M viins '^[b' backward-word
    bindkey -M viins '^[w' forward-word

    bindkey -M viins '^u' backward-kill-line
    bindkey -M viins '^k' kill-line
    bindkey -M viins '^w' backward-kill-word
    bindkey -M viins '^?' backward-delete-char

    bindkey -M viins '^\_' undo
    bindkey -M viins '^y' yank
    bindkey -M viins '^p' yank-pop
    bindkey -M viins '^v' edit-command-line

    # Normal mode
    bindkey -M vicmd 'H' beginning-of-line
    bindkey -M vicmd 'L' end-of-line
    bindkey -M vicmd '0' beginning-of-line
    bindkey -M vicmd '$' end-of-line

    bindkey -M vicmd 'w' forward-word
    bindkey -M vicmd 'b' backward-word
    bindkey -M vicmd 'e' forward-word-end

    bindkey -M vicmd 'k' up-line-or-history
    bindkey -M vicmd 'j' down-line-or-history

    bindkey -M vicmd 'x' delete-char
    bindkey -M vicmd 'dd' kill-whole-line
    bindkey -M vicmd 'cc' kill-whole-line
    bindkey -M vicmd 'yy' yank-whole-line

    bindkey -M vicmd 'u' undo
    bindkey -M vicmd '^r' redo

    bindkey -M vicmd '/' history-incremental-search-backward
    bindkey -M vicmd '?' history-incremental-search-forward
    bindkey -M vicmd 'n' history-search-forward
    bindkey -M vicmd 'N' history-search-backward

    bindkey -M vicmd 'v' edit-command-line
  '';
}
