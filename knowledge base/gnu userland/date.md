# `date`

> TODO

Part of the [`coreutils`] package.

<!-- Remove this line to uncomment if used
## Table of contents <!-- omit in toc -->

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

<!-- Uncomment if used
<details>
  <summary>Setup</summary>

```sh
```

</details>
-->

<details>
  <summary>Usage</summary>

```sh
# Set the system clock forward by two minutes.
date --set='+2 minutes'

# Convert date strings in other formats.
date -d @1595289600 +"%F %T %z"
date --date='2020-01-01 UTC' +%s  # == `date -u --date=2020-07-21 +%s`
date --date='1970-01-01 00:02:00 +0000' '+%s'
TZ='Asia/Tokyo' date --date='TZ="America/New_York" 2023-05-07 12:23'
```

</details>

<details>
  <summary>Real world use cases</summary>

```sh
date --date='3 months 1 day'
date --date='2 days ago'

# Print the day of particular dates in the current year.
date --date='25 Dec' +%j

# Print the current month's name in full and the day of the month.
date '+%B %d'

# Print the current date and time in other formats.
date '+%m%d%H%M%Y.%S'
date --rfc-email
```

</details>

## Further readings

### Sources

- [Print or set system date and time]
- [Examples of `date`]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
[`coreutils`]: coreutils.md

<!-- Files -->
<!-- Upstream -->
[Examples of `date`]: https://www.gnu.org/software/coreutils/manual/html_node/Examples-of-date.html
[Print or set system date and time]: https://www.gnu.org/savannah-checkouts/gnu/coreutils/manual/html_node/date-invocation.html

<!-- Others -->
