# n8n Roborock Custom Image

Custom n8n Docker image mit Roborock CLI, bsearch und yt-dlp.

## Features

- **n8n** (via rxchi1d/n8n-ffmpeg)
- **Roborock CLI** - Staubsauger steuern
- **bsearch** - Brave Search CLI
- **yt-dlp** - Video Downloader
- **python-miio** - Roborock Library

## Build

```bash
docker build -t n8n-roborock .
```

## Run

```bash
docker run -d \
  --name n8n \
  -p 5678:5678 \
  -v n8n-data:/home/node/.n8n \
  -e ROBOROCK_HOST=192.168.178.21 \
  -e ROBOROCK_TOKEN=DEIN_TOKEN \
  -e BRAVE_API_KEY=DEIN_KEY \
  n8n-roborock
```

## Roborock Commands

```bash
roborock status
roborock start
roborock clean_rooms 17,18
roborock home
```

## Room Mapping

| ID | Raum |
|----|------|
| 16 | Flur |
| 17 | Küche |
| 18 | Schlafzimmer |
| 19 | Badezimmer |
| 21 | Wohnzimmer |

---

## Hinweis zur KI-Unterstützung

Bei der Entwicklung dieses Projekts wurden teilweise oder vollständig KI-gestützte Tools und Technologien eingesetzt.

## License

[MIT + NO CLAUDE License (MITNC-1.0)](LICENSE) © 2026 steimerbyte · SPDX: `LicenseRef-MITNC-1.0`

Source-available, not OSI open source. MIT-style terms for everyone except Anthropic, PBC and its affiliates.
