# Demo script: Dragon Companion

Video: [watch the video](https://sreechakra180.github.io/project-videos/dragon-companion/) (2:53, 1080p)

| Time | On screen | Narration |
|---|---|---|
| 0:00 | A dragon that grows when you talk | Many people start an app, and stop after three days. A character that grows gives them a reason to come back. |
| 0:07 | A dragon that grows when you talk | In this app, you talk to a dragon. Each message makes it a little older. |
| 0:12 | What it can do | These are the main features. Chat with a dragon character. Ten points per message. Level and five growth stages. |
| 0:20 | What it can do | Also: messages saved on the phone. Separate rules, data and screens. |
| 0:26 | Architecture | You see one screen with the dragon and the chat. |
| 0:29 | Architecture | Behind it, two services do the work. One counts points, and the other one gets the answer. |
| 0:35 | Architecture | Everything is saved on the phone. |
| 0:38 | One run, step by step | Here is one run, step by step. Send a message. Save it in Hive. Get a reply from the language model. |
| 0:46 | One run, step by step | Then: add ten points. Update level, stage and picture. |
| 0:51 | How the code is organised | The code has 5 main parts: start, points, levels, chat and storage. |
| 0:58 | How the code is organised | The best place to start reading is the first one. Its job: app entry. |
| 1:04 | The rules of growing | The level is a square root. So the first levels are quick, and the later ones take longer. |
| 1:10 | The rules of growing | The levels are grouped into five stages of life. |
| 1:13 | How long does it take? | I calculated it. After ten messages, the dragon has level two. |
| 1:18 | How long does it take? | But the last stage needs more than two thousand messages. For most people, that is too far away. |
| 1:25 | One message | Your message appears at once, and is saved. |
| 1:28 | One message | The dragon gets its points now, before the answer. So a message counts even without internet. |
| 1:35 | A small mistake | But the message is added to the list, and then once more in the next file. So the model reads every question two times. |
| 1:42 | The key in the app | The secret key has its place inside the app. The one here is only an example. But with a real key, anyone could take it out of the app. |
| 1:51 | Design choices | Why is it built this way? Game rules are plain Dart with no interface code, so they are easy to test. |
| 1:58 | Design choices | Another choice: hive works offline. |
| 2:01 | Size and tools | It is built with Flutter, Dart, Riverpod, Hive and OpenAI API. |
| 2:07 | Size and tools | In total, it has about 913 lines of code in 27 files, and one automated test. |
| 2:14 | What a reviewer should know | The last build for the web failed, and Flutter is not on this computer. So I could not run the app. |
| 2:21 | What a reviewer should know | If something goes wrong, the dragon shows a piece of code, and not the reason. One wrong sign causes it. |
| 2:28 | What a reviewer should know | The folder for the dragon pictures is empty. |
| 2:31 | What a reviewer should know | There is one test, but it belongs to an example app with a counter. So nothing here is tested. |
| 2:38 | Run it yourself | To run it yourself, there are two commands. You find them in the README. |
| 2:43 | Run it yourself | Its status today: static walkthrough, not run. |
| 2:47 | Closing card | Next: fix the build, and put a small server between app and key. |

<!-- detailed-video:end -->
