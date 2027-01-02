<div align="center">

<img src="mascot.jpg" width="220" alt="DialForge mascot: a winking speech bubble">

# DialForge

**Chat with local [Ollama](https://ollama.com) models on Windows, and choose when they think.**

[![Version](https://img.shields.io/github/v/tag/shadmanshaikh/dialforge?label=version&color=ff9a85)](https://github.com/shadmanshaikh/dialforge/tags)
![Platform: Windows](https://img.shields.io/badge/platform-Windows-0078D4)
![Works with Ollama](https://img.shields.io/badge/works%20with-Ollama-black)
[![Written in Blood](https://img.shields.io/badge/written%20in-Blood-b0402a)](https://github.com/anomalyco/blood)

[Features](#features) · [Why DialForge](#why-dialforge) · [Getting started](#getting-started) · [Shortcuts](#keyboard-shortcuts) · [Privacy](#privacy) · [Development](#development)

</div>

DialForge is a native Windows chat window for models running in Ollama. Ollama downloads and runs the models. DialForge gives you saved chats, side-by-side model comparison, and a switch that decides whether a model thinks before it answers.

> [!NOTE]
> DialForge is an early version (0.2.1), and its interface is still changing.

## Features

- **Thinking switch:** set thinking to Auto, On or Off for any model that supports it.
- **Model comparison:** ask once and read two models' answers side by side.
- **Organized chats:** search, rename, pin and sort chats into folders.
- **Edit and regenerate:** reword an earlier message, or ask for a new answer.
- **Model settings:** change temperature, context length, seed and more in a side panel.
- **Prompt presets:** save system prompts and reuse them.
- **Attachments:** send text files, and images to models that can see them.
- **Context estimate:** see roughly how much of the context a chat uses.
- **Model downloads:** get new models without opening a terminal.
- **Markdown export:** save or copy a whole chat.
- **Light and dark themes**

## Why DialForge

### Control over thinking

Some models reason before they answer. That can help with hard questions, but it slows down simple ones. The switch sits next to the message box:

| Setting | What it does |
| --- | --- |
| **Auto** | Uses the model's default |
| **On** | Asks the model to think first |
| **Off** | Asks for a direct answer |

Ollama's desktop app offers this for only a few models. In version 0.40.26, DeepSeek-V3.1 has an on/off button and gpt-oss has a choice of thinking level. For other models, such as Qwen3, you need the terminal or the API.

Some models do not fully follow the setting. gpt-oss, for example, has thinking levels rather than a true off.

### Compared with Ollama in the terminal

| Task | Ollama in the terminal | DialForge |
| --- | --- | --- |
| Compare two models | Ask each one separately | Ask once, read side by side |
| Change model settings | `/set parameter` or a Modelfile | Fields in a panel |
| Reword an earlier message | Ask again further down | Edit and resend |
| Share a chat | Copy it from the terminal | Export as Markdown |

### When Ollama's own app is enough

Ollama's desktop app also has chat, file attachments and a context length setting. It reads PDFs, which DialForge does not. Answers come from the same models either way, so DialForge does not make them faster or smarter.

## Getting started

**You need:** Windows 10 or 11 and [Ollama](https://ollama.com/download).

1. Install and start Ollama.
2. Download `DialForge-Setup.exe` from the [latest release](https://github.com/shadmanshaikh/dialforge/releases/latest) and run it. It shows the install folder, which you can change. If DialForge is already installed, it offers to replace it and keeps your chats.
3. Open DialForge and download a model from the model menu. `llama3.2:3b` is a small one to start with.

The installer is not code-signed, so Windows may show a warning when you open it.

DialForge connects to `http://127.0.0.1:11434`. To use another address, open **Model settings**. Only `http://` addresses work.

### Attachment limits

| Type | Limit |
| --- | --- |
| Plain text files | 256 KB |
| PNG and JPEG images | 20 MB |

## Keyboard shortcuts

| Keys | Action |
| --- | --- |
| Enter | Send message |
| Shift+Enter | New line |
| Ctrl+K | Search chats |
| Ctrl+Shift+O | New chat |
| Ctrl+B | Show or hide chats |
| Ctrl+/ | Show shortcuts |
| Esc | Close a menu or dialog |

## Privacy

Chats and settings are plain JSON files in `%APPDATA%\DialForge`. Messages go only to the Ollama server you set, which is your own computer by default. If you pick one of Ollama's cloud models, Ollama passes them on to its own servers.

> [!WARNING]
> If you enter another computer's address, your chats are sent to it over unencrypted HTTP.

## Development

To build DialForge yourself, install the [Blood](https://github.com/anomalyco/blood) compiler, then run:

```sh
git clone https://github.com/shadmanshaikh/dialforge.git
cd dialforge
blood test
blood build --release -o DialForge.exe
```

To build the installer, open `installer.iss` in [Inno Setup 6](https://jrsoftware.org/isinfo.php) and compile it.

DialForge is built and tested with Blood 0.0.30.

| File | What it holds |
| --- | --- |
| `main.blood` | Window, chat view, settings and app state |
| `sidebar.blood` | Chat list |
| `dialogs.blood` | Export, shortcuts, download and setup dialogs |
| `ollama.blood` | Ollama API: models, replies and downloads |
| `store.blood` | Saved chats and settings |
| `files.blood` | Attachments |
| `markdown.blood` | Formatting of replies |
| `fonts.blood` | The app's fonts |
| `dialforge_tests.blood` | Tests |
| `installer.iss` | Windows installer |

The text font is IBM Plex, cut down and renamed, under the [SIL Open Font License](OFL.txt).
