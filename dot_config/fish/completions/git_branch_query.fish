# Optional initial fzf query: local branch names
complete -c git_branch_query -f -n 'test (count (commandline -opc)) -eq 1' \
    -a '(git branch --format="%(refname:short)" 2>/dev/null)'
