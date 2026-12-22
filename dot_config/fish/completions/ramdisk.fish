complete -c ramdisk -f

# First arg only: subcommand or size in GB
complete -c ramdisk -n 'test (count (commandline -opc)) -eq 1' \
    -a detach -d 'Eject /Volumes/RAMDISK and discard its contents'
complete -c ramdisk -n 'test (count (commandline -opc)) -eq 1' \
    -a '1 2 4' -d 'Create /Volumes/RAMDISK with this size in GB'
complete -c ramdisk -n 'test (count (commandline -opc)) -eq 1' \
    -s h -l help -d 'Show usage'