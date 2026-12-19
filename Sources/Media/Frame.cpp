#include "Frame.hpp"
#include "SDL_video.h"
#include <stdexcept>

Frame::Frame(const char *title)
    : window(SDL_CreateWindow(title, SDL_WINDOWPOS_CENTERED,
                              SDL_WINDOWPOS_CENTERED, 1500, 900,
                              SDL_WINDOW_RESIZABLE | SDL_WINDOW_MAXIMIZED)) {
  if (!window) [[unlikely]] {
    throw std::runtime_error("window could not be created");
  }

  SDL_ShowWindow(window);
}

Frame::~Frame() { SDL_DestroyWindow(window); }
