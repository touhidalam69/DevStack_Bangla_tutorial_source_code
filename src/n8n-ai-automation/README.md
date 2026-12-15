<!-- Written by tutorial-factory (npm run render) from the video's demo/ and script.json; changes made here are overwritten. -->

# n8n Tutorial: Free AI Automation on Your Own PC (Docker + Ollama) | Bangla

[![Watch on YouTube](https://img.shields.io/badge/Watch%20on%20YouTube-FF0000?logo=youtube&logoColor=white)](https://youtu.be/ZN1rVfhfeoc) [![Download source.zip](https://img.shields.io/badge/Download%20source.zip-2EA44F?logo=github&logoColor=white)](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/raw/main/src/n8n-ai-automation/source.zip)

> Source code for **n8n Bangla Tutorial: Free AI Automation নিজের PC-তে (Docker + Ollama)** on [DevStack Bangla](https://www.youtube.com/@devstackbangla), narrated in Bangla with English subtitles.

[All videos](../../README.md#videos)

An n8n tutorial in Bangla: self-host n8n for free with Docker on your own PC, and build a real workflow automation with a local AI (Ollama), from test to live.

## n8n + a local AI: a job email becomes a JobTrack job

DevStack Bangla's n8n tutorial. A recruiter's email is POSTed to an n8n webhook, a local AI model (Ollama) reads
the company, the role, the status and the date you applied out of it, and n8n adds the job to the JobTrack API
from the full-stack series (Episode 8's code). Nothing here costs money and nothing leaves your PC.

```
email text ─▶ Webhook ─▶ Read the email (Basic LLM Chain: Ollama + Structured Output Parser)
          ─▶ Log in (HTTP Request) ─▶ Add job (HTTP Request) ─▶ Respond to Webhook
```

### What ran in the video

| | Version |
| --- | --- |
| n8n | 3.5.8 (`n8nio/n8n:3.5.8`, self-hosted, Sustainable Use License) |
| Docker | Docker Desktop on Windows: Engine 29.8.2, Compose v5.6.0 |
| Ollama | 0.40.17, model `qwen3:4b-instruct`, CPU only (the PC's GPU was hidden from Ollama) |
| JobTrack API | Episode 8 (`../jobtrack-ep08-index`): ASP.NET Core on .NET 10, on `http://localhost:5032` |

Nodes in `workflow.json`: Webhook 2.3, Basic LLM Chain 1.9, Ollama Chat Model 1, Structured Output Parser 1.3,
HTTP Request 4.5, Respond to Webhook 1.5. On the video's PC (i3-7100, no GPU) one email took 10 to 28 seconds
from `curl` to the reply.

### Files

- `compose.yaml`: n8n in one container, its data in the `n8n_data` volume.
- `workflow.json`: the workflow. In a new n8n workflow, the `...` menu has Import JSON.
- `send-email.sh`: POSTs an email's text to the webhook as the form field `text`.
- `emails/`: three made-up recruiter emails (an interview, an offer, a rejection).

### Run it

1. Ollama with the model (see the AI agent video): `ollama pull qwen3:4b-instruct`.
2. The JobTrack API from Episode 8, with a user to log in as (Episode 7 shows how).
3. Start n8n and open `http://localhost:5678`; the first time it asks you to create the owner account.

   ```
   docker compose up -d
   docker compose logs n8n | grep -A1 "Editor is now"
   ```

4. Two credentials in n8n:
   - **Ollama**: Base URL `http://host.docker.internal:11434`. Inside the container `localhost` is the
     container itself, so the default `http://localhost:11434` cannot reach Ollama on your PC.
   - **Custom Auth**, named `JobTrack login`, with your JobTrack user:
     `{"body": {"email": "you@example.com", "password": "your password"}}`.
     The password stays in the credential: an exported workflow does not contain it.
5. Import `workflow.json` (a new workflow, `...` menu, Import JSON), then pick your two credentials in the
   Ollama Chat Model and Log in nodes.
6. Test: press **Execute workflow**, then `./send-email.sh emails/nimbus.txt test`.
7. Live: **Publish** the workflow, then send without `test`:

   ```
   ./send-email.sh emails/padma.txt | jq
   ```

   Production runs are not shown on the canvas: open the **Executions** tab.

Sending the same email twice makes the API answer 400 ("You already applied to Nimbus Labs."), so the workflow
stops at Add job and `curl` gets `{"message": "Error in workflow"}`. The rule lives in the API, where every way
in (the Angular form, n8n) has to pass it.

`host.docker.internal` is Docker Desktop's name for your PC; on Linux the `extra_hosts` line in `compose.yaml`
adds it. `jq` only pretty-prints the reply and is optional.

## Project structure

Browse the files above, or download them all as [source.zip](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/raw/main/src/n8n-ai-automation/source.zip) (7 files).

```
n8n-ai-automation/
├── emails/
│   ├── karnaphuli.txt
│   ├── nimbus.txt
│   └── padma.txt
├── compose.yaml
├── README.md
├── send-email.sh
└── workflow.json
```

## Questions

Ask in the comments of [the video](https://youtu.be/ZN1rVfhfeoc), in Bangla or English, or [open an issue](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/issues/new/choose).

More in the playlist on [DevStack Bangla](https://www.youtube.com/@devstackbangla): AI for Developers | Bangla (Claude Code, MCP, AI Agent, RAG).
