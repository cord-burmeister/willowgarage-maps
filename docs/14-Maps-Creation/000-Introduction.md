---
header-includes:
  - \usepackage{draftwatermark}
output:
  pdf_document:
    keep_tex: yes
state: review
---

# Introduction

Creating a reliable simulation starts with a good world and a usable map.

The goal is to produce worlds and maps that are simple to maintain, realistic enough for behavior validation, and deterministic enough for tuning and benchmarking.

## Supported ROS Distribution

ROS 2 Lyrical Luth is now the newest ROS 2 LTS release, but Open-RMF has not yet added official Lyrical support.

Therefore this repository is tested with

* Ubuntu 24.04 LTS
* ROS 2 Jazzy
* Gazebo Harmonic
* Open-RMF Jazzy branch
