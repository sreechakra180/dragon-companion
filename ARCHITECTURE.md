# Architecture: Dragon Companion

## Overview

Practice apps are easy to abandon. A character that grows with you is a reason to come back. A chat companion where a dragon grows as you talk to it.

## Diagram

```mermaid
flowchart LR
  n0["Main screen<br/><small>Chat and dragon</small>"]
  n1["Providers<br/><small>App state</small>"]
  n2["XP service<br/><small>Points and levels</small>"]
  n3["Chat service<br/><small>Language model</small>"]
  n4["Hive<br/><small>Storage on the phone</small>"]
  n0 --> n1
  n1 --> n2
  n1 --> n3
  n2 --> n4
  n3 --> n4
```

## Components

| Component | Location | Responsibility |
|---|---|---|
| Start | `lib/main.dart` | App entry |
| Points | `lib/features/dragon/domain/services/xp_service.dart` | Points per message |
| Levels | `lib/features/dragon/domain/services/level_calculator.dart` | Level and stage rules |
| Chat | `lib/features/chat/presentation/providers/chat_provider.dart` | Chat state |
| Storage | `lib/core/storage/hive_setup.dart` | Local storage |

## Data flow

1. Send a message
2. Save it in Hive
3. Get a reply from the language model
4. Add ten points
5. Update level, stage and picture

## Key design decisions

- Game rules are plain Dart with no interface code, so they are easy to test
- Hive works offline

## Limitations and current status

**Status:** Static walkthrough - not run

- Not run here: Flutter is not installed
- The web build in build/web is incomplete
- Chat needs an OpenAI key
- Each question is sent to the model twice: once in the history and once as the new message
- If a request fails, the chat shows `${e.toString()}` instead of the reason (chat_provider.dart, line 85)
- Points are given even when no answer arrives, and the folder for the dragon pictures is empty
