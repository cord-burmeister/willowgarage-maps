# Introduction

This is a gazebo world for testing the navigation stack of ROS2. It is based on the willow garage world, but with some modifications to make it more suitable for testing navigation algorithms.

This is based on the data source from the model created by Willow Garage.

![Willow Garage](docs/willowgarage-overview.png)

68 Willow Road, Menlo Park, California 94025, USA

!!! warning Subject to change
    Willow Garage is a historical place and the building and the area is subject of change. So all data in this repository is a offline copy to have a stable description. Especially the OpenStreetMap data  will change and will be out of sync in the future. See [68 Willow Road, Menlo Park Current Projects](https://princestreetpartners.com/properties/68-willow-road/)

## Repository structure

``` text
├───.obsidian           ==> Obsidian Configuration
├───.vscode             ==> VS Code configuration
├───blender             ==> Blender description
├───docs                ==> Documentation source
├───output              ==> Output Folder for the documentation
├───post-shared         ==> Input folder for PDF generation
├───pre-shared          ==> Input folder for PDF generation
├───templates           ==> Template Input folder for PDF generation
└───willowgarage_maps   ==> ROS 2 package
```

## Build the books

### Install required tools on Windows

To generate the books as PDF the following tools are required.

``` CMD
choco install miktex -y
choco install pandoc -y
choco install powershell-core -y
choco install plantuml -y
```


