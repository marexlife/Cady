#include "Event.hpp"
#include "EventType.hpp"
#include "SDL_events.h"

static EventKind toEventType(SDL_Event &event);

EventKind currentMessage() {
  SDL_Event sdlEvent;

  int isEventThere = SDL_PollEvent(&sdlEvent);

  if (!isEventThere) {
    return EventKind::None;
  }

  return toEventType(sdlEvent);
}

bool isExitRequested() { return currentMessage() == EventKind::Quit; }

bool shouldRun() { return !isExitRequested(); }

static EventKind toEventType(SDL_Event &event) {
  switch (event.type) {
  case SDL_QUIT:
    return EventKind::Quit;
  default:
    return EventKind::None;
  }
}
