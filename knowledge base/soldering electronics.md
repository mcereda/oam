# Soldering electronics

> TODO

Intro

<!-- Remove this line to uncomment if used
## Table of contents <!-- omit in toc -->

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

Requirements:

- Soldering iron.
- Flux.
- Solder.
- Solder wick.
- Solder tip cleaner.
- Soldering splint or helping hands.
- \[recommended] Fume extractor.
- \[recommended] Safety goggles.
- \[recommended] Lens with leds.

Soldering irons heat up to more than 400°C and stay hot for some time when unused.\
Avoid contact with skin and be aware of any fire hazard in the area like flammable items. A hardwood surface is fine.

One can check the iron's temperature by feeding a bit of solder.\
If it melts in 1 to 3 seconds, the iron is ready. If it melts in more than that, the iron is too cold. If it is
jarring, the iron is too hot.

Adjust the iron's temperature to the job. Too low, and the solder acts like a solid. Too high, and one risks to burn
the electronics.

Solder comes basically leaded or lead-free, in different sizes.\
Thicker wires require thicker solder and higher temperatures.\
**Lead-free** solder is a little bit more difficult to work with than lead solder because it melts at a **range** of
higher temperatures and is less forgiving. Check the solder's specific melting point on its packaging.\
**Leaded** solder has a fix melting point and is more forgiving, but its fumes are toxic.

Solder always wants to move towards and bond with copper. It does not do it by itself because of a layer of oxidation
that develops when exposed to air.

Flux helps to remove oxidation from the joint and the solder, and ensures there is good contact between them.\
It activates under temperature, and cleans and prepares the pad **while** soldering.\
Most of modern solder comes with flux within its core. It will be enough for most operations, but using a drop of flux
to prepare the piece allows for cleaner joints.

Flux is corrosive, so one might want to clean the board (and specifically the area) with isopropyl alcohol and a cotton
swab.\
99% concentration is preferable, but anything over 70% will do.

To apply solder, heat the copper plate and the solder evenly.\
For the best results, melt the solder with the joint, not with the iron. Use the iron to warm up the pad and the joint,
then **feed** them the solder so that it transfers the heat from the iron.\
The ideal joint has a shiny bell form, smoot and conical with no excess in solder. A bulging one has too much solder,
and one with holes has too little.

Procedure:

- [ ] Power off and **detach** the component from live current.
- [ ] Make sure to be in a ventilated environment (e.g. near a open window) or to have a fume extractor available.
- [ ] Clean up the part with isopropyl alcohol until there is no build up of dirt. No need to be spotless.
- [ ] Bring the iron at temperature.
- [ ] Clean up, then tin the iron's tip with new solder to allow better heat transfer.
- [ ] Apply a small amount of flux to the joint to prepare it.
- [ ] Heat the joint.
- [ ] Feed the joint with solder.

Desoldering is essentially the same as soldering.\
The idea is to allow molten solder to flow from the joint to a **piece** of wick braid. Using only a piece of it avoids
dispersing the heat from the iron to the whole roll.\
Add a little flux to the piece of solder wick to deoxidize it, then place the wick over the solder and apply the iron
directly to the **wick** (and **not** to the solder). The solder will naturally flow from the joint to the braid.

> [!tip]
> The wick braid will get hot. Consider using tweezers to hold it.\
> Consider also cutting and bending its end at an angle can help to be more precise.

Consider lowering lead-free joints' melting point by adding leaded solder to them. The solders mix and it allows for
cleaner and easier removal.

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

## Further readings

### Sources

- [iFixit's Soldering 101: Beginners Guide]
- [Nanofix's Life Changing Tips for Wicking Solder]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
<!-- Files -->
<!-- Upstream -->
<!-- Others -->
[iFixit's Soldering 101: Beginners Guide]: https://www.youtube.com/watch?v=rK38rpUy568
[Nanofix's Life Changing Tips for Wicking Solder]: https://www.youtube.com/watch?v=IjOh5ShVX_w
