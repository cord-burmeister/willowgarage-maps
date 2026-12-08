---
state: to-do
---
# Blender $\to$ SDFormat $\to$ Gazebo Harmonic

## A Practical, Reproducible Pipeline for Robotics Simulation

Below is a workflow that avoids the usual pitfalls: messy exports, inconsistent scales, broken collisions, and semantic layers that don’t survive the trip into Gazebo.

## Import from original model

First we import the original model

![Imported Model](images/blender-import.png)

## Authoring in Blender

### Goal: Produce clean, simulation‑ready geometry

### Scene Setup

- Set **Units → Metric**, **Length → Meters**, **Unit Scale = 1.0**  
  (This ensures 1 Blender unit = 1 meter, matching SDFormat and Gazebo.)

- Set **Forward = -Y**, **Up = Z**  
  (Matches Gazebo’s coordinate conventions.)

### Modeling Guidelines

- Keep geometry **watertight** and **manifold**  
  $\to$ Avoid non‑manifold edges, internal faces, and inverted normals.

- Use **Collections** to structure your model:  

``` bash
  Building/
    Walls/
    Floors/
    Ceilings/
    Fixtures/
    Semantic/
  ```

- Use **naming conventions** that survive export:

``` bash
  wall_01
  door_frame_main
  room_semantic_kitchen
  zone_semantic_corridor
  ```

### Collision Geometry

- Create simplified collision meshes in a separate collection:  

``` bash
  Collision/
    wall_01_col
    table_col
```

- Keep collision meshes low‑poly and convex where possible.

### Materials

- Use **PBR materials** (Base Color, Roughness, Metallic, Normal).  
- Keep texture names stable:  

``` bash
  wall_plaster_basecolor.png
  wall_plaster_normal.png
  ```

## Exporting from Blender

Goal: Produce a clean, portable asset format

### Recommended export format: glTF 2.0 (.glb) 

Why glTF?

- Stable, modern, well‑supported in Gazebo Harmonic  
- Preserves materials, transforms, and naming  
- Compact and portable

!!! warning "Blender 5.0 support"
	Blender 5.0 does not support the collada import and export anymore. This was the preferred format in the past for gazebo meshes.

### Export settings

- **Include → Selected Objects**  
- **Transform → +Y Forward, Z Up**  
- **Geometry → Apply Modifiers**  
- **Materials → Export**  
- **Images → Embed** (for .glb)

Collision meshes can be exported separately or included in the same file with `_col` suffixes.

![Blender Export](images/blender-glb-export.png)

## Building the SDFormat Model Package

Goal: A clean, DRY, maintainable model structure

### Recommended folder layout

``` bash
Willow_Garage/
  model.config
  model.sdf
  meshes/
    building.glb
    collision/
      walls_col.glb
  materials/
    textures/
      *.png
  semantic/
    rooms.yaml
    zones.yaml
```

### `model.config`

Minimal, clean, versioned:

```xml
<model>
  <name>Willow_Garage</name>
  <version>1.0</version>
  <sdf version="1.10">model.sdf</sdf>
</model>
```

### `model.sdf`

Reference your exported geometry:

```xml

<?xml version="1.0" ?>
<sdf version="1.10">
  <model name="willowgarage">
    <static>true</static>
    <pose>-20 -20 0 0 0 0</pose>
    <link name="walls">
      <collision name="collision">
        <geometry>
          <mesh>
            <uri>meshes/willowgarage.glb</uri>
          </mesh>
        </geometry>
      </collision>
      <visual name="visual">
        <geometry>
          <mesh>
            <uri>meshes/willowgarage.glb</uri>
          </mesh>
        </geometry>
        <cast_shadows>false</cast_shadows>
      </visual>
    </link>
  </model>
</sdf>
```

## Loading into Gazebo Harmonic

Goal: Deterministic, warning‑free simulation

<!-- TODO:  Continue here -->
### World file structure

Use a **centralized `world_common.sdf`** for DRY settings:

``` bash
worlds/
  my_world.sdf
  world_common.sdf
models/
  my_building/
```

`my_world.sdf`:

```xml
<include>
  <uri>model://my_building</uri>
</include>
```

### Test with:

``` bash
gz sim my_world.sdf
```

If everything is clean:

- No warnings about missing textures  
- No scale mismatches  
- No collision errors  
- Deterministic loading order  
