# TODO

## Fish completions for scripts

Add `dot_config/fish/completions/<script>.fish` (pattern: `db-create.fish`,
`ramdisk.fish`). Box-only exclusions go in `.chezmoiignore` next to the script.

Take arguments, no completion yet:

- [ ] `rbackup` (subcommands: init, backup, snapshots, restore, check)
- [ ] `db-connect` (host-only)
- [ ] `enc` (directory argument)
- [ ] `git_branch_query`
- [ ] `git_worktree_add_query`
- [ ] `git_worktree_base`
- [ ] `git_worktree_remove_all`
- [ ] `git_worktree_select`
- [ ] `manf`
- [ ] `notes-switcher`

Skip: `_db-lib`, `_sessionizer-lib`, `tmux-sessionizer-preview` (internal),
`kube-remove-context`, `rubocop_server_stop` (no arguments).
