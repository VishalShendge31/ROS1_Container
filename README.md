# ROS1 Container for Pepper Robot Development

A Docker-based development environment for ROS1 Noetic with Pepper robot support. This containerized setup provides a clean, reproducible workspace with GUI support (RViz, tilix) and all necessary ROS packages pre-installed.

## 📋 Prerequisites

- **Docker**: Install from [docker.com](https://docs.docker.com/get-docker/)
- **Docker Compose**: Usually comes with Docker Desktop, or install separately
- **X11 Server**: For GUI applications (pre-installed on most Linux distributions)
- A local ROS workspace at `~/pepper_catkin_ws` (will be created if it doesn't exist)

### System Requirements
- Linux (Ubuntu 20.04+ recommended)
- At least 4GB RAM
- 10GB free disk space

---

## 🚀 Quick Start

### 1. Clone the Repository
```bash
git clone https://github.com/VishalShendge31/ROS1_Container.git
cd ROS1_Container
```

### 2. Enable X11 Forwarding (for GUI support)
```bash
xhost +local:docker
```

### 3. Build the Docker Image
```bash
docker-compose build
```

### 4. Run the Container
```bash
docker-compose up -d
```

### 5. Access the Container
```bash
docker exec -it ros1_pepper_container bash
```

---

## 📦 Included Packages

The container comes with the following ROS packages pre-installed:

- `ros-noetic-rospy-tutorials`
- `ros-noetic-image-transport`
- `ros-noetic-tf2-geometry-msgs`
- `ros-noetic-diagnostic-updater`
- `ros-noetic-urdf`
- `ros-noetic-tf2-msgs`
- `ros-noetic-cv-bridge`
- `ros-noetic-robot-state-publisher`
- **OpenCV** (`libopencv-dev`)
- **XML-RPC** (`libxmlrpcpp-dev`)
- **Tilix** (terminal emulator)

---

## 🛠️ Building and Running

### Build Only
```bash
docker-compose build
```

### Run Container in Background
```bash
docker-compose up -d
```

### Run Container in Foreground (see logs)
```bash
docker-compose up
```

### Stop Container
```bash
docker-compose down
```

### Rebuild from Scratch (no cache)
```bash
docker-compose build --no-cache
```

---

## 📂 Workspace Structure

The container automatically mounts your local workspace:

```
~/pepper_catkin_ws (host) → /home/pepper_catkin_ws (container)
```

### Setting Up Your Catkin Workspace

If you haven't created a workspace yet:

```bash
# Create workspace on host
mkdir -p ~/pepper_catkin_ws/src
cd ~/pepper_catkin_ws
catkin_make

# Enter container
docker exec -it ros1_pepper_container bash

# Inside container, source workspace
source devel/setup.bash
```

---

## 🖥️ Usage Examples

### Running ROS Nodes
```bash
# Enter container
docker exec -it ros1_pepper_container bash

# Start ROS master
roscore

# In another terminal (new container session)
docker exec -it ros1_pepper_container bash
rosrun  
```

### Using RViz
```bash
docker exec -it ros1_pepper_container bash
rosrun rviz rviz
```

### Using Tilix Terminal
```bash
docker exec -it ros1_pepper_container bash
tilix
```

### Building Your Packages
```bash
docker exec -it ros1_pepper_container bash
cd /home/pepper_catkin_ws
catkin_make
source devel/setup.bash
```

---

## 🔧 Configuration

### Environment Variables

The container sets the following environment variables:
- `DISPLAY`: For X11 forwarding
- `QT_X11_NO_MITSHM=1`: Fixes Qt rendering issues

### Network Mode

The container uses `host` network mode, allowing seamless ROS communication with nodes outside the container.

### Privileged Mode

Runs in privileged mode to access hardware devices (cameras, sensors, etc.).

---

## 🐛 Troubleshooting

### GUI Applications Not Working

**Issue**: RViz or other GUI apps don't start

**Solution**:
```bash
# On host machine
xhost +local:docker

# If still not working, try:
xhost +
```

### Permission Denied Errors

**Issue**: Cannot access mounted volumes

**Solution**:
```bash
# Check ownership of workspace
ls -la ~/pepper_catkin_ws

# Fix permissions if needed
sudo chown -R $USER:$USER ~/pepper_catkin_ws
```

### Container Not Starting

**Issue**: Container exits immediately

**Solution**:
```bash
# Check logs
docker-compose logs

# Remove old containers
docker-compose down
docker-compose up
```

### ROS Master Not Found

**Issue**: Nodes can't connect to roscore

**Solution**:
```bash
# Inside container, ensure ROS environment is sourced
source /opt/ros/noetic/setup.bash

# Check ROS_MASTER_URI
echo $ROS_MASTER_URI
```

---

## 📝 Additional Commands

### View Running Containers
```bash
docker ps
```

### View All Containers (including stopped)
```bash
docker ps -a
```

### Remove Container and Image
```bash
docker-compose down
docker rmi ros1_image
```

### Access Container with Root User
```bash
docker exec -it -u root ros1_pepper_container bash
```

### Copy Files to/from Container
```bash
# Host to container
docker cp local_file.txt ros1_pepper_container:/home/pepper_catkin_ws/

# Container to host
docker cp ros1_pepper_container:/home/pepper_catkin_ws/file.txt ./
```

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## 📄 License

This project is open source. Please check the repository for license details.

---

## 📧 Contact

For questions or issues, please open an issue on GitHub.

---

## 🔗 Useful Links

- [ROS Noetic Documentation](http://wiki.ros.org/noetic)
- [Docker Documentation](https://docs.docker.com/)
- [Pepper Robot Documentation](http://doc.aldebaran.com/2-5/home_pepper.html)

---

**Happy Coding! 🤖**
