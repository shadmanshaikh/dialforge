<div align="center">

<img src="mascot.jpg" width="220" alt="DialForge mascot: a winking speech bubble">

# DialForge

**A Windows chat app for local [Ollama](https://ollama.com) models, with a thinking switch.**

[![Version](https://img.shields.io/github/v/tag/shadmanshaikh/dialforge?label=version&color=ff9a85)](https://github.com/shadmanshaikh/dialforge/tags)
![Platform: Windows](https://img.shields.io/badge/platform-Windows-0078D4)
![Works with Ollama](https://img.shields.io/badge/works%20with-Ollama-black)
![Written in Blood](https://img.shields.io/badge/written%20in-Blood-b0402a)

[Thinking control](#main-advantage-you-control-thinking) · [Features](#what-else-it-solves) · [Getting started](#getting-started) · [Shortcuts](#keyboard-shortcuts) · [Building](#building)

</div>

Ollama downloads and runs the models. DialForge is the window you talk to them through, so you need both.

## Main advantage: you control thinking

Some models reason before they answer. That can help with hard questions, but it makes simple ones slower. DialForge puts a switch next to the message box for every model that can think:

- **Auto** leaves it to the model's default.
- **On** asks the model to think first.
- **Off** asks for a direct answer.

Ollama's own desktop app has no such switch for most thinking models. In version 0.40.26, only DeepSeek-V3.1 gets an on/off button and only gpt-oss gets a choice of thinking level. For other models, such as Qwen3, you need the terminal or the API.

Some models do not fully follow the setting. gpt-oss, for example, has thinking levels rather than a true off.

## What else it solves

Ollama works well as a model runner, but using it from the terminal leaves some everyday problems. DialForge handles these:

| With Ollama in the terminal | With DialForge |
| --- | --- |
| Past conversations are hard to get back to. | Every chat is saved. You can search, rename and pin chats, or sort them into folders. |
| Comparing two models means asking each one separately. | Ask once and see both answers side by side. The models answer one after the other. |
| Changing settings means typing `/set parameter` commands or writing a Modelfile. | Temperature, context length, seed and the rest are fields in a panel. System prompts can be saved as presets. |
| Rewording an earlier question means asking again further down. | Edit the message and resend, or regenerate the last answer. |
| It is easy to run out of context without noticing. | An estimate shows how much of the context is used. |
| Sharing a conversation means copying it out of the terminal. | Export the chat as Markdown. |

Ollama also has its own desktop app, with chat, file attachments and a context length setting. It may be all you need for simple chats, and it reads PDFs, which DialForge does not.

DialForge does not make models faster or smarter: the answers come from Ollama either way.

## Getting started

1. Install [Ollama](https://ollama.com/download) and start it.
2. Build DialForge (see below) and open `DialForge.exe`.
3. Download a model from the model menu. `llama3.2:3b` is a small one to start with.

DialForge connects to `http://127.0.0.1:11434`. You can change the address under **Model settings**. Only `http://` addresses work.

## Attachments

- Text files up to 256 KB
- PNG and JPEG images up to 20 MB, for models that can see images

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

## Your data

Chats and settings are plain JSON files in `%APPDATA%\DialForge`. Messages go only to the Ollama server you set, which is your own computer by default. If you enter another server's address, your chats are sent there over unencrypted HTTP.

## Building

You need the Blood compiler. Version 0.0.30 is the one used here.

```sh
blood test
blood build --release -o DialForge.exe
```
