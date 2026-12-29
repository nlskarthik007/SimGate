FROM osrf/ros:humble-desktop

ENV DEBIAN_FRONTEND=noninteractive

# Install system and ROS 2 Humble packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    ros-humble-navigation2 \
    ros-humble-nav2-bringup \
    ros-humble-robot-localization \
    ros-humble-gazebo-ros-pkgs \
    ros-humble-xacro \
    ros-humble-joint-state-publisher \
    ros-humble-foxglove-bridge \
    ros-humble-rosbag2-storage-mcap \
    python3-colcon-common-extensions \
    python3-pip \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

# Install Python analysis & evaluation dependencies (pin numpy<2 for Ubuntu 22.04 / ROS 2 Humble compatibility)
RUN pip3 install --no-cache-dir \
    "numpy<2" \
    pyyaml \
    pandas \
    matplotlib \
    scipy

WORKDIR /simgate_ws

# Configure entrypoint to auto-source ROS 2 and workspace overlays
RUN printf '#!/usr/bin/env bash\nset -e\nsource /opt/ros/humble/setup.bash\nif [ -f /simgate_ws/install/setup.bash ]; then\n  source /simgate_ws/install/setup.bash\nfi\nexec "$@"\n' > /ros_entrypoint_simgate.sh \
    && chmod +x /ros_entrypoint_simgate.sh

ENTRYPOINT ["/ros_entrypoint_simgate.sh"]
CMD ["bash"]
