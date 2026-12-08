# Nura

Linux distribution for mobile devices.\
Based on [Alpine Linux].

Formerly known as _postmarketOS_.

<!-- Remove this line to uncomment if used
## Table of contents <!-- omit in toc -->

1. [TL;DR](#tldr)
1. [Setup](#setup)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

Supported devices at the [Devices] page.

Packages for archived devices are no longer being built automatically, but are still present in `pmaports` and one can
still manually select them in `pmbootstrap init`.\
Some of the archived devices merged into the [generic ports].

<!-- Uncomment if used
<details>
  <summary>Setup</summary>

```sh
```

</details>
-->

<!-- Uncomment if used
<details>
  <summary>Usage</summary>

```sh
```

</details>
-->

<!-- Uncomment if used
<details>
  <summary>Real world use cases</summary>

```sh
```

</details>
-->

## Setup

`pmbootstrap` helps with the porting and installation process.\
It creates self-contained installations of [Alpine Linux] using `chroot`, and manages all build dependencies within
them.

Some devices require `fastboot` for flashing.

1. Unlock the device's bootloader.\
   Also see [Android].

   > [!important]
   > Doing this will likely delete **all** data on the device.

1. Flash the image.

<details>
  <summary>Install via <code>pmbootstrap</code></summary>

> [!caution]
> Requires executing commands on a Linux system.

</details>

## Further readings

- [Website]
- [Codebase]
- [Blog]
- [Alpine Linux]
- Alternatives: [Mobian], [Sailfish OS], [Ubuntu Touch]

### Sources

- [Documentation]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
[Alpine Linux]: alpine.md
[Android]: ../android.md
[Mobian]: mobian.md
[Sailfish OS]: ../sailfish%20os.md
[Ubuntu Touch]: ubuntu%20touch.md

<!-- Files -->
<!-- Upstream -->
[Blog]: https://nura.eco/blog/
[Codebase]: https://github.com/FIXME
[Devices]: https://wiki.nura.eco/wiki/Devices
[Documentation]: https://wiki.nura.eco/wiki/
[Generic ports]: https://wiki.nura.eco/wiki/Category:Generic
[Website]: https://nura.eco/

<!-- Others -->
