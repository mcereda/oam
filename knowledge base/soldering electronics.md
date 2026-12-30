# Soldering electronics

> TODO

Intro

1. [TL;DR](#tldr)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

| Tool                               | Importance    |
| ---------------------------------- | ------------- |
| Soldering iron                     | **required**  |
| Extra tips for soldering iron      | _recommended_ |
| Tip cleaner for soldering iron     | _recommended_ |
| Solder                             | **required**  |
| Desoldering wick or braid          | **required**  |
| Flux                               | _recommended_ |
| ESD safe (angled) tweezers         | _recommended_ |
| Soldering splint or helping hands  | _recommended_ |
| Isopropyl alcohol                  | _recommended_ |
| Fume extractor                     | _recommended_ |
| Safety goggles or glasses          | _recommended_ |
| Lamp with magnifying lens          | _recommended_ |
| ESD safe cutter                    | _recommended_ |
| Silicone work mat                  | _recommended_ |
| Syringe or chemical dispensing pen | suggested     |
| Cotton swabs                       | suggested     |
| Hot air station or heat gun        | suggested     |

Tools and materials should **fit** the working surfaces. Thicker components and wider surfaces might require bigger
solder formats or more powerful irons.

Check out how heat conduction works with the tools and board before starting to work on it.\
Heat flows differently depending on many factors. A finer metal tip conducts less than a coarser one but can guide
solder better, a bigger area or thermal mass absorbs more heat than a smaller one, and even the contacts on opposite
sides of the same component can behave differently.

> [!caution]
> Soldering tools (irons, hot plates and heat guns especially) can heat up to more than 400°C, and will stay hot for
> some time after use.\
> Avoid contact with skin and be aware of any fire hazard in the area like flammable items. A hardwood surface is fine,
> a silicone heat resistant work mat is better.

Solder comes in different sizes and in basically two flavours (either _leaded_ or _lead-free_).\
Thicker solder requires higher temperatures or longer exposure.\
**Lead-free** solder is a little bit more difficult to work with than lead solder because it melts at a **range** of
higher temperatures and is less forgiving. Check the solder's specific melting point on its packaging.\
**Leaded** solder has a fix melting point and is more forgiving, but its fumes are toxic.

One can check the iron's temperature by feeding it a bit of solder to _tin_ it.\
If the solder melts between 1 and 3 seconds, the iron is ready. If the solder melts in more than 3s, or has troubles
melting, the iron is too cold. If the solder is jarring, the iron is too hot.\
Adjust the iron's temperature to the job. Too low, and the solder acts like a solid. Too high, and one risks to burn
the electronics.

Solder always wants to move towards and bond with copper. Oxidation prevents it from moving around.\
Flux helps to remove oxidation from the solder and whatever it needs to flow onto, and ensures the two surfaces have
good contact. It only activates under temperature, cleaning and preparing the surfaces **while** soldering.\
Most of modern solder comes with a core of flux. It will be enough for _most_ operations, but using a drop of flux
to prepare the piece allows for cleaner joints.

Flux is corrosive, so one might want to **clean** the joint surface with isopropyl alcohol on a cotton swab.\
Any concentration over 70% will do. 99% is preferable.

To apply solder, heat the copper plate and the solder evenly.\
For the best results, warm the surface enough that **it** melts the solder, not the iron. Use the iron to do it, then
**feed** them the solder.\
The ideal joint has a shiny bell form similar to a Hershey kiss, smoot and conical with no solder excess. A bulge has
too much solder, and if it presents holes it has too little.

Generic procedure:

- [ ] Power off and **detach** the component from live current.
- [ ] Make sure the environment is ventilated (e.g. near a open window) or there is a fume extractor available.
- [ ] Clean up the future joint's surface with isopropyl alcohol until there is no build up of dirt. It does not need
  to be spotless.
- [ ] Bring the iron at temperature.
- [ ] Clean up, then tin the iron's tip with new solder to allow more even heat transfer.
- [ ] Prepare the future joint's surface by applying a small amount of flux to it.
- [ ] Heat the surface.
- [ ] Feed the surface with solder.

Desoldering is essentially the same as soldering with different feeding material.\
The idea is to allow (re)molten solder to flow from the joint to a **piece** of wick braid. Using only a piece of it
avoids dispersing the heat from the iron to the whole roll.\
Add a little flux to the piece of solder wick to deoxidize it, then place the wick over the solder and apply the iron
directly to the **wick** (and **not** to the solder). The solder will naturally flow from the joint to the braid.

> [!tip]
> The wick braid will get hot. Consider using tweezers to hold it.\
> Consider also cutting and bending its end at an angle, as it can help with precision.

Consider lowering lead-free joints' melting point by adding leaded solder or low-melting-point solder alloy to them.
The solders mixes, which allows for cleaner and easier removal.

## Further readings

### Sources

- [iFixit's Soldering 101: Beginners Guide]
- [Nanofix's Life Changing Tips for Wicking Solder]
- [iFixit's Introduction to Microsoldering with Jessa Jones]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
<!-- Knowledge base -->
<!-- Files -->
<!-- Others -->
[iFixit's Introduction to Microsoldering with Jessa Jones]: https://www.youtube.com/watch?v=A0OiT9e_JXk
[iFixit's Soldering 101: Beginners Guide]: https://www.youtube.com/watch?v=rK38rpUy568
[Nanofix's Life Changing Tips for Wicking Solder]: https://www.youtube.com/watch?v=IjOh5ShVX_w
