# Dataset: Willow Garage Indoor Model

Version: 1.0

Author: Cord
Created: 2026-11-21

Sources:

- Willow Garage simulation model for gazebo [^GazeboFuel-OpenRobotics-Willow-Garage]
- OpenStreetMap building footprint [^OpenstreetMap-Source]
- 68 WILLOW ROAD HISTORIC RESOURCE EVALUATION is used to validate externals views. No material is used [^HISTORIC-RESOURCE-EVALUATION]

Excluded sources:

- Architectural CAD drawings
- Owner BIM models
- Internal facility documentation

Method:

- Converted to the original meshes of the Willow Garage model from collada to gltf format inside blender.
- Updated a blender file to new version (no collada support anymore)
- Created a new .world version of the Willow Garage
- Derive a floorplan from the 3d model into a png and drawio based on the blender model
- Used JOSM to create a offline .osm data set from the willow garage building as of 2026. No publishing to the cloud will be performed.

<!-- - Corridor network measured manually
- Rooms reconstructed from measurements
- Geometry digitized in QGIS
- Converted to IFC using Bonsai -->

<!-- Known limitations:
- Staff-only areas not surveyed -->

## References

[^GazeboFuel-OpenRobotics-Willow-Garage]: Willow Garage, Open Robotics (2023) [Willow Garage Model](https://app.gazebosim.org/OpenRobotics/fuel/models/Willow%20Garage), [This model is licensed under Creative Commons Zero v1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0/)

[^OpenstreetMap-Source]: OpenStreetMap [Willow Garage](https://www.openstreetmap.org/#map=19/37.452313/-122.165598&layers=D) This data is licensed under [Open Data Commons Open Database License (ODbL) v1.0](https://opendatacommons.org/licenses/odbl/1-0/)

[^HISTORIC-RESOURCE-EVALUATION]: City of Menlo Park, PREPARED FOR 68 WILLOW OWNER, LLC, October 23, 2024  [68 WILLOW ROAD HISTORIC RESOURCE EVALUATION](https://www.menlopark.gov/files/sharedassets/public/v/1/community-development/documents/projects/under-review/68-will-rd/68-willow-rd_historic-resources-assessment.pdf)
