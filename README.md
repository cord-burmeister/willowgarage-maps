# Introduction

This is a gazebo world for testing the navigation stack of ROS2. It is based on the willow garage world, but with some modifications to make it more suitable for testing navigation algorithms.

This is based on the data source from the model created by Willow Garage.

![Willow Garage](docs/willowgarage-overview.png)

68 Willow Road, Menlo Park, California 94025, USA

!!! warning Subject to change
    Willow Garage is a historical place and the building and the area is subject of change. So all data in this repository is a offline copy to have a stable description. Especially the OpenStreetMap data  will change and will be out of sync in the future. See [68 Willow Road, Menlo Park Current Projects](https://princestreetpartners.com/properties/68-willow-road/)

## Repository structure

``` text
.obsidian           ==> Obsidian Configuration
.vscode             ==> VS Code configuration
blender             ==> Blender description
docs                ==> Documentation source
output              ==> Output Folder for the documentation
post-shared         ==> Input folder for PDF generation
pre-shared          ==> Input folder for PDF generation
templates           ==> Template Input folder for PDF generation
willowgarage_maps   ==> ROS 2 package
```

## Launch IFC scope worlds

Use the IFC scope-aware launch file to resolve a world from `*_scopes.json` by project, site, and storey name:

```bash
ros2 launch willowgarage_maps view_ifc.launch.py project:=AC20_FZK_Haus_WallsAndOpenDoors_TX site:=Gelaende storey:=Erdgeschoss
```

- `project` maps to the `*_scopes.json` base name.
- `site` is optional (site-level world).
- `storey` is optional and requires `site` (storey-level world).

## Build the books

### Install required tools on Windows

To generate the books as PDF the following tools are required.

``` CMD
choco install miktex -y
choco install pandoc -y
choco install powershell-core -y
choco install plantuml -y
```

You can then generate the book with the powershell script

``` powershell
GenerateBooks.ps1
```

## Managing the documents with obsidian

The repository can be handled as a vault for obsidian. This gives the possibility to manage the single markdown source files per status.
Using the frontmatter with properties to manage the status of the chapters.

Use the Obsidan-Base view $\to$ Kanban to keep track of the status

![Obsidian Kanban](docs/obsidian-kanban.png)

To maintain the correlation we generate markdown files with links.

``` powershell
GenerateContentIndex.ps1
```

These can be viewed with

![Obsidian Graph](docs/obsidian-graph.png)
