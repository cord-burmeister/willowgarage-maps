import glob
import json
import os

import launch
from ament_index_python.packages import get_package_share_directory
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration


def _resolve_world_path(world_entry, worlds_dir):
    world_name = os.path.basename(world_entry)
    world_path = os.path.join(worlds_dir, world_name)
    if not os.path.exists(world_path):
        raise RuntimeError(
            f"World file '{world_name}' referenced by scopes file is missing at '{world_path}'."
        )
    return world_path


def _load_scope_mappings(worlds_dir):
    scope_files = sorted(glob.glob(os.path.join(worlds_dir, '*_scopes.json')))
    if not scope_files:
        raise RuntimeError(f"No '*_scopes.json' files found in '{worlds_dir}'.")

    mappings = {}
    for scope_file in scope_files:
        project_name = os.path.basename(scope_file)[:-len('_scopes.json')]
        with open(scope_file, encoding='utf-8') as file:
            scope_data = json.load(file)

        site_map = {}
        for site_entry in scope_data.get('sites', []):
            site_name = site_entry.get('site_name')
            site_world = site_entry.get('world')
            if site_name and site_world:
                site_map[site_name] = _resolve_world_path(site_world, worlds_dir)

        storey_map = {}
        for storey_entry in scope_data.get('storeys', []):
            site_name = storey_entry.get('site_name')
            storey_name = storey_entry.get('storey_name')
            storey_world = storey_entry.get('world')
            if site_name and storey_name and storey_world:
                storey_map[(site_name, storey_name)] = _resolve_world_path(storey_world, worlds_dir)

        project_world = os.path.join(worlds_dir, f'{project_name}.world')
        mappings[project_name] = {
            'scope_file': scope_file,
            'sites': site_map,
            'storeys': storey_map,
            'project_world': project_world if os.path.exists(project_world) else None,
        }

    return mappings


def _select_world(context):
    package_dir = get_package_share_directory('willowgarage_maps')
    worlds_dir = os.path.join(package_dir, 'worlds')
    mappings = _load_scope_mappings(worlds_dir)

    project_name = LaunchConfiguration('project').perform(context).strip()
    site_name = LaunchConfiguration('site').perform(context).strip()
    storey_name = LaunchConfiguration('storey').perform(context).strip()

    if not project_name:
        raise RuntimeError(
            "Launch argument 'project' is required. "
            f"Available projects: {', '.join(sorted(mappings.keys()))}"
        )

    if project_name not in mappings:
        raise RuntimeError(
            f"Unknown project '{project_name}'. "
            f"Available projects: {', '.join(sorted(mappings.keys()))}"
        )

    project_data = mappings[project_name]
    selected_world = None

    if storey_name:
        if not site_name:
            raise RuntimeError("Launch argument 'site' is required when 'storey' is provided.")
        selected_world = project_data['storeys'].get((site_name, storey_name))
        if not selected_world:
            available_storeys = sorted(
                storey for site, storey in project_data['storeys'].keys() if site == site_name
            )
            raise RuntimeError(
                f"Unknown storey '{storey_name}' for site '{site_name}' in project '{project_name}'. "
                f"Available storeys for this site: {', '.join(available_storeys) if available_storeys else '(none)'}"
            )
    elif site_name:
        selected_world = project_data['sites'].get(site_name)
        if not selected_world:
            available_sites = sorted(project_data['sites'].keys())
            raise RuntimeError(
                f"Unknown site '{site_name}' for project '{project_name}'. "
                f"Available sites: {', '.join(available_sites) if available_sites else '(none)'}"
            )
    else:
        selected_world = project_data['project_world']
        if not selected_world:
            selected_world = next(iter(project_data['sites'].values()), None)
        if not selected_world:
            raise RuntimeError(
                f"No world file could be resolved for project '{project_name}' from "
                f"'{project_data['scope_file']}'."
            )

    return [
        launch.actions.SetLaunchConfiguration('world', selected_world),
        launch.actions.LogInfo(msg=f"Loading world: {selected_world}"),
    ]


def generate_launch_description():
    package_dir = get_package_share_directory('willowgarage_maps')

    return launch.LaunchDescription([
        DeclareLaunchArgument(
            'project',
            default_value='',
            description="Project name (base name of '*_scopes.json').",
        ),
        DeclareLaunchArgument(
            'site',
            default_value='',
            description='Optional site name. Used to resolve a site-level world.',
        ),
        DeclareLaunchArgument(
            'storey',
            default_value='',
            description='Optional storey name. Requires site and resolves a storey-level world.',
        ),
        DeclareLaunchArgument(
            'world',
            default_value='',
            description='Resolved SDF world file path.',
        ),
        launch.actions.OpaqueFunction(function=_select_world),
        launch.actions.IncludeLaunchDescription(
            launch.launch_description_sources.PythonLaunchDescriptionSource(
                [package_dir, '/launch/willowgarage.launch.py']
            ),
            launch_arguments={
                'gui': 'true',
                'world': LaunchConfiguration('world'),
            }.items(),
        ),
    ])


if __name__ == '__main__':
    generate_launch_description()
