# Description of the letters in the plugin table below (one letter per plugin and platform):
#
# X (Off):     The plugin is currently not supported on this platform, either because required
#              resources are not available or because it has not been tested and approved yet.
# D (Default): Tested and approved. The plugin can be built without additional 3rd party
#              resources or with those provided via itomProject/external. Default plugins are
#              part of the installer and shipped with every itom distribution.
# S (Setup):   Tested and approved, but the plugin needs additional resources that are not
#              provided by the itom project, usually because of conflicting licenses. Setup
#              plugins are part of the installer and shipped. Their usage usually requires
#              additional resources, as described in the respective plugin documentation.
# T (Test):    The plugin is currently in the process of being tested and approved. It is not
#              yet part of the installer and the shipment process.
#
# The CMake option PLUGIN_BUILD_OPTION selects which plugins are enabled:
# default = D, setup = D and S, test = D, S and T.
macro(itom_plugin_option PLUGIN_ID)

    set(PLUGINS_LIST    # Legend: X = OFF, D = Default, S = Setup, T = Test
    "+-------------------------------+-----------------------------------+"
    "| **Plugin**                    |  Win  | macOS | Ubu2404 | Rasbian |"
    "+===============================+===================================+"
    "| PLUGIN_DslrRemote             |   T   |   T   |    X    |    X    |"
    "+-------------------------------+-----------------------------------+"
    "| PLUGIN_PCOSensicam            |   T   |   X   |    X    |    X    |"
    "+-------------------------------+-----------------------------------+"
    "| PLUGIN_QCam                   |   T   |   X   |    X    |    X    |"
    "+-------------------------------+-----------------------------------+"
    "| PLUGIN_USBMotion3XIII         |   T   |   X   |    X    |    X    |"
)

    set(PATTERN "${PLUGIN_ID}.*$")

    # get column index
    if(WIN32)
        set(INDEX 1)
    elseif(APPLE)
        set(INDEX 2)
    elseif(EXISTS "/etc/rpi-issue") # Raspberry Pi OS
        set(INDEX 4)
    else() # Ubuntu and other Linux distributions
        set(INDEX 3)
    endif(WIN32)

    foreach(PLUGIN_ROW ${PLUGINS_LIST})
        # get row
        string(REGEX MATCH ${PATTERN} MATCHSTRING ${PLUGIN_ROW})
        if(MATCHSTRING)

            string(REPLACE "|" ";" SPLIT_LIST "${MATCHSTRING}")
            list(GET SPLIT_LIST ${INDEX} ELEMENT)
            string(STRIP "${ELEMENT}" VALUE)

            # case DEFAULT
            if(PLUGIN_BUILD_OPTION STREQUAL "default" AND VALUE STREQUAL "D")
                option(${PLUGIN_ID} "Build with this plugin." ON)
            # case SETUP
            elseif(PLUGIN_BUILD_OPTION STREQUAL "setup" AND (VALUE STREQUAL "D" OR VALUE STREQUAL "S"))
                option(${PLUGIN_ID} "Build with this plugin." ON)
                SET(${PLUGIN_ID} ON CACHE BOOL "Build with this plugin." FORCE)
            # case TEST
            elseif(PLUGIN_BUILD_OPTION STREQUAL "test" AND (VALUE STREQUAL "D" OR VALUE STREQUAL "S" OR VALUE STREQUAL "T"))
                option(${PLUGIN_ID} "Build with this plugin." ON)
                SET(${PLUGIN_ID} ON CACHE BOOL "Build with this plugin." FORCE)
            else()
                option(${PLUGIN_ID} "Build with this plugin." OFF)
            endif()
        endif(MATCHSTRING)
    endforeach()
endmacro()