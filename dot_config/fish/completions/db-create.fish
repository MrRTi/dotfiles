complete -c db-create -f

# First arg: db type
complete -c db-create -n 'test (count (commandline -opc)) -eq 1' \
    -a 'postgres' -d 'PostgreSQL'
complete -c db-create -n 'test (count (commandline -opc)) -eq 1' \
    -a 'mysql' -d 'MySQL'
complete -c db-create -n 'test (count (commandline -opc)) -eq 1' \
    -a 'mongo' -d 'MongoDB'

# Second arg: db name (free text; prompted for when left out)
complete -c db-create -n 'test (count (commandline -opc)) -ge 2' -f
