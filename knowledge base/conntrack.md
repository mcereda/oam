# Conntrack

Core feature of the firewall subsystem in the Linux kernel's networking stack.\
Allows the kernel to keep track of logical network connections or flows.

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

Typically used by stateful firewalls to identify all packets making up each traffic flow, so that the system can handle
them consistently together.

Conntrack's table has a configurable maximum size.\
When the table fills up (e.g., when handling an extremely high number of active or short-lived connections), the system
will typically start **rejecting** new connections or **dropping** active ones.

Supports a _strict_ and a _loose_ mode.\
Configured via the `nf_conntrack_tcp_loose` toggle and set to "loose" by default. The system allows "strict" mode only
in the root network namespace.\
In "loose" mode, stray ACK packets for unseen TCP flows will create new flow entries in the conntrack table.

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
# Show the global maximum size to the conntrack table.
cat '/proc/sys/net/nf_conntrack_max'

# Set a custom maximum size to the conntrack table.
sysctl -w net.netfilter.nf_conntrack_max=262144

#
cat '/proc/sys/net/netfilter/nf_conntrack_tcp_loose'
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
- [News]
- [Linux Conntrack: Why it breaks down and avoiding the problem]
- Cloudflare's [Conntrack tales - one thousand and one flows]
- Dmitri Lerko's [Kubernetes Networking Problems Due to the Conntrack]

### Sources

- [User manual]
- [`conntrack`'s `man` page]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
<!-- Files -->
<!-- Upstream -->
[`conntrack`'s `man` page]: https://conntrack-tools.netfilter.org/conntrack.html
[Codebase]: https://git.netfilter.org/conntrack-tools
[News]: https://conntrack-tools.netfilter.org/news.html
[User manual]: https://conntrack-tools.netfilter.org/manual.html
[Website]: https://conntrack-tools.netfilter.org/

<!-- Others -->
[Conntrack tales - one thousand and one flows]: https://blog.cloudflare.com/conntrack-tales-one-thousand-and-one-flows/
[Kubernetes Networking Problems Due to the Conntrack]: https://deploy.live/blog/kubernetes-networking-problems-due-to-the-conntrack/
[Linux Conntrack: Why it breaks down and avoiding the problem]: https://www.tigera.io/blog/when-linux-conntrack-is-no-longer-your-friend/
