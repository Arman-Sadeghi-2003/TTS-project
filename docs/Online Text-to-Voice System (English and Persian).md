# Online Text-to-Voice System (English and Persian)

Historical design notes for the online TTS tool. For current setup, outputs, and portability, see the [README](../README.md). Offline synthesis is not implemented.

## 1. Overview

The online system uses **edge-tts**, a Python library that talks to the same Microsoft online text-to-speech service the Edge browser uses. It needs no API key and no Edge browser or Windows install. It does not synthesize anything locally: the script sends text and a voice name over a WebSocket connection and receives audio back as a stream. Your script is only a thin client, so CPU, RAM and disk needs are tiny.

The offline (local) system, planned for later with Piper TTS, is out of scope for this document.

## 2. Why edge-tts

- Free, with no account or API key
- High-quality Microsoft neural voices
- Real Persian voices and many English voices
- Very small install with few dependencies
- Actively maintained (a packaged build of version 7.2.8 appeared in May 2026)

Alternatives considered: gTTS (simpler, lower quality, can be rate-limited) and Azure Speech, Google Cloud TTS or ElevenLabs (more reliable and higher quality, but need an account or API key and may cost money).

## 3. Features

- **Language and voice selection:** choose `en` or `fa`; the script maps each to a default voice. Persian has a female and a male voice (for example fa-IR-DilaraNeural and fa-IR-FaridNeural, to be verified with `edge-tts --list-voices`), and English has many.
- **Speed, volume and pitch:** adjustable with values such as `-20%` for rate or `+10Hz` for pitch.
- **MP3 output:** audio is saved into an `output` folder. No extra tools are needed.
- **Optional subtitles:** the service returns word timing, so the script can write `.srt` files next to the audio.
- **Flexible input:** text from a command-line argument, a UTF-8 `.txt` file, or interactive typing.
- **Mixed-language text:** works, but a Persian voice reads English words with a Persian accent. A later feature can split mixed content into separate Persian and English segments.
- **Retries:** network errors are caught and retried a couple of times.

## 4. Limitations

- **Internet is required.** Without a connection the call fails.
- **Unofficial service.** There is no SLA, and Microsoft could change the protocol. Updating is a simple `pip install -U edge-tts` inside the project folder.
- **No custom SSML.** Microsoft blocks SSML that Edge itself could not generate, so only rate, volume and pitch can be customized. Pauses, emphasis and phoneme tags are not available.
- **Very long texts.** Input should be split into paragraphs or sentences, generated part by part and joined, so one failure does not lose the whole job.
- **Persian text quality.** Use proper Unicode Persian letters (ی and ک rather than Arabic ي and ك) and normalize digits for a consistent reading. A small cleanup step in the script handles this.

## 5. Windows setup

See the [Windows quick start](../README.md#quick-start-on-windows). The project uses an existing Python installation; it does not bundle a Python runtime.

## 6. Interface

A command-line tool backed by an importable function:

```
python tts.py --lang fa --text "سلام، حال شما چطور است؟"
python tts.py --lang en --file input\story.txt --rate=-10% --subs
```

The `synthesize()` function can also be imported from `tts.py`.

## 7. Offline mode

Offline synthesis was considered but is not implemented.
