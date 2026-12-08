# Ubuntu Touch

TODO

1. [TL;DR](#tldr)
1. [Execute commands via ADB](#execute-commands-via-adb)
1. [Connect using SSH](#connect-using-ssh)
1. [Run Android application](#run-android-application)
1. [Run desktop applications in containers](#run-desktop-applications-in-containers)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

The username is `phablet`.\
The user's password is the lock code.

The default device's hostname is `ubuntu-phablet`.

The system is Read-Only. The only way to make changes, install applications and such is to use
[Libertine containers][run desktop applications in containers].

## Execute commands via ADB

Refer to [Shell access via ADB].

1. Make sure the PC has `adb` available.\
   Refer to [Android].
1. Make sure the device has Developer Mode enabled.
1. Connect the device to the PC with a USB cable.
1. \[if needed] Allow the PC to manage the device.\
   Usually only needed the first time.
1. Make sure the device shows up in `adb devices`.
1. Execute `adb shell`.

   Alternatively, prepend every command with it, e.g.:

   ```sh
   adb shell 'ls -l'
   adb shell 'cat "/tmp/id_rsa.pub" >> "${USER}/.ssh/authorized_keys"'
   ```

## Connect using SSH

Refer to [Shell access via SSH].

> [!important]
> The SSH server on the device is configured to allow only public key-based access by default.

1. Prepare the device from the Terminal app or ADB:

   ```sh
   mkdir "${HOME}/.ssh"
   chmod 'u=rwx,go=' "${HOME}/.ssh"
   ```

1. Copy the public key on the device.

   <details>

   - Connect the device to the PC with a USB cable, then copy the key's file using a file manager.
   - Transfer the key's file via the Internet by e-mailing it to yourself, e.g.:

     ```sh
     wget 'https://some.reachable.fqdn/key.pub'
     ```

   - Connect to the device via ADB and copy the key's file to it:

     ```sh
     adb push 'path/to/public.key' '/tmp/'
     ```

   </details>

1. Copy the key to the `authorized_keys` file:

   ```sh
   cat '/tmp/public.key' >> "${HOME}/.ssh/authorized_keys"
   chmod 'u=rw,go=' "${HOME}/.ssh/authorized_keys"
   chown -R "${USER}:${USER}" "${HOME}/.ssh"
   ```

1. Start the SSH service:

   ```sh
   sudo service ssh start
   ```

1. \[optionally] Find the device's IP address:

   ```sh
   hostname -I
   ```

1. Connect from a device using the private key and the `phablet` user:

   ```sh
   ssh -i 'path/to/private.key' 'phablet@ubuntu-phablet.lan'
   ```

## Run Android application

Refer to [Android apps].

Ubuntu Touch uses [Waydroid] as a minimal Android container and compatibility layer.\
It has the following limitations:

- Enabling Waydroid will likely result in higher battery consumption.\
  Mitigate this by manually stopping it when not using Android apps.
- It does **not** support all Android applications.\
  Specifically, apps requiring Google's Play Integrity service or SafetyNet (like banking apps), are unlikely to run.
- When both Ubuntu Touch and Waydroid request to use the same peripherals, one will **not** be able to claim them
  (e.g. camera access will not be permitted to both at the same time).

Halium 9 and newer devices ship with Waydroid out of the box since Ubuntu Touch focal.\
Execute `waydroid init` from a shell to enable the subsystem.

See [Android apps] for more.

## Run desktop applications in containers

Refer to [Run desktop applications].

Libertine allows using standard desktop applications in Ubuntu Touch in containers.\
Packages in a Libertine container have the following usability limitations:

- Software that is **not** explicitly designed for mobile may be difficult to use due to lack of touchscreen support,
  scaling and other UI issues.
- Applications will **not** be allowed to run in the background.

As such, Libertine does **not** make it possible to run server software on a device running Ubuntu Touch.

The `create` command **cannot** run directly in the terminal app due to AppArmor restrictions.\
Creating containers can take a while, due to the size of the image being downloaded.\
During creation, every container creates:

- Its own root directory at `${HOME}/.cache/libertine-container/{{CONTAINER-IDENTIFIER}}/rootfs/`.
- Its own user directory at `${HOME}/.local/share/libertine-container/user-data/{{CONTAINER-IDENTIFIER}}/`.

```sh
# List containers.
libertine-container-manager list

# Create containers.
# Default type is 'chroot' for compatibility.
# The guide suggests using the 'lxc' type if the kernel allows it.
libertine-container-manager create -i 'identifier'
libertine-container-manager create -i 'identifier' -n 'name' -t 'lxd' -d 'distro' --multiarch

# List applications in containers.
libertine-container-manager list-apps

# Search for packages.
libertine-container-manager search-cache -s 'pattern'

# Install packages.
libertine-container-manager install-package -p 'package-name'

# Execute commands.
libertine-container-manager exec -c 'command'
libertine-launch -i 'identifier' ls -a
DISPLAY= libertine-launch ls -a

# Get a shell inside containers.
libertine-container-manager exec -i 'identifier' -c '/bin/bash'
libertine-launch -i 'identifier' /bin/bash
DISPLAY= libertine-launch '/bin/bash'

# Launch graphical applications.
lomiri-app-launch '{{CONTAINER-ID}}_{{desktop-file-name}}_0.0'
lomiri-app-launch 'focal_gedit_0.0'

# Remove packages.
libertine-container-manager remove-package -p 'package-name'

# Destroy containers.
libertine-container-manager destroy -i 'identifier'
```

Running commands that require superuser privileges may trigger the following error:

```sh
$ sudo apt install firefox
sudo: /usr/bin/sudo must be owned by uid 0 and have the setuid bit set
```

If this is the case, replace `sudo` with `fakeroot` in the command:

```sh
fakeroot apt install firefox
```

## Further readings

- [Website]
- [UBports]
- [LXC]

### Sources

- [Documentation]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
[Run desktop applications in containers]: #run-desktop-applications-in-containers

<!-- Knowledge base -->
[Android]: ../android.md
[LXC]: ../lxc.md

<!-- Upstream -->
[Android apps]: https://docs.ubports.com/en/latest/userguide/dailyuse/waydroid.html
[Documentation]: https://docs.ubports.com/en/latest/index.html
[Run desktop applications]: https://docs.ubports.com/en/latest/userguide/dailyuse/libertine.html
[Shell access via ADB]: https://docs.ubports.com/en/latest/userguide/advanceduse/adb.html
[Shell access via SSH]: https://docs.ubports.com/en/latest/userguide/advanceduse/ssh.html
[UBports]: https://ubports.com/
[Waydroid]: https://waydro.id/
[Website]: https://www.ubuntu-touch.io/
