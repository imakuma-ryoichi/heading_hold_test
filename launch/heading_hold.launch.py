from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package='heading_hold',
            executable='bno055_node',
            name='bno055_node',
            output='screen',
            parameters=['config/bno055.yaml']
        ),

        Node(
            package='heading_hold',
            executable='heading_hold_node',
            name='heading_hold_node',
            output='screen'
        ),
    ])
