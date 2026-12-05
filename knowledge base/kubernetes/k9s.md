# K9S

> TODO

CLI tool for managing [Kubernetes] clusters.

<!-- Remove this line to uncomment if used
## Table of contents <!-- omit in toc -->

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

<details>
  <summary>Setup</summary>

> [!caution]
> Requires access to the KUBECONFIG.

```sh
brew install 'k9s'
```

</details>

<details>
  <summary>Usage</summary>

```sh
# List all available CLI options.
k9s help

# Get info about K9s runtime (logs, configs, etc…).
k9s info

# Run K9S in specific namespaces.
k9s -n 'namespace-name'

# Run K9S and launch in pod view via the pod command.
k9s -c pod

# Start K9S using specific KubeConfig contexts.
k9s --context 'context-name'

# Start K9S in readonly mode.
# Disables all modification commands.
k9s --readonly
```

| Hotkey    | Summary                                    |
| --------- | ------------------------------------------ |
| `?`       | Show help                                  |
| `:`       | Filter by resources' Kind                  |
| `r`       | Toggle automatic refresh in detailed views |
| `Shift+l` | Sort by LastSeen in events view            |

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

- [Commands]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
[Kubernetes]: README.md

<!-- Files -->
<!-- Upstream -->
[Codebase]: https://github.com/derailed/k9s
[Commands]: https://k9scli.io/topics/commands/
[Website]: https://k9scli.io/

<!-- Others -->
