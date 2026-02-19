FROM ros:noetic-ros-base-focal

# Basis-Pakete installieren

RUN apt-get update && apt-get install -y \
    ros-noetic-rospy-tutorials \
    ros-noetic-image-transport \
    ros-noetic-tf2-geometry-msgs \
    ros-noetic-diagnostic-updater \
    ros-noetic-urdf \
    ros-noetic-tf2-msgs \
    ros-noetic-cv-bridge \
    ros-noetic-robot-state-publisher \
    libopencv-dev \
    libxmlrpcpp-dev \
    tilix \
    && rm -rf /var/lib/apt/lists/*

# Workspace vorbereiten

WORKDIR /home/${USER}/pepper_catkin_ws

# ROS Environment

RUN echo "source /opt/ros/noetic/setup.bash" >> ~/.bashrc
