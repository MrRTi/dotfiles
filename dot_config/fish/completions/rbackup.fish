set -l subcommands init backup snapshots restore check help

# First arg: subcommand
complete -c rbackup -n "not __fish_seen_subcommand_from $subcommands" -f \
    -a init -d 'Create a repo per source'
complete -c rbackup -n "not __fish_seen_subcommand_from $subcommands" -f \
    -a backup -d 'Back up each source, then thin old snapshots'
complete -c rbackup -n "not __fish_seen_subcommand_from $subcommands" -f \
    -a snapshots -d 'List snapshots'
complete -c rbackup -n "not __fish_seen_subcommand_from $subcommands" -f \
    -a restore -d 'Restore into a new or empty folder'
complete -c rbackup -n "not __fish_seen_subcommand_from $subcommands" -f \
    -a check -d 'Verify repo integrity'
complete -c rbackup -n "not __fish_seen_subcommand_from $subcommands" -f \
    -s h -l help -d 'Show usage'

# Then: targets, sources and repos are folders
complete -c rbackup -n "__fish_seen_subcommand_from $subcommands" -f \
    -a '(__fish_complete_directories)'
complete -c rbackup -n '__fish_seen_subcommand_from restore' \
    -l include -d 'Restore only this path' -r
