---
state: to-do
---
# Manual Setup

This chapter describe how to setup a ROS 2 environment manually step by step. Here using the jazzy as target ROS 2 distribution.

## Get setup scripts

Clone the repository with the provisioning scripts

``` bash
git clone https://github.com/cord-burmeister/x3plus_setup.git
```

!!! tip "Git Setup"
    Do not forget to setup git config when you want to push changes to the repository when working inside the WSL image.
    Define your personal `user.name` and `user.email` in the git config.

Change into the `bash`folder which contains the unix installation scripts.

``` bash
cd x3plus_setup/bash
```

## Installing ROS 2

``` bash
./setup-jazzy.sh
./setup-jazzy-user.sh
source ~/.bashrc
```

Quick check if installation works with `rviz2`

## Installing Gazebo

!!! warning "Consider Non default combinations"
    The following script will install the default version of gazebo for the ROS 2 distribution. This might not the intended target version. This needs to handled manually.

``` bash
./setup-gazebo.sh
```

Quick check if installation works with `gz sim`. Run the *Tugbot in Warehouse* sample to check graphic performance.

![GZ Sim](images/gz-sim.png)

## Installing Open-Rmf

``` bash
./setup-open-rmf.sh
./setup-open-rmf-demos.sh
```

!!! warning "Source Demo packages"
    Not all distribution have a valid demo package. In that case the demo packages will be build from source.

The script will perform:

* First tries binary packages:

    ``` text
    ros-<distro>-rmf-demos-gz
    ros-<distro>-rmf-demos
    ```

* If neither exists:

  * Installs ros-<distro>-rmf-dev (required base)
  * Clones/updates open-rmf/rmf_demos (branch = distro, and rolling -> main)
* Runs rosdep install
* Builds with colcon build --symlink-install
* Prints how to source the workspace

Workspace defaults to ~/rmf_demos_ws and can be overridden with RMF_DEMOS_WS.

Quick check if installation works with

Assuming you're using the current ROS 2 Jazzy + rmf_demos_gz setup, the basic preparation is:

### Start the RMF Office world

``` bash
ros2 launch rmf_demos_gz office.launch.xml
```

This should start:

* Gazebo Harmonic
* RMF core services
* Traffic schedule
* Fleet adapters
* Doors
* Lifts
* API server (depending on configuration)

Verify that Gazebo is actually running

![Office Gazebo](images/rmf-gz-office.png)

Verify that RViz2 is actually running

![Office RViz2](images/rmf-rviz2-office.png)

### Verify robots exist

``` bash
ros2 topic echo /fleet_states --once
```

You should see:

* tinyRobot1
* tinyRobot2

which you previously showed.

If the robots are listed, the fleet adapter is running.

### Verify navigation graph generation

The Office demo ships with pre-generated navigation graphs, but you can check:

``` bash
ros2 topic list | grep graph
```

## Dispatch tasks

You can request the robot to deliver a can of coke from pantry to hardware_2 through the following:

``` bash
ros2 run rmf_demos_tasks dispatch_delivery -p pantry -ph coke_dispenser -d hardware_2 -dh coke_ingestor --use_sim_time
```

You can also request the robot to move back and forth between coe and lounge through the following:

``` bash
ros2 run rmf_demos_tasks dispatch_patrol -p coe lounge -n 3 --use_sim_time
```

## Traffic Editor

Open the sample building definition for the office

![Traffic Editor](images/rmf-traffic-editor.png)

### Open the RMF Dashboard

If running the API server:

``` bash
ros2 launch rmf_demos_dashboard_resources dashboard.launch.xml
```

or access the web UI at:

http://localhost:3000


depending on the version.

7. Dispatch a task

For example:

ros2 run rmf_demos_tasks dispatch_delivery \
  -p pantry \
  -d hardware_2


or through the dashboard.

Then watch:

ros2 topic echo /fleet_states


The robot's task_id and waypoint sequence should change.

8. If robots do not move

Based on the issues you reported previously, check these in order:

/clock is publishing.
Gazebo is visible and not white.
gz sim process is running.
Fleet adapter publishes /fleet_states.
Robot TF exists:
ros2 topic echo /tf --once

RMF receives path requests:
ros2 topic list | grep path

For your Docker Desktop setup

Since you are running:

Windows host
Docker Desktop
VMM/WSL2 backend
Gazebo inside a container

the biggest preparation step is usually getting GPU/OpenGL forwarding working. The white Gazebo window you observed earlier is often the root cause. RMF may start successfully, but without a functioning Gazebo simulation the robots will never move because simulation time does not advance correctly.

If you're using the latest Open-RMF office demo image, I can give you a complete step-by-step startup sequence (container creation, X11/Wayland setup, Office launch, dashboard launch, and task dispatch) specifically for Windows + Docker Desktop.
