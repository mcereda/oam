# LM-sensors

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

<details>
  <summary>Setup</summary>

```sh
# Install.
sudo apt install 'lm_sensors'
sudo dnf install 'lm_sensors'

# Detect and generate a list of kernel modules.
# Needs to be executed prior of the next commands.
sudo sensors-detect
sudo sensors-detect --auto
```

</details>

<details>
  <summary>Usage</summary>

```sh
# Show the current readings of all sensors.
sensors

# Display sensor information in raw output.
# Suitable for parsing.
sensors -u

# Show temperatures in degrees Fahrenheit.
sensors -f
sensors --fahrenheit
```

## Further readings

- [Codebase]

### Sources

- [cheat.sh]
- [Arch Linux wiki]
- [How to Install lm Sensors on Linux]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
<!-- Files -->
<!-- Upstream -->
[Codebase]: https://github.com/lm-sensors/lm-sensors

<!-- Others -->
[Arch Linux wiki]: https://wiki.archlinux.org/title/lm_sensors
[cheat.sh]: https://cheat.sh/sensors
[how to install lm sensors on linux]: https://linoxide.com/install-lm-sensors-linux/
