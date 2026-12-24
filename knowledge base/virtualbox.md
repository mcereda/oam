# VirtualBox

Popular open source virtualization software by Oracle.\
Runs on multiple operating systems using AMD/Intel/ARM processors.

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

<details>
  <summary>Setup</summary>

```sh
# Add users to the 'vboxusers' group.
sudo gpasswd -a 'some-user' 'vboxusers'
sudo usermod --append --groups 'vboxusers'

# Manage extension packs.
VBoxManage extpack install --replace --accept-license=sha256 'path/to/extension.ext'
VBoxManage extpack uninstall 'Oracle VirtualBox Extension Pack'
```

</details>

<details>
  <summary>Usage</summary>

```sh
# Get help.
VBoxManage help
VBoxManage help createvm

# List registered resources.
VBoxManage list vms
VBoxManage list --long hdds
VBoxManage list --sorted dvds
VBoxManage list … extpacks
VBoxManage list … ostypes
VBoxManage list … bridgedifs

# Create VMs.
# Without `--register`, it only creates the VM's `vbox` file. Register the VM manually later.
VBoxManage createvm --name 'Home Assistant' --ostype 'Oracle_64' --default --register

# Register VMs.
VBoxManage registervm 'path/to/file.vbox'

# Change properties of VMs.
# The VM must *not* be running.
VBoxManage modifyvm 'ol7' --description 'Oracle Linux 7 with UEK4'
VBoxManage modifyvm 'PiHole' --memory '2048'
VBoxManage modifyvm 'Home Assistant' --memory '2048' --cpus '2' --firmware 'efi' --vram '17' \
  --nic1 'bridged' --bridge-adapter1 'enp1s0'

# Change disks' UUID.
VBoxManage internalcommands sethduuid 'path/to/disk.vdi'

# Clone disk files.
VBoxManage clonemedium 'haos_ova-18.4.vdi' "$HOME/VirtualBox VMs/Home Assistant/Home Assistant.vdi" disk

# Attach disks.
VBoxManage storageattach 'Home Assistant' --storagectl 'SATA' --port 0 --device 0 --type 'hdd' \
  --medium "$HOME/VirtualBox VMs/Home Assistant/Home Assistant.vdi"

# Compact disk files.
VBoxManage modifymedium disk 'some-uuid' --compact
VBoxManage modifymedium disk 'path/to/disk.vdi' --compact

# Delete registered disks with their file.
VBoxManage closemedium disk 'some-uuid' --delete
VBoxManage closemedium disk 'path/to/disk.vdi' --delete

# Delete registered VMs with all their files.
VBoxManage unregistervm 'freebsd' --delete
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

### Sources

- [Documentation]
- [VBoxManage]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
<!-- Files -->
<!-- Upstream -->
[Codebase]: https://github.com/virtualbox/
[Documentation]: https://www.virtualbox.org/wiki/Documentation
[VBoxManage]: https://www.virtualbox.org/manual/topics/vboxmanage.html#vboxmanage
[Website]: https://www.virtualbox.org/

<!-- Others -->
