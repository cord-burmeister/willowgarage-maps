---
state: review
---
# Prepare Information

Before you start creating a building in RMF Traffic Editor, it helps to collect a few pieces of information first. The more complete your data is, the less rework you'll have later when generating navigation graphs and maps.

## What do i need

Traffic Editor is fundamentally a navigation graph editor, not a BIM or CAD modeling tool.

The absolute minimum is:

- A floor image (optional but highly recommended)
- A scale reference
- Some waypoints (vertices)
- Connections between waypoints (lanes)

For example, this is enough:

``` bash
A -------- B -------- C
            |
            |
            D
```

where:

- A = charger
- B = corridor intersection
- C = delivery station
- D = elevator

RMF can already plan routes on such a graph.

### What if I don't have walls?

You can still create:

- waypoints
- lanes
- doors
- lifts

without drawing walls.

Many RMF demos use simplified building maps where only the navigation graph matters.

### When do walls become necessary?

Walls are needed if you want to generate:

- occupancy maps
- Nav2 costmaps
- Gazebo worlds
- realistic simulations
- floorplan visualizations

In these cases Traffic Editor uses wall geometry to rasterize a map.

You can even ignore the wall polygons initially and derive a navigation graph directly from corridor connectivity.

### A good Rule

A good rule is:

- Robot navigation only → graph is enough.
- Navigation + Nav2 map generation → need walls.
- Simulation in Gazebo/Ignition → need walls, doors, and geometry.

## Floor Geometry

At minimum:

- Floor plan image (PNG, JPG, SVG, PDF)
- Building dimensions
- Scale information e.g. one pixel = 0.05 m or a known wall length (15.3 m)

This is needed to correctly scale the drawing in Traffic Editor.

## Floor Levels

Traffic Editor models each floor separately.

Prepare:

- Information ExampleLevel name L1, Ground Floor
- Elevation 0.0 m
- Next floor elevation 4.2 m

For multi-floor buildings:

- staircase locations
- elevators
- ramps

## Navigable Areas

Identify where robots may drive:

- hallways
- offices
- warehouses
- loading areas

And where they cannot:

- walls
- restricted rooms
- emergency exits
- furniture-filled areas

## Door Information

For each door:

- position
- width
- door type

Examples:

- normal swing door
- automatic door
- bidirectional door
- controlled access door

RMF can later interact with doors through adapters.

## Navigation Graph

Traffic Editor is primarily a graph editor.

You should know:

- pickup locations
- delivery points
- charging stations
- elevators
- waiting points

Think of questions such as:

- Where should a robot stop?
- Where are tasks performed?

Those locations become graph vertices.

## Lift Information

For each elevator:

- cabin dimensions
- served floors
- door positions
- lift name

Example:

``` bash
Lift_A
  Floors: L1,L2,L3
  Cabin: 2.0m x 1.5m
```

## Robot Constraints

Know your robot's:

- footprint size
- minimum turning radius
- holonomic vs differential drive
- maximum slope

For example:

``` bash
Property ValueWidth 0.55 m
Length 0.75 m
Turning radius 0 m (holonomic)
```

This affects lane placement and clearance around doors.

## Coordinate System

Traffic Editor ultimately needs a metric coordinate system.

Prepare:

- map origin
- scale
- north direction (optional)

If the source is:

``` bash
CAD (DWG/DXF)
IFC
OSM Indoor
```

then verify all dimensions are in meters before importing.

## Room Semantics (Optional)

Useful for RMF task planning:

``` bash
Area TypeRoom 101 Office
Room 205 Meeting
Dock A Delivery
Charger 1 Charging
```
<!-- 
Since working with OSM Indoor, it is recommend extracting:

- rooms
- doors
- corridors
- stairs
- elevators
- level information

before opening Traffic Editor.

A useful intermediate structure is:

Building
 ├─ Level 0
 │   ├─ Rooms
 │   ├─ Doors
 │   └─ Navigation graph
 ├─ Level 1
 │   ├─ Rooms
 │   ├─ Doors
 │   └─ Navigation graph
 └─ Elevators 
 -->

The most valuable information to prepare is:

- Level definitions
- Door locations
- Elevator locations
- Accurate scale
- Robot stopping points (waypoints)

Those five items cover about 90% of the manual work in Traffic Editor.



### Derive floorplan from blender

When starting n blender a floorplan image is easy to create.

Ensure that the grid is defined like following

- Add grid in x and y
- Define scale to $1$ m
- Define subdivisions to $10$ m (so ever 10 m a bigger grid line)

![Defining Grid in blender](images/defining-grids-in-blender.png)

Goal is to have an image with a resolution of one pixel is $0.05$ m.
So the floorplan is about 60x50m. So this requires a image of 1200x1000 pixel.

![Normalized floorplan](images/blender-floorplan-1200x1000.png)

### Post Process in paint.net

I am converting this to a proper format and content.

First reduce the content to only the walls by auto select background and remove it

Then convert to a black and transparent color.

![Reduce Lightness](images/blender-floorplan-1200x1000-brightness.png)

When saving the image to a png file make sure to use 24 Bit Depth

![Store 24 Bit Depth](images/Store-24Bit-Depth.png)

The final version shall look like

![Final Map](images/blender-floorplan-1200x1000-bw.png)

### Check file format

On Unix you can check the correct file format with

``` bash
file blender-floorplan-1200x1000-bw.png
```

The output shall indicate the 8Bit RGB format. This ensure proper loading

``` bash
blender-floorplan-1200x1000-bw.png: PNG image data, 1200 x 1000, 8-bit/color RGB, non-interlaced
```
