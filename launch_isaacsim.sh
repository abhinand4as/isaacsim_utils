#!/bin/zsh
# ============================================================
# Isaac Sim Launch Script
# Tuned for: RTX 5070 12GB | Ubuntu 24.04 | ROS 2 Jazzy
# ============================================================

export isaac_sim_package_path=$HOME/apps/robotics/isaacsim
export ROS_DISTRO=jazzy
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export LD_LIBRARY_PATH=$isaac_sim_package_path/exts/isaacsim.ros2.bridge/jazzy/lib:/usr/local/cuda/lib64

# Memory leak fix for long sessions
export GLIBC_TUNABLES=glibc.malloc.arena_max=1:glibc.malloc.mmap_max=0:glibc.malloc.mmap_threshold=2147483647

$isaac_sim_package_path/isaac-sim.sh \
    --/plugins/carb.tasking.plugin/threadCount=16 \
    --/plugins/omni.tbb.globalcontrol/maxThreadCount=16 \
    --/persistent/physics/numThreads=8 \
    --/rtx/post/dlss/execMode=0 \
    --/rtx-transient/resourcemanager/texturestreaming/memoryBudget=0.45
