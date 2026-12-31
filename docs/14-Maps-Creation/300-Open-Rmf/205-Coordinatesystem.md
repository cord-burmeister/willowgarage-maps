---
state: review
---

# Coordinate systems

In Open-RMF Traffic Editor, understanding the coordinate systems is important because the editor sits between three different worlds:

- The floorplan image (pixels)
- The RMF navigation graph (meters)
- Your robot's own map coordinate system (Nav2, SLAM, AMCL, etc.)

These are stored in the building YAML via the coordinate_system field.

## Reference Image Coordinates (Traffic Editor Drawing Space)

When you load a floorplan image (PNG/JPG) into Traffic Editor, the image uses pixel coordinates:

``` bash
(0,0)
 +------------------> X
 |
 |
 v
 Y
```

Characteristics:

- Origin: top-left corner of the image
- X increases to the right
- Y increases downward
- Units: pixels
- Not suitable for robot navigation directly

Traffic Editor initially places vertices in this image space.

Example:

Floorplan image: 2000 x 1000 px

``` bash
Room corner:
x = 1000 px
y = 500 px
```

This does not yet mean "10 m" or "20 m".

## RMF Building Coordinates (Meters)

After creating a measurement edge and assigning its real-world length, Traffic Editor computes a scale factor:

meters_per_pixel

For example:

Measured hallway:

``` bash
Image distance = 500 px
Real distance  = 25 m

Scale = 25 / 500
      = 0.05 m/px
```

Then every vertex is converted into meter coordinates.

Example:

``` bash
Vertex in image:
(1000, 500)

Scale:
0.05 m/px

RMF coordinate:
(50 m, 25 m)
```

Now all navigation graph points, doors, lifts and lanes are expressed in meters.

## Why Y Coordinates Often Become Negative

This confuses many users.

- Image coordinates: Y grows downward
- Robot coordinate systems: Y grows upward

Traffic Editor internally converts between these conventions.

A location near the bottom of the image may end up with a negative Y value in RMF coordinates.

Example:

``` bash
Image:
(1000, 800)

RMF:
(50, -20)
```

This is normal.

## Multi-Level Buildings

Each level has its own local coordinates.

Example:

``` bash
L1
  (0,0)

L2
  (0,0)
```

Traffic Editor aligns floors using:

- measurements
- fiducials
- reference level alignment

The building YAML stores a reference level and offsets between levels.

## Robot Coordinates

Your robot usually works in a completely separate coordinate frame.

Typical Nav2 map:

``` bash
map
 |
 +-- base_link
```

Example:

``` bash
Robot map:
Origin = lower-left
(0,0)

RMF navigation graph:
Origin = arbitrary point chosen when drawing
```

These origins almost never match.

Example:

``` bash
RMF point:
(12.5, -8.3)

Robot map:
(33.2, 42.7)
```

Same physical location, different coordinate systems.

## RMF to Robot Transformation

RMF Fleet Adapters require reference points.

You provide corresponding locations:

``` yaml
reference_coordinates:
  L1:
    rmf:
      - [12.5, -8.3]
      - [25.2, -8.3]
      - [25.2, -20.7]

    robot:
      - [33.2, 42.7]
      - [45.9, 42.8]
      - [45.8, 30.5]
```

RMF computes:

- translation
- rotation
- scale

and builds a transform between the two frames.

Conceptually:

``` bash
Robot Map
      |
      | transform
      v
RMF Coordinates
```

## Coordinate Systems Supported by Traffic Editor

Traffic Editor can store building data in several coordinate systems:

### reference_image

Most common.

Pixel-based floorplan

### cartesian_meters

Used for indoor robot deployments.

``` bash
cartesian_meters
X,Y directly in meters
```

Useful if you already have surveyed coordinates or CAD-derived coordinates.

### web_mercator

EPSG:3857

Used when integrating with GIS systems and map services.

### wgs84

``` bash
wgs84
Latitude / Longitude
```

GPS-based georeferenced buildings.

## Practical View for Open-RMF + Nav2 Work

For the workflows :

``` bash
OSM Indoor
        ↓
Traffic Editor
        ↓
.building.yaml
        ↓
Navigation Graph
        ↓
RMF Coordinates (meters)
        ↓
Fleet Adapter Transform
        ↓
Nav2 Map Coordinates
```

The most important coordinate frame is usually the RMF navigation graph frame, because all task dispatching, lane planning, lifts, doors, and fleet coordination are expressed in that frame. The fleet adapter is responsible for transforming between RMF coordinates and your robot's local Nav2 map.
