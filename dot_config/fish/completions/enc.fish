# Optional folder to pick a file from (default: current folder)
complete -c enc -f -n 'test (count (commandline -opc)) -eq 1' \
    -a '(__fish_complete_directories)'
