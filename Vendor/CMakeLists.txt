cmake_minimum_required(VERSION 3.30)

include(FetchContent)

FetchContent_Declare(SDL
    GIT_REPOSITORY https://github.com/libsdl-org/SDL.git
    GIT_TAG SDL2
)

FetchContent_MakeAvailable(SDL)
