# Systems design

> TODO

Intro

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

Find the real pain point. E.g., a large DB is more easily constrained by disk access then by computational resources.

Prefer scaling **vertically** for performance, **horizontally** for high availability.\
Each method has diminishing returns after a point. An application will not be able to properly use all the available
CPUs/threads, or too many nodes will introduce too much complexity for the capabilities it introduces.

## Further readings

- [The Dev Download]

### Sources

- [Vertical vs Horizontal Scaling Tested On AWS by Arjay McCandless]
- [How much slower are Microservices? by Arjay McCandless]
- [One Big Database or Three Small Ones? by Arjay McCandless]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
<!-- Files -->
<!-- Upstream -->
<!-- Others -->
[How much slower are Microservices? by Arjay McCandless]: https://www.youtube.com/watch?v=bhklFv_VRq8
[One Big Database or Three Small Ones? by Arjay McCandless]: https://www.youtube.com/watch?v=uMGR09IUpms
[The Dev Download]: https://blog.arjaythedev.com/
[Vertical vs Horizontal Scaling Tested On AWS by Arjay McCandless]: https://www.youtube.com/watch?v=F7v1DtQGtjo
