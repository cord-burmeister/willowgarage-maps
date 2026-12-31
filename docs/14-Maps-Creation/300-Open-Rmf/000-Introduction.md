---
state: review
---

# Introduction

## Scope and Purpose

Open-RMF (Open Robotics Middleware Framework) is an open-source framework for coordinating heterogeneous robot fleets and integrating them with shared building infrastructure.

Open-RMF is not a robot navigation stack and not a simulator. Instead, it operates at a higher level:

- Assigning tasks and goals to robots
- Resolving conflicts in corridors and intersections
- Coordinating robots at doors and lifts
- Sharing routes and traffic schedules
- Integrating external systems such as elevators and building management systems
- Dispatching and monitoring tasks across multiple robot fleets
- Typical robot capabilities—such as localization, mapping, obstacle avoidance, and local motion control—remain the responsibility of the individual fleet. Open-RMF communicates with these fleets through adapters.

This chapter examines Open-RMF in the context of simulation. The goal is to evaluate whether it provides a suitable coordination layer for multi-robot scenarios in buildings and other infrastructure-rich environments.

## The Problem Open-RMF Addresses

Many individual robots can navigate successfully on their own. Coordination becomes difficult when several robots share the same space.

Examples include:

- Two robots approaching the same narrow corridor
- Three robots requesting the same elevator
- A robot needing to reserve a door while another fleet approaches
- Conflicting routes producing delays or deadlocks
- Tasks arriving dynamically while existing missions are active
- Different fleet implementations requiring a common operational view
- A fleet manager can be developed for each project, but such an implementation often becomes tightly coupled to one robot platform or building. Open-RMF offers a reusable, open-source alternative based on shared building maps, traffic rules, robot states, and task requests.

## Open-RMF as a Coordination Layer

Open-RMF may be considered part of the following architecture:

This separation allows each component to be evaluated independently:

- The simulator evaluates robot behavior and sensor models.
- Fleet software evaluates localization and local navigation.
- Open-RMF evaluates system-wide scheduling and coordination.
- Fleet adapters evaluate communication and coordinate transformation.
- Building infrastructure evaluates operational integration.


## Why Evaluate Open-RMF with Simulation?

Simulation is useful because Open-RMF coordinates events that are expensive or disruptive to reproduce physically.

A simulated environment allows the evaluation to test:

- Multiple robots sharing the same map
- Multi-floor buildings with lifts
- Automated and restricted doors
- Robot failures and delayed responses
- Dynamic task arrival
- Lane reservations and conflicting routes
- Fleet adapters for different robot platforms
- Different traffic volumes and scheduling strategies
- Repeated tests with known initial conditions
- A simulation can also be reset quickly. This makes it practical to test rare situations such as simultaneous task requests, blocked corridors, adapter failures, or changes to the building layout.

Simulation is therefore useful for answering architectural questions before committing to physical deployment.

## The Role of the Traffic Editor

Open-RMF includes the Traffic Editor, a tool for annotating a building floorplan. It is used to define:

- Building levels
- Rooms and walls
- Doors
- Lanes and waypoints
- Lift locations
- Navigation graph connections
- Measurement scales
- Reference coordinates
- Generated Gazebo or other simulation assets
- The Traffic Editor bridges building data and robot coordination data. A building map can therefore become both a robot simulation environment and a source of traffic and infrastructure information.

## Important Boundaries

Open-RMF should not be assumed to provide:

- Localization for the robot
- A complete local navigation algorithm
- Obstacle avoidance between unknown objects
- Accurate robot dynamics
- Sensor simulation
- Automatic conversion of all existing fleet protocols
- A production-ready building integration
- Guaranteed performance without adequate adapter and traffic configuration
- Likewise, a successful simulation does not prove that the complete deployment is safe or operational. Simulated timing, sensors, infrastructure behavior, and human activity may differ significantly from the real environment.

Evaluation Result
Open-RMF is worth evaluating when coordination requirements exist across multiple robots, fleets, or building systems. It is less compelling when a single robot operates in an isolated environment or where centralized coordination provides no meaningful benefit.





## References

[Open-RMF](https://www.open-rmf.org/): Open-RMF is a free, open-source, modular software framework for interoperability between robot fleets and building infrastructure.

[Open-RMF Demos](https://github.com/open-rmf/rmf_demos): Demonstration projects for Open-RMF fleet coordination and infrastructure integration.

[Open-RMF Traffic Editor](https://github.com/open-rmf/rmf_traffic_editor): Tools for editing building maps and generating traffic graphs and simulation environments.

[The ROS 2 Multi-Robot Book](https://osrf.github.io/ros2multirobotbook/traffic-editor.html): Background material about Traffic Editor and multi-robot traffic management.


