# Dragon Companion

A chat companion where a dragon grows as you talk to it.

<!-- demo:start -->
[![Watch the demo of Dragon Companion](https://sreechakra180.github.io/project-videos/dragon-companion/thumb.jpg)](https://sreechakra180.github.io/project-videos/dragon-companion/)

**[Watch the video](https://sreechakra180.github.io/project-videos/dragon-companion/)** (3:14, AI voice) · [Google Drive](https://drive.google.com/file/d/1Ka21iQhHTRl_fwux-tsEq8UKsqi2fMGK/view) · **[MP4 file](https://sreechakra180.github.io/project-videos/dragon-companion/video.mp4)** · [Architecture](./ARCHITECTURE.md) · [Narration script](./DEMO_SCRIPT.md)

**Status:** Static walkthrough - not run
<!-- demo:end -->

## The problem

Practice apps are easy to abandon. A character that grows with you is a reason to come back.

## What it does

- Chat with a dragon character
- Ten points per message
- Level and five growth stages
- Messages saved on the phone
- Separate rules, data and screens

## How it works

```mermaid
flowchart LR
    n00["Main screen<br/>Chat and dragon"]
    n10["Providers<br/>App state"]
    n20["XP service<br/>Points and levels"]
    n21["Chat service<br/>Language model"]
    n30["Hive<br/>Storage on the phone"]
    n00 --> n10
    n10 --> n20
    n10 --> n21
    n20 --> n30
    n21 --> n30
```

| Part | Where | What it does |
|---|---|---|
| Start | `lib/main.dart` | App entry |
| Points | `lib/features/dragon/domain/services/xp_service.dart` | Points per message |
| Levels | `lib/features/dragon/domain/services/level_calculator.dart` | Level and stage rules |
| Chat | `lib/features/chat/presentation/providers/chat_provider.dart` | Chat state |
| Storage | `lib/core/storage/hive_setup.dart` | Local storage |

## Design decisions

- Game rules are plain Dart with no interface code, so they are easy to test
- Hive works offline

## Run it

```
flutter pub get
flutter run
```

## Built with

Flutter, Dart, Riverpod, Hive, OpenAI API

## Known limits

- Not run here: Flutter is not installed
- The web build in build/web is incomplete
- Chat needs an OpenAI key
