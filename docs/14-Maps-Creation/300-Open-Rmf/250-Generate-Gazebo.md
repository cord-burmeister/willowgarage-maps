# Generate Simulation

The beauty of Traffic Editor is that the generated .world files are able to be used in simulation even without RMF. So perhaps you would like to just test out how Traffic Editor is like - you can are able to do a separate installation by cloning the repository, installing the dependencies and building the packages.

## Generating the Simulation environments

!!! Tip "Package Paths"
        The following call will use as output paths directly the package structure, so that gazebo will directly pickup the output files.

``` bash
ros2 run rmf_building_map_tools building_map_generator gazebo ./src/willowgarage_maps/willowgarage_maps/traffic-editor/willow-garage-walls.building.yaml ./src/willowgarage_maps/willowgarage_maps/worlds/willow-garage-walls.world ./src/willowgarage_maps/willowgarage_maps/models
```

then you need to rebuild the workspace

``` bash
colcon build
```

Then you can call the simulation with the world

``` bash
gz sim ./install/willowgarage_maps/share/willowgarage_maps/worlds/willow-garage-walls.world
```

