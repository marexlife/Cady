#include "Session.hpp"
#include "SDL.h"
#include <format>
#include <stdexcept>

void Session::startup() {
  if (const int err = SDL_Init(SDL_INIT_EVERYTHING); err != 0) [[unlikely]] {
    throw std::runtime_error(
        std::format("SDL failed to init with error code: {}", err));
  }
}

void Session::quit() { SDL_Quit(); }
