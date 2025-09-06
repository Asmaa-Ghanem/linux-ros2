FROM osrf/ros:humble-desktop-full

# Install desktop + VNC + noVNC
RUN apt-get update && apt-get install -y \
    xfce4 xfce4-terminal \
    tigervnc-standalone-server tigervnc-common \
    novnc websockify \
    x11-xserver-utils mesa-utils \
    && rm -rf /var/lib/apt/lists/*

# Create VNC startup script
RUN echo '#!/bin/bash\n\
export DISPLAY=:1\n\
vncserver :1 -geometry 1280x800 -depth 24 -SecurityTypes None\n\
websockify --web=/usr/share/novnc/ 8080 localhost:5901\n' \
> /start.sh && chmod +x /start.sh

CMD ["/start.sh"]
