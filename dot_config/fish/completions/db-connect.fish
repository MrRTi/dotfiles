complete -c db-connect -f

# First arg: db engine (same list as db-create)
complete -c db-connect -n 'test (count (commandline -opc)) -eq 1' \
    -a postgres -d PostgreSQL
complete -c db-connect -n 'test (count (commandline -opc)) -eq 1' \
    -a mysql -d MySQL
complete -c db-connect -n 'test (count (commandline -opc)) -eq 1' \
    -a mongo -d MongoDB

# Second arg: db name (free text)
