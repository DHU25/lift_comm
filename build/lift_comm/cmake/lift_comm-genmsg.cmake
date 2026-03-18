# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "lift_comm: 0 messages, 5 services")

set(MSG_I_FLAGS "-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(lift_comm_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv" NAME_WE)
add_custom_target(_lift_comm_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "lift_comm" "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv" ""
)

get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv" NAME_WE)
add_custom_target(_lift_comm_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "lift_comm" "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv" ""
)

get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv" NAME_WE)
add_custom_target(_lift_comm_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "lift_comm" "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv" ""
)

get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv" NAME_WE)
add_custom_target(_lift_comm_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "lift_comm" "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv" ""
)

get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv" NAME_WE)
add_custom_target(_lift_comm_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "lift_comm" "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv" ""
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages

### Generating Services
_generate_srv_cpp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm
)
_generate_srv_cpp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm
)
_generate_srv_cpp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm
)
_generate_srv_cpp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm
)
_generate_srv_cpp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm
)

### Generating Module File
_generate_module_cpp(lift_comm
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(lift_comm_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(lift_comm_generate_messages lift_comm_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_cpp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_cpp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_cpp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_cpp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_cpp _lift_comm_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(lift_comm_gencpp)
add_dependencies(lift_comm_gencpp lift_comm_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS lift_comm_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages

### Generating Services
_generate_srv_eus(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm
)
_generate_srv_eus(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm
)
_generate_srv_eus(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm
)
_generate_srv_eus(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm
)
_generate_srv_eus(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm
)

### Generating Module File
_generate_module_eus(lift_comm
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(lift_comm_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(lift_comm_generate_messages lift_comm_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_eus _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_eus _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_eus _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_eus _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_eus _lift_comm_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(lift_comm_geneus)
add_dependencies(lift_comm_geneus lift_comm_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS lift_comm_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages

### Generating Services
_generate_srv_lisp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm
)
_generate_srv_lisp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm
)
_generate_srv_lisp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm
)
_generate_srv_lisp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm
)
_generate_srv_lisp(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm
)

### Generating Module File
_generate_module_lisp(lift_comm
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(lift_comm_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(lift_comm_generate_messages lift_comm_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_lisp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_lisp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_lisp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_lisp _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_lisp _lift_comm_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(lift_comm_genlisp)
add_dependencies(lift_comm_genlisp lift_comm_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS lift_comm_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages

### Generating Services
_generate_srv_nodejs(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm
)
_generate_srv_nodejs(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm
)
_generate_srv_nodejs(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm
)
_generate_srv_nodejs(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm
)
_generate_srv_nodejs(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm
)

### Generating Module File
_generate_module_nodejs(lift_comm
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(lift_comm_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(lift_comm_generate_messages lift_comm_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_nodejs _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_nodejs _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_nodejs _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_nodejs _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_nodejs _lift_comm_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(lift_comm_gennodejs)
add_dependencies(lift_comm_gennodejs lift_comm_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS lift_comm_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages

### Generating Services
_generate_srv_py(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm
)
_generate_srv_py(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm
)
_generate_srv_py(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm
)
_generate_srv_py(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm
)
_generate_srv_py(lift_comm
  "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm
)

### Generating Module File
_generate_module_py(lift_comm
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(lift_comm_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(lift_comm_generate_messages lift_comm_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftCall.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_py _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEnterPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_py _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftEntered.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_py _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftExitPermission.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_py _lift_comm_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/hwm/Document/lift_comm/src/lift_comm/srv/LiftLeft.srv" NAME_WE)
add_dependencies(lift_comm_generate_messages_py _lift_comm_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(lift_comm_genpy)
add_dependencies(lift_comm_genpy lift_comm_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS lift_comm_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/lift_comm
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(lift_comm_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/lift_comm
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(lift_comm_generate_messages_eus std_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/lift_comm
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(lift_comm_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/lift_comm
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(lift_comm_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/lift_comm
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(lift_comm_generate_messages_py std_msgs_generate_messages_py)
endif()
