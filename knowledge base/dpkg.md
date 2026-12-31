# Dpkg

Debian Linux's low-level package manager.\
Installs, removes, and manages individual `deb` files, but does not automatically manage their dependencies.

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

```sh
# Reconfigure packages.
dpkg-reconfigure --priority 'low' 'unattended-upgrades'

# List packages.
dpkg --list
dpkg -l 'pattern'

# Find which package provides a file already present on a system.
dpkg --search 'pattern'
dpkg -S '/path/to/file'

# Find which files were installed by a package.
dpkg --listfiles
dpkg -L 'cfengine3'

# Find which files would be installed by a local package.
dpkg --contents 'cfengine3.deb'

# List available extra architectures.
dpkg-architecture --list-known

# Add extra architectures.
dpkg --add-architecture 'i386'

# List added extra architectures.
dpkg --print-foreign-architectures

# List all installed packages of the i386 architecture.
dpkg --get-selections | grep 'i386' | awk '{print $1}'

# Remove all traces of the i386 architecture.
apt-get purge \
  "$(dpkg --get-selections | grep --color=never 'i386' | awk '{print $1}')" \
&& dpkg --remove-architecture 'i386'
```

## Further readings

- [Debian Linux]
- [`apt`][apt]

### Sources

- [How to check if dpkg-architecture --list has all the architectures?]
- [List of files installed from apt package]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
[apt]: apt.md
[debian linux]: linux/debian.md

<!-- Others -->
[how to check if dpkg-architecture --list has all the architectures?]: https://askubuntu.com/questions/852115/how-to-check-if-dpkg-architecture-list-has-all-the-architectures#852120
[list of files installed from apt package]: https://serverfault.com/questions/96964/list-of-files-installed-from-apt-package#96965
