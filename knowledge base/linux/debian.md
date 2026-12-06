# Debian GNU/Linux

1. [TL;DR](#tldr)
1. [Packages of interest](#packages-of-interest)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

The `stable` release branch extensively tests and fixes software packages before including any of them in its
repositories.\
This branch should **not** be combined with other releases _carelessly_. Mitigate issues by pinning the stable release
to the current stable version (e.g. `trixie`) to give priority to its packages.

Mixing Debian's releases' repositories (e.g., `trixie` + `testing`) creates what is known as _FrankenDebian_.

<details style='padding: 0 0 1rem 0'>
  <summary>Best practices</summary>

Refer to
[Advice For New Users On Not Breaking Their Debian System][debian wiki / advice for new users on not breaking their debian system].

Prefer packages available in the repositories over using installation scripts.\
Prefer sticking with the release branch that most adapts to one's needs over mixing repositories.\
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

## Packages of interest

<details>
  <summary>KDE</summary>

```sh
sudo apt install 'kde-plasma-desktop'
sudo apt install --assume-yes 'plasma-desktop' 'dolphin' 'konsole'
sudo apt install … 'plasma-desktop' 'plasma-nm' 'dolphin-plugins' 'konsole' 'sddm-theme-debian-breeze' 'kate' 'okular'
```

</details>

<details>
  <summary>VirtualBox</summary>

Refer to the [Debian Wiki][debian wiki / virtualbox] for the recommended path using Fast Track, or VirtualBox's
[Download VirtualBox for Linux Hosts].

1. \[if on `stable`] Enable [Fast Track]:

   ```sh
   sudo apt install 'fasttrack-archive-keyring'
   # Use the release's codename. 'stable' etc will *not* work here.
   cat <<EOF | sudo tee '/etc/apt/sources.list.d/fasttrack.sources'
   Types: deb
   URIs: https://fasttrack.debian.net/debian-fasttrack
   Suites: trixie-fasttrack trixie-backports-staging
   Components: main contrib
   Signed-By: /usr/share/keyrings/fasttrack-archive-keyring.gpg
   EOF
   ```

1. Install VirtualBox:

   ```sh
   sudo apt update
   sudo apt install 'virtualbox' 'virtualbox-ext-pack' 'virtualbox-guest-additions-iso'
   ```

1. Add all users that need to use it to the `vboxusers` group:

   ```sh
   sudo usermod -a -G 'vboxusers' 'john'
   ```

</details>

<details>
  <summary>ZFS</summary>

Refer to [ZFS] and the [Debian Wiki][debian wiki / zfs].

> [!important]
> Prefer using `stable`'s _mainline_ kernel and tools.
>
> Debian backports' kernels are released quickly enough to leave the userland incomplete at times.\
> This happens often with ZFS, which results in broken package issues.

1. Export the required variables:

   ```sh
   CODENAME="$(lsb_release -cs)"  # or 'stable'
   ARCH="$(uname --kernel-release | sed -E 's|.*-(.*)$|\1|')"  # or 'amd64', 'arm64', …
   KERNEL_VERSION="$(uname --kernel-version | grep -oP '\d+\.\d+\.\d+-\d+')"
   ```

1. Install the kernel module and tools:

   ```sh
   # Use mainline's kernel and tools
   cat <<EOF | sudo tee -a '/etc/apt/preferences.d/99zfs'
   Package: linux-image-* linux-headers-* libnvpair*linux libuutil*linux libzpool*linux libzfs*linux zfsutils-linux zfs-dkms
   Pin: release a=${CODENAME}
   Pin-Priority: 995
   EOF
   sudo apt update
   sudo apt install -t "${CODENAME}" \
     "linux-image-${ARCH}=${KERNEL_VERSION}" "linux-headers-${ARCH}=${KERNEL_VERSION}" \
     'zfsutils-linux' 'zfs-dkms'
   sudo shutdown -r now
   ```

   ```sh
   # Use backports' kernel and tools
   cat <<EOF | sudo tee -a "/etc/apt/sources.list.d/debian-${CODENAME}.sources"
   Types: deb
   URIs: http://deb.debian.org/debian/
   Suites: ${CODENAME}-backports
   Components: main contrib non-free
   Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
   EOF
   cat <<EOF | sudo tee -a '/etc/apt/preferences.d/99zfs'
   Package: linux-image-* linux-headers-* libnvpair*linux libuutil*linux libzpool*linux libzfs*linux zfsutils-linux zfs-dkms
   Pin: release a=${CODENAME}-backports
   Pin-Priority: 995
   EOF
   sudo apt update
   sudo apt install -t "${CODENAME}" \
     "linux-image-${ARCH}=${KERNEL_VERSION}" "linux-headers-${ARCH}=${KERNEL_VERSION}" \
     'zfsutils-linux' 'zfs-dkms'
   sudo shutdown -r now
   ```

</details>

## Further readings

- The [APT] package manager
- [`dpkg`][dpkg]
- [Armbian]

### Sources

- [Advice for new users on not breaking their Debian system][debian wiki / advice for new users on not breaking their debian system]

<!--
  Reference
  ═╬═Time══
  -->

<!-- Knowledge base -->
[Armbian]: armbian.md
[APT]: ../apt.md
[DPKG]: ../dpkg.md
[ZFS]: ../zfs.md

<!-- Upstream -->
[Debian Wiki / Advice For New Users On Not Breaking Their Debian System]: https://wiki.debian.org/DontBreakDebian
[Debian Wiki / VirtualBox]: https://wiki.debian.org/VirtualBox
[Debian Wiki / ZFS]: https://wiki.debian.org/ZFS
[Fast Track]: https://fasttrack.debian.net/

<!-- Others -->
[Download VirtualBox for Linux Hosts]: https://www.virtualbox.org/wiki/Linux_Downloads
