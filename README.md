# Local LLM Chat

A Flutter chat application that connects to **Ollama** running locally to provide LLM-powered conversations with tool-calling support.

| Burmese                                     | English                                                     |
| ------------------------------------------- | ----------------------------------------------------------- |
| ![Chatting](assets/screenshot/chatting.png) | ![Chatting English](assets/screenshot/chatting_english.png) |

## Features

- Streamed chat responses from local Ollama models (default: `deepseek-r1:1.5b`)
- Function/tool calling support:
  - **show_warning_dialog** — Displays a warning for sensitive topics (drugs, politics, violence, etc.)
  - **get_binance_price** — Fetches real-time cryptocurrency prices via Binance API
- Multi language responses
- Chat bubble UI
- Platform-aware API endpoint (Android emulator uses `10.0.2.2`, web uses `localhost`)

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) SDK ^3.12.2
- [Ollama](https://ollama.ai) installed and running locally
- The desired model pulled:
  ```bash
  ollama pull deepseek-r1:1.5b
  ```

## Getting Started

1. Start Ollama:

   ```bash
   ollama serve
   ```

2. Run the app:

   ```bash
   flutter run
   ```

   For web:

   ```bash
   flutter run -d chrome
   ```

## Configuration

Edit `lib/const/api_const.dart`:

- `baseUrl` — Ollama API endpoint
- `modelName` — Model to use (default `gemma4:e2b`)
- `systemMessage` — System prompt (language, tool rules)

## Dependencies

- [dio](https://pub.dev/packages/dio) ^5.10.0 — HTTP client
- [chat_bubbles](https://pub.dev/packages/chat_bubbles) ^1.10.1 — Chat UI
- [cupertino_icons](https://pub.dev/packages/cupertino_icons) ^1.0.8
