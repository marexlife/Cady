#include "Event.hpp"
#include "EventType.hpp"
#include "SDL_events.h"
#include "SDL_video.h"

static EventKind toEventType(SDL_Event &event);

EventKind currentMessage() {
  SDL_Event sdlEvent;

  int isEventExistent = SDL_PollEvent(&sdlEvent);

  if (!isEventExistent) {
    return EventKind::None;
  }

  return toEventType(sdlEvent);
}

static EventKind toEventType(SDL_Event &event) {
  switch (event.type) {
  case SDL_WINDOWEVENT_CLOSE:
    return EventKind::Quit;
  default:
    return EventKind::None;
  }
}
