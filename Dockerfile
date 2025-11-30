FROM ros:humble-ros-base

# Gerekli paketleri kur
RUN apt-get update && apt-get install -y \
    python3-colcon-common-extensions \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /ws

# Dosyaları kopyala
COPY src/ /ws/src/
COPY launch/ /ws/launch/
COPY entrypoint.sh /entrypoint.sh

# Scriptlere çalışma izni ver (Bu adım kritik!)
RUN chmod +x /entrypoint.sh
RUN chmod +x /ws/src/sensor_publisher_pkg/sensor_publisher_pkg/*.py
RUN chmod +x /ws/src/data_processor_pkg/data_processor_pkg/*.py
# Command server scripti scripts klasorunde oldugu icin ona da izin verelim
RUN chmod +x /ws/src/command_server_pkg/scripts/*.py

# Build işlemi (symlink-install ekledik, bu path sorunlarını çözer)
RUN . /opt/ros/humble/setup.sh && colcon build --symlink-install

ENTRYPOINT ["/entrypoint.sh"]
