---
state: review
---
# New Building

## Prepare a floorplan image

## Creating a building from a floorplan

In Open-RMF Traffic Editor, a floorplan is typically used as a background drawing that you calibrate to real-world dimensions and then annotate with walls, doors, lanes, waypoints, lifts, and other navigation elements. The editor was specifically designed to annotate building floorplans and generate robot traffic maps and simulation environments.

Typical workflow

### Create a new project

Start traffic-editor
Create a new .project.yaml
Create or open a .building.yaml file.

!!! Note
    We are using the reference image as coordinate system.

![New building](images/traffic-editor-new-building.png)

Add a level

Create a level such as "Ground-Floor".
The level represents one building floor.

![New Level](images/traffic-editor-new-level.png)

### Import the floorplan image

In the level properties, add a floorplan image (PNG, JPG, etc.).
Usually this is a scanned CAD drawing, PDF export, OSM-derived image, or architectural floorplan. I our case we use a prepared image with te default scale factor.

### Draw the building structure

- Add vertices and walls on top of the floorplan.
- Place doors and other structural elements.
- Add lanes and waypoints for robot navigation.

Save the building map.

![First minimal map](images/traffic-editor.png)

## References

[open-rmf.org](https://www.open-rmf.org/): The Open Robotics Middleware Framework (Open-RMF) is a free, open source, modular software system that enables sharing and interoperability between multiple fleets of robots and physical infrastructure, like doors, elevators and building management systems.

[github.com/open-rmf/rmf_demos](https://github.com/open-rmf/rmf_demos): This repository contains demonstrations of the above mentioned capabilities of RMF. It serves as a starting point for working and integrating with Open-RMF.

[rmf_traffic_editor](https://github.com/open-rmf/rmf_traffic_editor/blob/main/README.md): rmf_traffic_editor consists of a interface and tools to create a simulation .world file from a sketched building floor plan. These simulation .world file can be used by other applications, not just limited to RMF.

[multirobotbook](https://osrf.github.io/ros2multirobotbook/traffic-editor.html): This section describes the traffic-editor GUI and simulation tools.

[How to create map for Robot Fleet Management Open-RMF](https://youtu.be/-0tohumIly4?si=TrBJ0YQXG6S73aFj): You Tube Video to create a open-Rmf map
