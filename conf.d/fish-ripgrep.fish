function _fish_ripgrep_grep --wraps rg
    if set -q ripgrep_params; and test -n "$ripgrep_params"
        set -l params (string split ' ' -- $ripgrep_params)
        command rg $params $argv
    else
        command rg --smart-case \
            --hidden \
            --follow \
            --no-heading \
            $argv
    end
end

function _fish_ripgrep_uninstall --on-event fish-ripgrep_uninstall
    functions --erase _fish_ripgrep_grep
    functions --erase rgrep grep rga rgc rgf rgi rgl
end

# Only change the behavior of interactive shells; scripts keep the real grep
status is-interactive; or return
test "$TERM" = dumb; and return

if not command -q rg
    echo "fish-ripgrep: ripgrep is not installed" >&2
    return
end

if command -q grep
    alias rgrep (command -v grep)
end
alias grep _fish_ripgrep_grep

alias rga _fish_ripgrep_rga # Search all files
alias rgc _fish_ripgrep_rgc # Count matching lines per file
alias rgf _fish_ripgrep_rgf # List files that would be searched
alias rgi _fish_ripgrep_rgi # Search with case-insensitive matching
alias rgl _fish_ripgrep_rgl # List only files containing matches
