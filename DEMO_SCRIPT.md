# Demo script: Dragon Companion

Video: [watch the video](https://sreechakra180.github.io/project-videos/dragon-companion/) (3:14, 1080p)

| Time | On screen | Narration |
|---|---|---|
| 0:00 | The dragon hears every question twice | Two files in this app both add your message to the same chat. I could not run the app, so I followed the code. |
| 0:07 | A dragon that grows when you talk | Many people start an app, and stop after three days. A character that grows gives them a reason to come back. |
| 0:15 | A dragon that grows when you talk | In this app, you talk to a dragon. Each message makes it a little older. |
| 0:21 | What it can do | These are the main features. Chat with a dragon character. Ten points per message. Level and five growth stages. |
| 0:30 | What it can do | Also: messages saved on the phone. Separate rules, data and screens. |
| 0:37 | Architecture | You see one screen with the dragon and the chat. |
| 0:40 | Architecture | Behind it, two services do the work. One counts points, and the other one gets the answer. |
| 0:47 | Architecture | Everything is saved on the phone. |
| 0:50 | One run, step by step | Here is one run, step by step. Send a message. Save it in Hive. Get a reply from the language model. |
| 0:59 | One run, step by step | Then: add ten points. Update level, stage and picture. |
| 1:05 | How the code is organised | The code has 5 main parts: start, points, levels, chat and storage. |
| 1:11 | How the code is organised | The best place to start reading is the first one. Its job: app entry. |
| 1:17 | The rules of growing | The level is a square root. So the first levels are quick, and the later ones take longer. |
| 1:23 | The rules of growing | The levels are grouped into five stages of life. |
| 1:27 | How long does it take? | I calculated it. After ten messages, the dragon has level two. |
| 1:33 | How long does it take? | But the last stage needs more than two thousand messages. For most people, that is too far away. |
| 1:40 | One message | Your message appears at once, and is saved. |
| 1:44 | One message | The dragon gets its points now, before the answer. So a message counts even without internet. |
| 1:51 | A small mistake | But the message is added to the list, and then once more in the next file. So the model reads every question two times. |
| 1:59 | The key in the app | The secret key has its place inside the app. The one here is only an example. But with a real key, anyone could take it out of the app. |
| 2:09 | Design choices | Why is it built this way? Game rules are plain Dart with no interface code, so they are easy to test. |
| 2:16 | Design choices | Another choice: hive works offline. |
| 2:20 | Size and tools | It is built with Flutter, Dart, Riverpod, Hive and OpenAI API. |
| 2:25 | Size and tools | In total, it has about 913 lines of code in 27 files, and one automated test. |
| 2:32 | What a reviewer should know | The last build for the web failed, and Flutter is not on this computer. So I could not run the app. |
| 2:39 | What a reviewer should know | If something goes wrong, the dragon shows a piece of code, and not the reason. One wrong sign causes it. |
| 2:47 | What a reviewer should know | The folder for the dragon pictures is empty. |
| 2:50 | What a reviewer should know | There is one test, but it belongs to an example app with a counter. So nothing here is tested. |
| 2:58 | Run it yourself | To run it yourself, there are two commands. You find them in the README. |
| 3:03 | Run it yourself | Its status today: static walkthrough, not run. |
| 3:08 | Closing card | Next: fix the build, and put a small server between app and key. |

<!-- detailed-video:end -->
