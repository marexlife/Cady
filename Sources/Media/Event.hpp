#pragma once

#include "EventType.hpp"

[[nodiscard]] EventKind currentMessage();
[[nodiscard]] bool isExitRequested();
[[nodiscard]] bool shouldRun();

