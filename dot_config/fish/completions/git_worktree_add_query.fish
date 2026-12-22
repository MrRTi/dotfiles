# Optional initial fzf query: an existing local branch, or type a new name
complete -c git_worktree_add_query -f -n 'test (count (commandline -opc)) -eq 1' \
    -a '(git branch --format="%(refname:short)" 2>/dev/null)'
