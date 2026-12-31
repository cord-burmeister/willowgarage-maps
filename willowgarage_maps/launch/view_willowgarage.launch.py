import os
import sys

import launch
import launch_ros.actions
from ament_index_python.packages import get_package_share_directory
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration


def generate_launch_description():
    world_file_name = 'willowgarage.world'
    package_dir = get_package_share_directory('willowgarage_maps')


    declare_world = DeclareLaunchArgument(
        'world',
        default_value=os.path.join(package_dir, 'worlds', world_file_name),
        description='SDF world file',
    )

    ld = launch.LaunchDescription([
        declare_world,
        launch.actions.IncludeLaunchDescription(
            launch.launch_description_sources.PythonLaunchDescriptionSource(
                [get_package_share_directory(
                    'willowgarage_maps'), '/launch/willowgarage.launch.py']
            ),
            launch_arguments={
                'gui': 'true',
                'world': LaunchConfiguration('world'),
            }.items()
        )
    ])
    return ld


if __name__ == '__main__':
    generate_launch_description()
