rebuild: clean buil

.PHONY: build launch clean rebuild

PKG := heading_hold
LAUNCH := heading_hold.launch.py

JOBS ?= 4
ROS_SETUP ?= /opt/ros/humble/setup.bash

build:
	colcon build --symlink-install --parallel-workers $(JOBS)

launch:
	bash -c "source $(ROS_SETUP) && source install/setup.bash && ros2 launch $(PKG) $(LAUNCH)"

clean:
	rm -rf build install log

rebuild: clean build
