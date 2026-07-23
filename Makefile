.PHONY: build launch clean rebuild

PKG := heading_hold
LAUNCH := heading_hold.launch.py

JOBS := $(shell nproc)

BUILD_CMD := colcon build --symlink-install --parallel-workers $(JOBS)

build:
	$(BUILD_CMD)

launch: build
	bash -c "source install/setup.bash && ros2 launch $(PKG) $(LAUNCH)"

clean:
	rm -rf build install log

rebuild:
	$(MAKE) clean
	$(MAKE) build
