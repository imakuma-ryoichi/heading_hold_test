cmake_minimum_required(VERSION 3.8)
project(heading_hold)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# Dependencies
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(std_msgs REQUIRED)
find_package(yaml-cpp REQUIRED)

install(
  DIRECTORY launch
  DESTINATION share/${PROJECT_NAME}
)
# -------------------------
# bno055_node
# -------------------------
add_executable(bno055_node
  src/bno055/bno055.cpp
  src/bno055/bno055_config.cpp
  src/bno055/imu_node.cpp
)

target_include_directories(bno055_node PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>
)

target_link_libraries(bno055_node
  yaml-cpp
)

ament_target_dependencies(
  bno055_node
  rclcpp
  std_msgs
  geometry_msgs
)

# -------------------------
# heading_hold_node
# -------------------------
add_executable(heading_hold_node
  src/heading_hold/heading_hold_node.cpp
)

target_include_directories(heading_hold_node PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include/${PROJECT_NAME}>
)

target_compile_features(heading_hold_node PUBLIC c_std_99 cxx_std_17)

ament_target_dependencies(
  heading_hold_node
  rclcpp
  std_msgs
  geometry_msgs
)

# -------------------------
# Install
# -------------------------
install(TARGETS
  bno055_node
  heading_hold_node
  DESTINATION lib/${PROJECT_NAME}
)

install(DIRECTORY config
  DESTINATION share/${PROJECT_NAME}
)

# -------------------------
# Test
# -------------------------
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  set(ament_cmake_copyright_FOUND TRUE)
  set(ament_cmake_cpplint_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
