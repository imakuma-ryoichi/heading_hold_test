.PHONY: build launch clean rebuild

PKG := heading_hold
LAUNCH := heading_hold.launch.py

JOBS ?= 4

build:
	colcon build --symlink-install --parallel-workers $(JOBS)

launch:
	bash -c "source /opt/ros/humble/setup.bash && source install/setup.bash && ros2 launch $(PKG) $(LAUNCH)"

clean:
	rm -rf build install log

rebuild: clean build
