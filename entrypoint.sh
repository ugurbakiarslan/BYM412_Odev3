#!/bin/bash
set -e

source /opt/ros/humble/setup.bash
if [ -f /ws/install/setup.bash ]; then
  source /ws/install/setup.bash
fi

# Launch dosyasını çalıştırmak için
# Eğer argüman verilmemişse launch'ı çalıştır
if [ "$#" -eq 0 ]; then
    # Dosya yolunu tam veriyoruz
    ros2 launch /ws/launch/my_project.launch.py
else
    exec "$@"
fi
