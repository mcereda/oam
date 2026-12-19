# Home assistant

> TODO

Local-first open source home automation platform.

<!-- Remove this line to uncomment if used
## Table of contents <!-- omit in toc -->

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

The server runs on a local device (e.g., a SBC like the Raspberry Pi), connects to other devices, runs automations, and
keeps all attached sensors' history.\
The data stays local to the server.\
Prefer connecting it to the network with ethernet for higher reliability than WiFi.

One can use the service from a browser or the companion app on other devices, like a phone, a tablet on a wall, or a
laptop.

Automations and devices using local protocols keep working when the Internet is down.\
Devices that rely on a vendor's cloud infrastructure will still need an Internet connection.\
Accessing the server when away from home requires setting up some remote access of sorts.

_Apps_ are stand-alone, third-party packages that can be installed to extend the system.\
Some integrations (e.g., Thread and Z-Wave) are **only** controlled via apps.

The project recommends installing the server's OS version on a dedicated device. A virtual machine works fine too.\
The containerized version does **not** support apps and has other limitations.\
Refer to [About installation types]

<details>
  <summary>Setup</summary>

As full OS on a virtual machine in [VirtualBox]:

```sh
# Setup the VM.
# No need for the disk. We'll use the image Home Assistant provides.
VBoxManage createvm --name 'Home Assistant' --ostype 'Oracle_64' --default --register
VBoxManage modifyvm 'Home Assistant' --memory '2048' --cpus '2' --firmware 'efi' --vram '17' \
  --nic1 'bridged' --bridge-adapter1 'enp1s0'

# Setup the VM's disk.
curl -fsSLO -C- 'https://github.com/home-assistant/operating-system/releases/download/18.4/haos_ova-18.4.vdi.zip'
unzip 'haos_ova-18.4.vdi.zip'
VBoxManage internalcommands sethduuid 'haos_ova-18.4.vdi'
VBoxManage clonemedium disk 'haos_ova-18.4.vdi' "$HOME/VirtualBox VMs/Home Assistant/Home Assistant.vdi"
VBoxManage storageattach 'Home Assistant' --storagectl 'SATA' --port 0 --device 0 --type 'hdd' \
  --medium "$HOME/VirtualBox VMs/Home Assistant/Home Assistant.vdi"
```

</details>

Official integrations and applications are available in _Settings_ > _Apps_.\
Community content (integrations, apps, dashboards, themes, templates, etc.) are made available in _Settings_ >
_Marketplace_. This was once the [Home Assistant Community Store].

One can configure a custom repository. Those need a [specific structure][create and share a repository] and can contain
copies of external resources and/or refer to them.

<details>
  <summary>Usage</summary>

```sh
# Change the hostname.
ha host options --hostname 'homeassistant.local'

# Gracefully reboot the host.
ha host reboot

# Gracefully shutdown the host.
ha host shutdown
```

</details>

<!-- Uncomment if used
<details>
  <summary>Real world use cases</summary>

```sh
```

</details>
-->

## Further readings

- [Website]
- [Codebase]
- [Blog]
- [VirtualBox]

### Sources

- [Documentation]
- [Create and share a repository]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
[VirtualBox]: virtualbox.md

<!-- Files -->
<!-- Upstream -->
[About installation types]: https://www.home-assistant.io/installation/#about-installation-types
[Blog]: https://www.home-assistant.io/blog/
[Codebase]: https://github.com/home-assistant
[Create and share a repository]: https://contributors.home-assistant.io/apps/guides/repository/
[Documentation]: https://www.home-assistant.io/docs/
[Website]: https://www.home-assistant.io/

<!-- Others -->
[Home Assistant Community Store]: https://hacs.xyz/
