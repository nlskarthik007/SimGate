.PHONY: build shell compile sim down eval demo

build:
	docker compose build

shell:
	docker compose run --rm sim bash

compile:
	docker compose run --rm sim bash -c "source /opt/ros/humble/setup.bash && colcon build --symlink-install"

sim:
	docker compose up -d sim

down:
	docker compose down

eval:
	@echo "TODO: run scenario evaluation suite and generate scorecard"

demo: build compile
	@echo "SimGate environment ready — ROS 2 Humble, Nav2, robot_localization, Gazebo OK."
