## xokz's Particle Effects

This datapack is purely a library, and contains no ticking function. It exists only to be called by other datapacks, and/or to be modified.
It provides several useful effects for datapackers and mapmakers.

Run `/function xze:demo/laser` or `/function xze:demo/ball` for a demo!

<img width="400" height="225" alt="2026-10-20 22-03-59" src="https://github.com/user-attachments/assets/c929ef67-b802-4b5d-9ec4-dcdf69dee7b4" />

## Older Version Note:
If using a non-current version, make sure to use the README included in the datapack instead of the one on the project page. It can be viewed in VSCode by right-clicking and selecting "Open Preview".

----

### Effect Catalog

<details>
<summary>Lightning</summary>
  
----
  
### Functions:
`xze:fx/lightning/spawn_with {...}` | Spawns a lightning-shaped bolt of particles
- `cmd`: `String` | Command the lightning is drawn with
- Must be run **at** the starting point, and **as** the entity to move towards
  - To target a location instead, spawn a marker there and run as that
  
----

### Examples:
`execute positioned ~ ~1 ~ as @p run function xze:fx/lightning/spawn_with {cmd:"particle minecraft:electric_spark"}`
- Put this in a repeating command block and see what happens

<img width="400" height="225" alt="lightning" src="https://github.com/user-attachments/assets/f7aca187-e37d-4a1c-93bc-73ea452fd700" />

----

### TPS Impact: Low

----

</details>

<details>
<summary>Spiral</summary>

----

### Functions:
`xze:fx/spiral/spawn_with {...}` | Draws a columnal spiral between the origin point and target entity
- `cmd`: `String` | Command the spiral is drawn with
- `radius`: `Number` | Radius of the spiral, in blocks
- `period`: `Number` | Distance required for the spiral to complete a full rotation, in blocks
- `offset`: `Number` | The *starting* rotation angle of the spiral, in radians. If unsure, use 0
- `cw`: `Bool` | Spiral is drawn clockwise if `true`
- Must be run **at** the origin point, and **as** the entity to move towards
  - To target a location instead, spawn a marker there and run as that

----

### Examples:
`execute positioned ~ ~1 ~ as @p run function xze:fx/spiral/spawn_with {cmd:"particle electric_spark",radius:0.5,period:2,offset:0,cw:false}`
- Put this in a repeating command block

<img width="400" height="225" alt="2026-10-20 21-41-41" src="https://github.com/user-attachments/assets/8ed6db4d-08c8-4cd3-bbbb-ee6b18210177" />


----

### TPS Impact: Medium
- Depends how long the spiral is and how frequently it is being spawned

----

</details>

<details>
<summary>Circle</summary>

----

### Functions:
`function xze:fx/circle/spawn_with {...}` | Draws a circle perpendicular to the context direction
- `cmd`: `String` | Command the circle is drawn with
- `radius`: `Number` | Radius of the circle, in blocks

----

### Examples:
`/execute anchored eyes positioned ^ ^ ^5 run function xze:fx/circle/spawn_with {cmd:"particle minecraft:end_rod",radius:2.5}`

<img width="400" height="225" alt="2026-10-20 21-50-15" src="https://github.com/user-attachments/assets/acf49c2e-ec2d-4717-9987-525b50772270" />

----

### TPS Impact: None

----

</details>

<details>
<summary>Sphere</summary>

----

### Functions:
`xze:fx/sphere/spawn_with {...}` | Draws a sphere 
- `cmd`: `String` | Command the sphere is drawn with
- `radius`: `Number` | Radius of the sphere, in blocks

----
  
### Examples:
`/execute anchored eyes positioned ^ ^ ^8 run function xze:fx/sphere/spawn_with {cmd:"particle minecraft:end_rod",radius:4}`

<img width="400" height="225" alt="2026-10-20 21-53-06" src="https://github.com/user-attachments/assets/e1d74598-fb2a-488a-8d6c-dde5773f979f" />

----

### TPS Impact: Very Low
- Very large spheres (radius >=16) may have a multi ms impact, as they run many particle commands

----

</details>

<details>
<summary>Line</summary>

----

### Functions:
`xze:fx/line/spawn_with {...}` | Draws a line between the context position and the context entity
- `cmd`: `String` | Command the line is drawn with
- Must be run **at** the origin point, and **as** the entity to move towards
  - To target a location instead, spawn a marker there and run as that

----
  
### Examples:
`execute positioned ~ ~1 ~ as @p run function xze:fx/line/spawn_with {cmd:"particle minecraft:electric_spark"}`
- Put this in a repeating command block

<img width="400" height="225" alt="2026-10-20 21-54-46" src="https://github.com/user-attachments/assets/c6444361-3273-4ed6-b2f1-eebf6f9d82d5" />

----

### TPS Impact: Very Low

----

</details>

<details>
<summary>Moving Block Edge Outline</summary>

----

### Functions:
`function xze:fx/block_edges_moving/spawn_with {...}` | Spawns particles that briefly move along the edge of a block
- `particle`: `String` | Particles that are spawned

----

### Examples:
`/execute anchored eyes positioned ^ ^ ^4 run function xze:fx/block_edges_moving/spawn_with {particle:"minecraft:end_rod"}` 

<img width="400" height="225" alt="moving" src="https://github.com/user-attachments/assets/a4aeab14-c501-4a75-862d-3329dfd63150" />

----

### Notes:
- Automatically snaps to the block grid, no need to manually align

----

### TPS Impact: None

----

</details>

<details>
<summary>Block Corners</summary>

----

### Functions:
`function xze:fx/block_verticies/spawn_with {...}` | Draws a particle on the 8 corners of a block
- `cmd`: `String` | Command the effect is drawn with

----

### Examples:
`/execute anchored eyes positioned ^ ^ ^4 run function xze:fx/block_verticies/spawn_with {cmd:"particle minecraft:end_rod"}`

<img width="400" height="225" alt="2026-10-20 21-58-07" src="https://github.com/user-attachments/assets/24d0086c-5d14-44f2-b3d8-8973bea13a23" />

----

### Notes:
- Automatically snaps to the block grid

----

### TPS Impact: None

----

</details>

----

### The Marker

</details>

<details>
<summary>The Marker</summary>

Several effects use both an origin point an an entity for performance and ease of implementation.
While this can be very convenient for drawing an effect bewteen a point and a target, it can be
difficult when the desired destination is not an entity, or specifically not the feet of an entity.

For this reason there is a set of helper functions that spawns and removes a marker.
This marker has a fixed UUID, making it extremely fast to select, and removes the need for an `@e` or `@n`.

The Marker's UUID: `91b50803-54c7-44b9-8a3d-6384cfa2939d`

For example, To draw a lightning bolt between positions `0 10 0` and `20 10 20`, a function like this could be used:
```
execute positioned 20 10 20 run function xze:marker/spawn
execute positioned 0 10 0 as 91b50803-54c7-44b9-8a3d-6384cfa2939d run function xze:fx/lightning/spawn_with {particle:"minecraft:electric_spark"}
function xze:marker/delete
```
### It is **critical** that this marker does not get unloaded. Thus, it should be deleted as soon as it is no longer needed.

### Functions:
  
`xze:marker/spawn` | Spawns the marker at the context location. If the marker is already spawned, teleports it there instead

`xze:marker/delete` | Deletes the marker via `/kill`

`xze:marker/tp` | Teleports the marker to the context location

</details>

----

### Tips and Tricks

</details>

<details>
<summary>Moving Effects</summary>
  
----

Nearly every effect takes in a `cmd` argument. This argument typically takes the form of a simple particle command, like `particle minecraft:flame`.
However, the macro itself can be any command, which means that additional
arguments can be provided in the field in any `cmd` argument. For example, this can be used
to create an expanding sphere, like so: 

`/execute anchored eyes positioned ^ ^ ^10 run function xze:fx/sphere/spawn_with {cmd:"particle minecraft:end_rod ~ ~ ~ ^ ^ ^100000 0.000002 0 force",radius:4}`

<img width="400" height="225" alt="2026-10-20 21-59-28" src="https://github.com/user-attachments/assets/933ddbb9-4fb5-4f0e-8b58-8f915ae342fc" />

- The speed is controlled by the Speed argument, the `0.000002`. Very small changes can make big differences.
- The direction is controlled by the last value in the Delta argument, the `^100000`. Making this value negative (`^-100000`) will
cause the sphere to contract instead.

----

</details>

<details>
<summary>Particle Quantity Control</summary>
  
----

Sometimes you may want to control the amount of particles used in a circle or sphere effect. For example, if you wanted to make a sphere/circle expand from a single point, you'd have to start with a radius of 0, which would result in very few particles spawning. Instead, you can manually call the internal particle functions. For example, could call the 64-particle circle command: 
`/execute anchored eyes positioned ^ ^ ^10 run function xze:internal/circle/64 {cmd:"particle minecraft:end_rod ~ ~ ~ ^ ^ ^100000 0.000002 0 force",radius:0}`

<img width="400" height="225" alt="2026-12-09 12-10-51" src="https://github.com/user-attachments/assets/5d468bed-9cf4-4a54-aeaf-520b35a50c84" />

The available functions are all powers of 2.

----

</details>


</details>

<details>
<summary>1-Tick Particles</summary>
  
----

Sometimes it may be desired to use a certain particle in an effect, but the given particle persists for too long afterwards.
For example, spawning a `minecraft:flame` lightning bolt would result in the lightning shape lasting for several seconds.

To remedy this, the Delta, Speed, and Count arguments in the `particle` field can be adjusted to make the particle disappear after a tick.
For example:

`/execute positioned ~ ~1 ~ as @p run function xze:fx/lightning/spawn_with {cmd:"particle minecraft:flame ~ ~ ~ ^ ^ ^10000 10000 0"}`
- Put this in a repeating command block

<img width="400" height="225" alt="2026-10-20 23-01-11" src="https://github.com/user-attachments/assets/235d4eed-0609-4462-a4d4-d22b6c402772" />

- This works by making the particle move so fast that they disappear the next tick.

----

</details>

----

Follows the [Smithed Datapack Conventions](https://docs.smithed.dev/conventions/)

No generative AI was used in this project in any capacity.
