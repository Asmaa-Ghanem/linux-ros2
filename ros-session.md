# Linux & ROS Session
# Intro to Linux

## What is Linux?
![image](https://hackmd.io/_uploads/rJ-Hz9Oqle.png)

* **Open-source** OS **kernel** 
> * What is Open-source?
>   * The source code is freely available for anyone to view, modify, and distribute
>   * No licensing fees, unlike proprietary operating systems
>   * Encourages collaboration and innovation
> * What is a kernel?
>   * Bridge between the software (applications, user commands) and the hardware (CPU, memory, storage, devices).
>   * It manages system resources, handles processes, and allows software to interact with the physical computer.

* Strong Security
* Combined with software packages and utilities to create **distributions**

> **Distributions**
> * Linux kernels with specific use-case softwares
> * Contain kernel, package management system, desktop environment, pre-installed software and utilities, specific configurations
> * Common distros include:
>   * **Ubuntu** (User-friendly, great for beginners and robotics)
>   * **Debian** (Stable, forms the base for Ubuntu)
>   * **Fedora** (Cutting-edge features, Red Hat sponsored)
>   * **Mint** (Ubuntu-based, Windows-like interface)
>   * **Arch Linux** (Minimalist, advanced users)

## Why Linux for Robotics?
1. **High performance**
2. **Hardware Compatibility**
3. **Development Ecosystem**
4. **Customization and Control**

## Command Line Interfaces (CLIs), Shell, Bash

### What is a CLI?
A Command Line Interface allows users to interact with the operating system through text commands instead of graphical interfaces. 

### Shell vs Terminal
- **Terminal**: The program that provides the text interface
- **Shell**: The interpreter that processes and executes commands, manages I/O, env variables, script execution.
![image](https://hackmd.io/_uploads/ryYFHs_clx.png)

### Bash
- Bourne Again Shell - the most common shell in Linux
- **Bash Script**
   * Text file containing Bash commands
   * Automate repetitive tasks and set up environments
   * Extension: .sh 

> Opening a terminal opens a new interactive shell session. 
> Automatically runs its own Bash script (called **.bashrc** file)
> Configuration file for the Bash shell.
> Run `~/.bashrc` in your home dir !

### Basic Shell Concepts
```bash
# Comments start with #
command [options] [arguments]
# Example of a bash script:
#!/bin/bash
mkdir my_robot_project
cd my_robot_project
touch main_controller.py
echo "Project created successfully!"
```

## File System Hierarchy and Permissions

### Linux File System Structure
```
/                    # Root directory (top of hierarchy)
├── bin/            # Essential user binaries
├── boot/           # Boot loader files
├── dev/            # Device files
├── etc/            # System configuration files
├── home/           # User home directories
│   └── username/   # Individual user directory
├── lib/            # Essential shared libraries
├── media/          # Removable media mount points
├── mnt/            # Temporary mount points
├── opt/            # Optional software packages
├── proc/           # Process and kernel information
├── root/           # Root user's home directory
├── run/            # Runtime data
├── sbin/           # System binaries
├── sys/            # System files
├── tmp/            # Temporary files
├── usr/            # User programs and data
│   ├── bin/        # User binaries
│   ├── lib/        # User libraries
│   └── local/      # Locally installed software
└── var/            # Variable data (logs, databases)
```

### File Permissions

#### Permission Notation
```bash
-rwxrw-r-- 1 user group 1024 Jan 15 10:30 filename
│││││││││
│││││││└┴─ Other permissions (read)
│││││└┴─── Group permissions (read, write)
││└┴┴───── Owner permissions (read, write, execute)
└────────── File type (- = file, d = directory, l = link)
```

#### Permission Types
- **r (read)**: View file contents or list directory contents
- **w (write)**: Modify file or add/remove files in directory
- **x (execute)**: Run file as program or access directory

#### Numeric Permissions
```bash
# Binary to decimal conversion:
# rwx = 111₂ = 7₁₀
# rw- = 110₂ = 6₁₀
# r-x = 101₂ = 5₁₀
# r-- = 100₂ = 4₁₀
```

**To change permissions:**
```bash
chmod 755 script.sh    # rwxr-xr-x (owner: rwx, group: r-x, other: r-x)
chmod 644 config.txt   # rw-r--r-- (owner: rw-, group: r--, other: r--)
chmod 600 private.key  # rw------- (owner: rw-, group: ---, other: ---)
```

## Basic Commands 

### Navigation
```bash
# Print Working Directory - show current location
pwd

# Change Directory
cd /home/user              # Absolute path
cd Documents/              # Relative path
cd ..                      # Go up one directory
cd ~                       # Go to home directory
cd -                       # Go to previous directory

# List Directory Contents
ls                         # Basic listing
ls -l                      # Long format (detailed)
ls -la                     # Long format including hidden files

# Tree view (install with: sudo apt install tree)
tree                       # Show directory structure as tree
tree -L 2                  # Limit depth to 2 levels
```

### File & Directory Management
```bash
# Create Directories
mkdir new_directory
mkdir -p path/to/nested/directories    # Create parent directories
mkdir dir1 dir2 dir3                   # Create multiple directories

# Create Files
touch newfile.txt                      # Create empty file or update timestamp
echo "Hello World" > file.txt          # Create file with content
echo "More content" >> file.txt        # Append to existing file

# Copy Files and Directories
cp source.txt destination.txt          # Copy file
cp -r source_dir/ dest_dir/            # Copy directory recursively

# Move/Rename Files and Directories
mv oldname.txt newname.txt             # Rename file
mv file.txt /path/to/destination/      # Move file

# Remove Files and Directories  
rm file.txt                            # Remove file
rm -r directory/                       # Remove directory recursively
rm -rf directory/                      # Force remove (use carefully!)
rmdir empty_directory/                 # Remove empty directory

# View File Contents
cat file.txt                           # Display entire file
head file.txt                          # First 10 lines
head -n 5 file.txt                     # First 5 lines
tail file.txt                          # Last 10 lines
tail -f logfile.txt                    # Follow file (useful for logs)

# Search and Find
find /path -name "*.txt"               # Find files by name pattern
find . -type f -name "*.py"            # Find Python files in current directory
find /home -user username              # Find files by user
grep "pattern" file.txt                # Search for pattern in file
grep -r "pattern" directory/           # Recursive search in directory
grep -i "pattern" file.txt             # Case-insensitive search
```

### System Operations
```bash
# Process Management
sudo                                   # Executes command with root privileges, needs password
sudo apt update                        # Updates the list of available packages from repositories
sudo apt upgrade                       # Upgrades all installed packages to their latest versions
sudo apt install <package_name>        # Installs new software packages.
sudo apt remove <package_name>         # Removes installed software packages.
```

## Environment Variables

### What are Environment Variables?
Environment variables are dynamic values that affect how programs and processes behave on your system. They store paths, configuration settings. 

### Common Environment Variables
```bash
# View Environment Variables
env                                    # Show all environment variables
printenv                               # Alternative to env
echo $HOME                             # Show specific variable
echo $PATH                             # Show PATH variable
echo $USER                             # Current username
echo $SHELL                            # Current shell

# Important Variables for Robotics:
echo $HOME                             # User home directory
echo $PATH                             # Executable search paths
echo $LD_LIBRARY_PATH                  # Library search paths  
echo $PYTHONPATH                       # Python module search paths
echo $ROS_PACKAGE_PATH                 # ROS package locations
echo $CMAKE_PREFIX_PATH                # CMake search paths
```

### Setting Environment Variables
```bash
# Temporary (current session only)
export ROBOT_NAME="my_robot"

# Permanent (add to ~/.bashrc)
echo 'export ROBOT_NAME="my_robot"' >> ~/.bashrc
source ~/.bashrc                       # Reload configuration

# Common robotics environment setup
export ROS_DOMAIN_ID=42               # ROS2 domain
export GAZEBO_MODEL_PATH=$HOME/models:$GAZEBO_MODEL_PATH
export PYTHONPATH=$HOME/my_packages:$PYTHONPATH
```

### PATH Variable Management
```bash
# Add directory to PATH
export PATH=$PATH:/home/user/bin       # Append to end
export PATH=/home/user/bin:$PATH       # Prepend to beginning

# Example: Adding ROS to PATH
export PATH=/opt/ros/humble/bin:$PATH
```

---

# Robot Operating System (ROS2)

## What is ROS?

ROS (Robot Operating System) is not actually an operating system, but a **middleware framework** that provides:
- Communication between different parts of a robot system
- Hardware abstraction layer
- Package management system  
- Tools for building, debugging, and visualizing robotic applications

![video](./IntroROS.gif)


### ROS vs ROS2
| Feature | ROS (ROS1) | ROS2 |
|---------|------------|------|
| **Communication** | Custom TCP/UDP | DDS (Data Distribution Service) |
| **Real-time** | Limited support | Built-in real-time capabilities |
| **Security** | Basic | Built-in security features |
| **Multi-robot** | Complex setup | Native support |
| **Platforms** | Primarily Linux | Linux, Windows, macOS |
| **Python** | Python 2/3 | Python 3+ |
| **Lifecycle** | Basic | Advanced node lifecycle management |

## ROS2 Core Concepts

### 1. Nodes
**Nodes** are individual processes that perform specific tasks.

```bash
# List running nodes
ros2 node list

# Get information about a node
ros2 node info /node_name

# Run a node
ros2 run package_name executable_name
```

**Example Python Node:**
```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class MinimalPublisher(Node):
    def __init__(self):
        super().__init__('minimal_publisher')
        self.publisher = self.create_publisher(String, 'topic', 10)
        self.timer = self.create_timer(0.5, self.timer_callback)

    def timer_callback(self):
        msg = String()
        msg.data = 'Hello World'
        self.publisher.publish(msg)
        self.get_logger().info(f'Publishing: {msg.data}')

def main():
    rclpy.init()
    node = MinimalPublisher()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()
```

### 2. Topics
**Topics** are named channels for asynchronous message passing.

```bash
# List active topics
ros2 topic list

# Get topic information
ros2 topic info /topic_name

# Monitor topic messages
ros2 topic echo /topic_name

# Publish to a topic
ros2 topic pub /topic_name std_msgs/msg/String "data: 'Hello ROS2'"

# Get topic frequency
ros2 topic hz /topic_name
```

### 3. Services
**Services** are synchronous request-response communication.

```bash
# List available services
ros2 service list

# Call a service
ros2 service call /service_name service_type "request_data"

# Get service type
ros2 service type /service_name
```

**Example Service Client:**
```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts

class ServiceClient(Node):
    def __init__(self):
        super().__init__('service_client')
        self.client = self.create_client(AddTwoInts, 'add_two_ints')
        
    def send_request(self, a, b):
        request = AddTwoInts.Request()
        request.a = a
        request.b = b
        future = self.client.call_async(request)
        return future
```

### 4. Actions
**Actions** are for long-running tasks with feedback and cancellation.

```bash
# List available actions
ros2 action list

# Send action goal
ros2 action send_goal /action_name action_type "goal_data"

# Monitor action server
ros2 action info /action_name
```

### 5. Parameters
**Parameters** are configuration values that can be changed at runtime.

```bash
# List parameters
ros2 param list

# Get parameter value
ros2 param get /node_name parameter_name

# Set parameter value
ros2 param set /node_name parameter_name value

# Load parameters from file
ros2 param load /node_name parameter_file.yaml
```

### 6. Launch Files
**Launch files** start multiple nodes and configure the system.

```python
# launch/robot_launch.py
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_package',
            executable='publisher_node',
            name='publisher'
        ),
        Node(
            package='my_package', 
            executable='subscriber_node',
            name='subscriber'
        )
    ])
```

```bash
# Run launch file
ros2 launch package_name launch_file.py
```

## ROS2 Installation

### Ubuntu 22.04 (Humble)
```bash
# Set locale
sudo apt update && sudo apt install locales
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8

# Add ROS2 repository
sudo apt install software-properties-common
sudo add-apt-repository universe
sudo apt update && sudo apt install curl gnupg lsb-release
sudo curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(source /etc/os-release && echo $UBUNTU_CODENAME) main" | sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null

# Install ROS2
sudo apt update
sudo apt upgrade
sudo apt install ros-humble-desktop python3-argcomplete

# Install additional tools
sudo apt install python3-colcon-common-extensions
sudo apt install python3-rosdep2
sudo rosdep init
rosdep update
```

### Environment Setup
```bash
# Add to ~/.bashrc
echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc
echo "source /usr/share/colcon_argcomplete/hook/colcon-argcomplete.bash" >> ~/.bashrc
source ~/.bashrc

# Verify installation
ros2 --help
```

## Building a ROS2 Application: A Typical Workflow

Here’s a standard workflow for creating a new ROS2 application from scratch.

### 1. Create a Workspace and Package
First, create a directory for your project (a "workspace") and a source folder within it.

```bash
# Create a workspace directory
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws/src

# Create a new Python package
ros2 pkg create --build-type ament_python my_robot_pkg --dependencies rclpy std_msgs
```
This creates a new package named `my_robot_pkg` with the necessary boilerplate files.

### 2. Build the Empty Package
It's good practice to build your workspace after creating a new package to ensure everything is set up correctly.

```bash
# Navigate to the root of your workspace
cd ~/ros2_ws

# Build the workspace
colcon build
```
This command compiles all packages in the `src` directory and generates `build`, `install`, and `log` directories.

### 3. Write Publisher and Subscriber Nodes
Now, let's add some code. We'll create a simple publisher that sends out a counter and a subscriber that reads it.

Create a new file `my_robot_pkg/my_robot_pkg/publisher_node.py`:
```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class CounterPublisher(Node):
    def __init__(self):
        super().__init__('counter_publisher')
        self.publisher_ = self.create_publisher(String, 'counter', 10)
        self.timer = self.create_timer(1.0, self.timer_callback)
        self.count = 0

    def timer_callback(self):
        msg = String()
        msg.data = f'Count: {self.count}'
        self.publisher_.publish(msg)
        self.get_logger().info(f'Publishing: "{msg.data}"')
        self.count += 1

def main(args=None):
    rclpy.init(args=args)
    node = CounterPublisher()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

Create another file `my_robot_pkg/my_robot_pkg/subscriber_node.py`:
```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class CounterSubscriber(Node):
    def __init__(self):
        super().__init__('counter_subscriber')
        self.subscription = self.create_subscription(
            String,
            'counter',
            self.listener_callback,
            10)

    def listener_callback(self, msg):
        self.get_logger().info(f'I heard: "{msg.data}"')

def main(args=None):
    rclpy.init(args=args)
    node = CounterSubscriber()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

Next, you need to make these nodes executable by adding them to `setup.py` as entry points.

Open `my_robot_pkg/setup.py` and add the `entry_points`:
```python
# ... existing code ...
setup(
    # ... existing metadata ...
    entry_points={
        'console_scripts': [
            'publisher = my_robot_pkg.publisher_node:main',
            'subscriber = my_robot_pkg.subscriber_node:main',
        ],
    },
)
```

### 4. Build the Workspace Again
Now that you've added new source files and updated the setup, rebuild your workspace.

```bash
cd ~/ros2_ws
colcon build
```

### 5. Run Your Nodes
Before running your nodes, you need to source your workspace's setup file. This makes your new executables available to ROS2.

```bash
# Source the setup file
source ~/ros2_ws/install/setup.bash

# In one terminal, run the publisher
ros2 run my_robot_pkg publisher

# In another terminal, run the subscriber
ros2 run my_robot_pkg subscriber
```
You should see the publisher counting up and the subscriber printing the messages it receives.

### 6. Create a Launch File
Running nodes one by one is tedious. A launch file automates this process.

Create a `launch` directory and a new launch file `my_robot_pkg/launch/counter.launch.py`:
```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_robot_pkg',
            executable='publisher',
            name='counter_publisher'
        ),
        Node(
            package='my_robot_pkg',
            executable='subscriber',
            name='counter_subscriber'
        ),
    ])
```
You also need to tell the build system where to find the launch file. Update `setup.py` again:
```python
import os
from glob import glob
# ...
setup(
    # ...
    data_files=[
        # ...
        (os.path.join('share', package_name, 'launch'), glob('launch/*.launch.py'))
    ],
    # ...
)
```
Rebuild one last time with `colcon build`.

### 7. Run with a Launch File
Now you can start both nodes with a single command:
```bash
# Make sure you have sourced your workspace
source ~/ros2_ws/install/setup.bash

# Run the launch file
ros2 launch my_robot_pkg counter.launch.py
```
This completes the basic development cycle: create, write code, build, run, and automate.

## Built-in ROS2 Examples

ROS2 comes with several built-in examples to help you get started.

### Example 1: Simple Talker/Listener (Pub/Sub)
This is the classic "hello world" of ROS. One node (talker) publishes messages, and another (listener) subscribes to them.

```bash
# In one terminal, run the talker (C++)
ros2 run demo_nodes_cpp talker

# In another terminal, run the listener (C++)
ros2 run demo_nodes_cpp listener

# You can also try the Python versions
ros2 run demo_nodes_py talker
ros2 run demo_nodes_py listener
```
You can use `ros2 topic list` to see the `/chatter` topic and `ros2 topic echo /chatter` to inspect the messages.

### Example 2: Turtlesim
Turtlesim is a lightweight simulator for learning about ROS2 concepts like topics, services, and actions.

1.  **Start the simulator:**
    ```bash
    ros2 run turtlesim turtlesim_node
    ```
    A window will appear with a turtle in the center.

2.  **Control the turtle:**
    Open a new terminal and run the keyboard controller node:
    ```bash
    ros2 run turtlesim turtle_teleop_key
    ```
    Use the arrow keys in this terminal to move the turtle around.

3.  **Inspect the system:**
    -   **Nodes:** `ros2 node list` will show `/turtlesim` and `/teleop_turtle`.
    -   **Topics:** `ros2 topic list` will show `/turtle1/cmd_vel` (for movement commands) and `/turtle1/pose` (for the turtle's position).
    -   **Services:** `ros2 service list` will show services like `/spawn` (to create a new turtle) and `/set_pen` (to change the pen color).

4.  **Use a service to spawn a new turtle:**
    ```bash
    ros2 service call /spawn turtlesim/srv/Spawn "{'x': 2.0, 'y': 2.0, 'theta': 0.0, 'name': 'turtle2'}"
    ```
    A new turtle named `turtle2` will appear at the specified coordinates.

## ROS2 Package Management

### Creating a Package
```bash
# Create workspace
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws/src

# Create Python package
ros2 pkg create --build-type ament_python my_robot_pkg --dependencies rclpy std_msgs

# Create C++ package  
ros2 pkg create --build-type ament_cmake my_cpp_pkg --dependencies rclcpp std_msgs

# Build workspace
cd ~/ros2_ws
colcon build

# Source workspace
source install/setup.bash
```

## Building a ROS2 Application: A Typical Workflow

Here’s a standard workflow for creating a new ROS2 application from scratch.

### 1. Create a Workspace and Package
First, create a directory for your project (a "workspace") and a source folder within it.

```bash
# Create a workspace directory
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws/src

# Create a new Python package
ros2 pkg create --build-type ament_python my_robot_pkg --dependencies rclpy std_msgs
```
This creates a new package named `my_robot_pkg` with the necessary boilerplate files.

### 2. Build the Empty Package
It's good practice to build your workspace after creating a new package to ensure everything is set up correctly.

```bash
# Navigate to the root of your workspace
cd ~/ros2_ws

# Build the workspace
colcon build
```
This command compiles all packages in the `src` directory and generates `build`, `install`, and `log` directories.

### 3. Write Publisher and Subscriber Nodes
Now, let's add some code. We'll create a simple publisher that sends out a counter and a subscriber that reads it.

Create a new file `my_robot_pkg/my_robot_pkg/publisher_node.py`:
```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class CounterPublisher(Node):
    def __init__(self):
        super().__init__('counter_publisher')
        self.publisher_ = self.create_publisher(String, 'counter', 10)
        self.timer = self.create_timer(1.0, self.timer_callback)
        self.count = 0

    def timer_callback(self):
        msg = String()
        msg.data = f'Count: {self.count}'
        self.publisher_.publish(msg)
        self.get_logger().info(f'Publishing: "{msg.data}"')
        self.count += 1

def main(args=None):
    rclpy.init(args=args)
    node = CounterPublisher()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

Create another file `my_robot_pkg/my_robot_pkg/subscriber_node.py`:
```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class CounterSubscriber(Node):
    def __init__(self):
        super().__init__('counter_subscriber')
        self.subscription = self.create_subscription(
            String,
            'counter',
            self.listener_callback,
            10)

    def listener_callback(self, msg):
        self.get_logger().info(f'I heard: "{msg.data}"')

def main(args=None):
    rclpy.init(args=args)
    node = CounterSubscriber()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()

if __name__ == '__main__':
    main()
```

Next, you need to make these nodes executable by adding them to `setup.py` as entry points.

Open `my_robot_pkg/setup.py` and add the `entry_points`:
```python
# ... existing code ...
setup(
    # ... existing metadata ...
    entry_points={
        'console_scripts': [
            'publisher = my_robot_pkg.publisher_node:main',
            'subscriber = my_robot_pkg.subscriber_node:main',
        ],
    },
)
```

### 4. Build the Workspace Again
Now that you've added new source files and updated the setup, rebuild your workspace.

```bash
cd ~/ros2_ws
colcon build
```

### 5. Run Your Nodes
Before running your nodes, you need to source your workspace's setup file. This makes your new executables available to ROS2.

```bash
# Source the setup file
source ~/ros2_ws/install/setup.bash

# In one terminal, run the publisher
ros2 run my_robot_pkg publisher

# In another terminal, run the subscriber
ros2 run my_robot_pkg subscriber
```
You should see the publisher counting up and the subscriber printing the messages it receives.

### 6. Create a Launch File
Running nodes one by one is tedious. A launch file automates this process.

Create a `launch` directory and a new launch file `my_robot_pkg/launch/counter.launch.py`:
```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_robot_pkg',
            executable='publisher',
            name='counter_publisher'
        ),
        Node(
            package='my_robot_pkg',
            executable='subscriber',
            name='counter_subscriber'
        ),
    ])
```
You also need to tell the build system where to find the launch file. Update `setup.py` again:
```python
import os
from glob import glob
# ...
setup(
    # ...
    data_files=[
        # ...
        (os.path.join('share', package_name, 'launch'), glob('launch/*.launch.py'))
    ],
    # ...
)
```
Rebuild one last time with `colcon build`.

### 7. Run with a Launch File
Now you can start both nodes with a single command:
```bash
# Make sure you have sourced your workspace
source ~/ros2_ws/install/setup.bash

# Run the launch file
ros2 launch my_robot_pkg counter.launch.py
```
This completes the basic development cycle: create, write code, build, run, and automate.

## Built-in ROS2 Examples

ROS2 comes with several built-in examples to help you get started.

### Example 1: Simple Talker/Listener (Pub/Sub)
This is the classic "hello world" of ROS. One node (talker) publishes messages, and another (listener) subscribes to them.

```bash
# In one terminal, run the talker (C++)
ros2 run demo_nodes_cpp talker

# In another terminal, run the listener (C++)
ros2 run demo_nodes_cpp listener

# You can also try the Python versions
ros2 run demo_nodes_py talker
ros2 run demo_nodes_py listener
```
You can use `ros2 topic list` to see the `/chatter` topic and `ros2 topic echo /chatter` to inspect the messages.

### Example 2: Turtlesim
Turtlesim is a lightweight simulator for learning about ROS2 concepts like topics, services, and actions.

1.  **Start the simulator:**
    ```bash
    ros2 run turtlesim turtlesim_node
    ```
    A window will appear with a turtle in the center.

2.  **Control the turtle:**
    Open a new terminal and run the keyboard controller node:
    ```bash
    ros2 run turtlesim turtle_teleop_key
    ```
    Use the arrow keys in this terminal to move the turtle around.

3.  **Inspect the system:**
    -   **Nodes:** `ros2 node list` will show `/turtlesim` and `/teleop_turtle`.
    -   **Topics:** `ros2 topic list` will show `/turtle1/cmd_vel` (for movement commands) and `/turtle1/pose` (for the turtle's position).
    -   **Services:** `ros2 service list` will show services like `/spawn` (to create a new turtle) and `/set_pen` (to change the pen color).

4.  **Use a service to spawn a new turtle:**
    ```bash
    ros2 service call /spawn turtlesim/srv/Spawn "{'x': 2.0, 'y': 2.0, 'theta': 0.0, 'name': 'turtle2'}"
    ```
    A new turtle named `turtle2` will appear at the specified coordinates.

## ROS2 Package Management

### Creating a Package
```bash
# Create workspace
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws/src

# Create Python package
ros2 pkg create --build-type ament_python my_robot_pkg --dependencies rclpy std_msgs

# Create C++ package  
ros2 pkg create --build-type ament_cmake my_cpp_pkg --dependencies rclcpp std_msgs

# Build workspace
cd ~/ros2_ws
colcon build

# Source workspace
source install/setup.bash
```

### Package Structure
```
my_robot_pkg/
├── package.xml          # Package metadata
├── setup.py            # Python package setup
├── setup.cfg           # Package configuration
├── my_robot_pkg/       # Python package directory
│   ├── __init__.py
│   └── my_node.py      # Node implementation
├── resource/           # Package marker
├── test/              # Tests
├── launch/            # Launch files
├── config/            # Configuration files
└── msg/               # Custom messages
```

## Common ROS2 Tools and Commands

### Workspace Management
```bash
# Build specific packages
colcon build --packages-select my_package

# Build with verbose output
colcon build --event-handlers console_direct+

# Clean build
rm -rf build/ install/ log/
colcon build

# Test packages
colcon test
colcon test-result --all
```

### Debugging and Introspection
```bash
# Node graph visualization
ros2 run rqt_graph rqt_graph

# Topic plotting
ros2 run rqt_plot rqt_plot

# Service caller GUI
ros2 run rqt_service_caller rqt_service_caller

# Parameter editor
ros2 run rqt_reconfigure rqt_reconfigure

# Console output
ros2 run rqt_console rqt_console

# Robot state publisher
ros2 launch robot_state_publisher view_robot.launch.py model:=robot.urdf
```

### Data Recording and Playback
```bash
# Record topics to bag file
ros2 bag record -o my_bag /topic1 /topic2

# Record all topics
ros2 bag record -a

# Play back bag file
ros2 bag play my_bag

# Get bag info
ros2 bag info my_bag
```

## Practical Robotics Examples

### Example 1: Simple Publisher/Subscriber
```python
# publisher.py
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
import numpy as np

class LaserPublisher(Node):
    def __init__(self):
        super().__init__('laser_publisher')
        self.publisher = self.create_publisher(LaserScan, 'scan', 10)
        self.timer = self.create_timer(0.1, self.publish_scan)
        
    def publish_scan(self):
        scan = LaserScan()
        scan.header.stamp = self.get_clock().now().to_msg()
        scan.header.frame_id = 'laser_frame'
        scan.angle_min = -3.14
        scan.angle_max = 3.14
        scan.angle_increment = 0.01
        scan.range_min = 0.1
        scan.range_max = 10.0
        scan.ranges = np.random.uniform(0.5, 5.0, 628).tolist()
        
        self.publisher.publish(scan)
```

### Example 2: Robot Controller
```python
# robot_controller.py
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import Twist
from sensor_msgs.msg import LaserScan

class ObstacleAvoidance(Node):
    def __init__(self):
        super().__init__('obstacle_avoidance')
        
        # Publishers and subscribers
        self.cmd_pub = self.create_publisher(Twist, 'cmd_vel', 10)
        self.scan_sub = self.create_subscription(
            LaserScan, 'scan', self.scan_callback, 10)
        
        self.min_distance = 0.5
        
    def scan_callback(self, msg):
        # Find minimum distance in front
        front_ranges = msg.ranges[len(msg.ranges)//4:3*len(msg.ranges)//4]
        min_dist = min(front_ranges)
        
        # Create velocity command
        twist = Twist()
        
        if min_dist > self.min_distance:
            # Move forward
            twist.linear.x = 0.2
            twist.angular.z = 0.0
        else:
            # Turn to avoid obstacle
            twist.linear.x = 0.0
            twist.angular.z = 0.5
            
        self.cmd_pub.publish(twist)
```

### Example 3: Parameter-based Configuration
```python
# configurable_node.py
import rclpy
from rclpy.node import Node
from rclpy.parameter import Parameter

class ConfigurableNode(Node):
    def __init__(self):
        super().__init__('configurable_node')
        
        # Declare parameters
        self.declare_parameter('max_speed', 1.0)
        self.declare_parameter('robot_name', 'default_robot')
        self.declare_parameter('enable_safety', True)
        
        # Use parameters
        self.max_speed = self.get_parameter('max_speed').value
        self.robot_name = self.get_parameter('robot_name').value
        self.safety_enabled = self.get_parameter('enable_safety').value
        
        self.get_logger().info(f'Robot {self.robot_name} initialized')
        self.get_logger().info(f'Max speed: {self.max_speed}')
        self.get_logger().info(f'Safety enabled: {self.safety_enabled}')
        
        # Parameter change callback
        self.add_on_set_parameters_callback(self.parameter_callback)
        
    def parameter_callback(self, params):
        for param in params:
            if param.name == 'max_speed':
                self.max_speed = param.value
                self.get_logger().info(f'Max speed updated to: {self.max_speed}')
        return rclpy.parameter.SetParametersResult(successful=True)
```

## Best Practices for ROS2 Development

### 1. Code Organization
- Use meaningful node and topic names
- Follow ROS2 naming conventions (snake_case for topics, CamelCase for services)
- Organize code into logical packages
- Use launch files for complex system startup

### 2. Error Handling
```python
try:
    rclpy.init()
    node = MyNode()
    rclpy.spin(node)
except KeyboardInterrupt:
    pass
except Exception as e:
    print(f'Error: {e}')
finally:
    if rclpy.ok():
        node.destroy_node()
        rclpy.shutdown()
```

### 3. Logging
```python
# Use appropriate log levels
self.get_logger().debug('Debug information')
self.get_logger().info('General information')
self.get_logger().warn('Warning message')
self.get_logger().error('Error occurred')
self.get_logger().fatal('Fatal error')
```

### 4. Quality of Service (QoS)
```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy

# Configure QoS for different use cases
sensor_qos = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,
    durability=DurabilityPolicy.VOLATILE,
    depth=1
)

reliable_qos = QoSProfile(
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
    depth=10
)

self.publisher = self.create_publisher(String, 'topic', sensor_qos)
```

### 5. Testing
```python
import unittest
from rclpy.node import Node
import rclpy

class TestMyNode(unittest.TestCase):
    def setUp(self):
        rclpy.init()
        self.node = MyNode()
        
    def tearDown(self):
        self.node.destroy_node()
        rclpy.shutdown()
        
    def test_functionality(self):
        # Test your node functionality
        pass
```

## Common Troubleshooting

### Environment Issues
```bash
# Check ROS2 environment
env | grep ROS

# Verify installation
ros2 doctor

# Check for missing dependencies
rosdep check --from-paths src --ignore-src --rosdistro humble
```

### Build Issues
```bash
# Clean build
rm -rf build/ install/ log/
colcon build

# Verbose build output
colcon build --event-handlers console_direct+

# Build specific packages
colcon build --packages-select my_package
```

### Runtime Issues
```bash
# Check running nodes
ros2 node list

# Monitor system resources
top
htop

# Check network connectivity
ros2 doctor --report
```

This comprehensive guide covers the fundamentals of both Linux and ROS2 for robotics development. Practice these commands and concepts to build a strong foundation for robotics programming!

---
