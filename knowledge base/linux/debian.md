# Debian GNU/Linux

1. [TL;DR](#tldr)
1. [Install packages](#install-packages)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

The `stable` release branch extensively tests and fixes software packages before including any of them in its
repositories.\
This branch should **not** be combined with other releases _carelessly_. Mitigate issues by pinning the stable release
to the current stable version (e.g. `trixie`) to give priority to its packages.

Refer to [Advice For New Users On Not Breaking Their Debian System] for best practices.

<details style='padding: 0 0 1rem 0'>
  <summary>Best practices</summary>

Prefer packages available in the repositories over using installation scripts.\
Prefer sticking with the release branch that most adapts to one's needs over mixing repositories (which would create
what is known as a _FrankenDebian_).\
Prefer backports for the current release over mixing repositories for _future_ releases.\
Prefer `checkinstall` over `make install`.

</details>

Debian manages packages via [APT]. Also refer to its page.

<details>
  <summary>Setup</summary>

```sh
# Move from named to aliased release.
sudo mv '/etc/apt/sources.list' '/etc/apt/sources.list.d/debian-trixie.list'
sed 's/trixie/stable/g' '/etc/apt/sources.list.d/debian-trixie.list' \
| sudo tee '/etc/apt/sources.list.d/debian-stable.list'

# Use HTTPS for transport.
sudo apt install 'apt-transport-https'
grep -FHl 'http://' '/etc/apt/sources.list.d/'* \
| sudo xargs -I '%%' -p sh -c "sed -i'.bak' -e 's/http:/https:/g' '%%'"

# Move APT lists to the new sources format.
sudo apt modernize-sources

# Add common utilities.
sudo apt install 'checkinstall'
```

</details>

## Install packages

<details>
  <summary>KDE</summary>

```sh
apt install 'kde-plasma-desktop'
apt install --assume-yes 'plasma-desktop' 'dolphin' 'konsole'
apt install … 'plasma-desktop' 'plasma-nm' 'dolphin-plugins' 'konsole' 'sddm-theme-debian-breeze' 'kate' 'okular'
```

</details>

<details>
  <summary>VirtualBox</summary>

Refer to [VirtualBox] for the recommended path using Fast Track, or [Download VirtualBox for Linux Hosts].

1. \[if on `stable`] Enable [Fast Track]:

   ```sh
   apt install 'fasttrack-archive-keyring'
   # Use the release's codename. 'stable' etc will *not* work here.
   cat <<EOF | tee '/etc/apt/sources.list.d/fasttrack.sources'
   Types: deb
   URIs: https://fasttrack.debian.net/debian-fasttrack
   Suites: trixie-fasttrack trixie-backports-staging
   Components: main contrib
   Signed-By: /usr/share/keyrings/fasttrack-archive-keyring.gpg
   EOF
   apt update
   ```

1. Install VirtualBox:

   ```sh
   apt install 'virtualbox' 'virtualbox-ext-pack'
   ```

</details>

## Further readings

- The [APT] package manager
- [`dpkg`][dpkg]
- [Armbian]

### Sources

- [Advice for new users on not breaking their Debian system]

<!--
  Reference
  ═╬═Time══
  -->

<!-- Knowledge base -->
[Armbian]: armbian.md
[APT]: ../apt.md
[DPKG]: ../dpkg.md

<!-- Upstream -->
[Advice For New Users On Not Breaking Their Debian System]: https://wiki.debian.org/DontBreakDebian
[Fast Track]: https://fasttrack.debian.net/
[VirtualBox]: https://wiki.debian.org/VirtualBox

<!-- Others -->
[Download VirtualBox for Linux Hosts]: https://www.virtualbox.org/wiki/Linux_Downloads
