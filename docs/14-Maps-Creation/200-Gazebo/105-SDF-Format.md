---
state: review
---
# SDFormat

SDFormat (Simulation Description Format), sometimes abbreviated as SDF, is an XML format that describes objects and environments for robot simulators, visualization, and control. Originally developed as part of the Gazebo robot simulator, SDFormat was designed with scientific robot applications in mind. Over the years, SDFormat has become a stable, robust, and extensible format capable of describing all aspects of robots, static and dynamic objects, lighting, terrain, and even physics.

## SDFormats

Do not mix and match the following versions

* SDFormat - The specification. SDF - Synonym for SDFormat, though SDFormat should be preferred, as “SDF” is an acronym with other meanings.
* libsdformat - The C++ parsing code contained within this repository, which can be used to read SDFormat files and return a C++ interface.

| Gazebo   | libsdformat | SDFormat  | Notes |
| -------- | ----------- | --------- | ----- |
| Kura     | 16          | 1.13      |       |
| Jetty    | 15          | 1.12      | LTS   |
| Ionic    | 14          | 1.11      |       |
| Harmonic | 13          | 1.10      | LTS   |
| Garden   | 12          | 1.9       |       |
| Fortress | 11          | 1.8       | LTS   |

!!! Tip "Use new format"
    We use here SDFormat 1.10 for Harmonic and higher versions of Gazebo.

## Recommended practice for the workspace

Given the focus on clean, DRY, reproducible simulation architectures, we follow the recommendations:

* Use <sdf version="1.10"> for all new models and worlds
* Keep a single world_common.sdf or schema include
* Validate with gz sdf -k your_file.sdf to catch schema drift
* Avoid mixing SDF versions across models in the same world

This keeps the environment deterministic and avoids subtle parser differences.

## References

[SDFormat](https://sdformat.org/) : SDFormat (Simulation Description Format), sometimes abbreviated as SDF, is an XML format that describes objects and environments for robot simulators, visualization, and control.

[Downstream Library Support](https://sdformat.org/tutorials/developers/roadmap/): In order to promote consistent support of the SDFormat specification, we list recent releases of some downstream projects and their support of the specification (as well as the caveats)
