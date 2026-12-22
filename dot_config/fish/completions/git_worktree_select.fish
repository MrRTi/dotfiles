# Optional initial fzf query: branches checked out in worktrees
complete -c git_worktree_select -f -n 'test (count (commandline -opc)) -eq 1' \
    -a '(git worktree list --porcelain 2>/dev/null | string replace -rf "^branch refs/heads/" "")'
