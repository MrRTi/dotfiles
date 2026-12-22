# TODO

## Fish completions for scripts

Add `dot_config/fish/completions/<script>.fish` (pattern: `db-create.fish`,
`ramdisk.fish`). Box-only exclusions go in `.chezmoiignore` next to the script.

- [x] `rbackup`
- [x] `db-connect`
- [x] `enc`
- [x] `git_branch_query`
- [x] `git_worktree_add_query`
- [x] `git_worktree_select`

No arguments, nothing to complete: `git_worktree_base`,
`git_worktree_remove_all`, `manf`, `notes-switcher`, `kube-remove-context`,
`rubocop_server_stop`. Internal: `_db-lib`, `_sessionizer-lib`,
`tmux-sessionizer-preview`.
