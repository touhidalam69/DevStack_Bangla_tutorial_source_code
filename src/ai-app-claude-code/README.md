<!-- Written by tutorial-factory (npm run render) from the video's demo/ and script.json; changes made here are overwritten. -->

# Build an App with AI: Claude Code Tutorial, Zero to Live (Bangla)

[![Watch on YouTube](https://img.shields.io/badge/Watch%20on%20YouTube-FF0000?logo=youtube&logoColor=white)](https://youtu.be/C666JprRJx0) [![Download source.zip](https://img.shields.io/badge/Download%20source.zip-2EA44F?logo=github&logoColor=white)](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/raw/main/src/ai-app-claude-code/source.zip) ![Node.js](https://img.shields.io/badge/Node.js-5FA04E?logo=nodedotjs&logoColor=white)

> Source code for **AI দিয়ে App বানাই: Claude Code Bangla Tutorial, Zero থেকে Live** on [DevStack Bangla](https://www.youtube.com/@devstackbangla), narrated in Bangla with English subtitles.

[All videos](../../README.md#videos)

Build an app with AI, Claude Code tutorial in Bangla with English subtitles: the same app built twice, from a one-line prompt and from a one-page spec, then live on GitHub Pages.
Plan mode, tests first, your own checks and git push: the whole road from zero to live, all from real sessions.

## Mess Split

A one-page web app for a student mess: who paid for bazar, and who owes whom. Built by Claude Code from
[`SPEC.md`](SPEC.md), tests first, in the DevStack Bangla video "AI দিয়ে App বানাই: Claude Code Bangla Tutorial,
Zero থেকে Live".

Live: https://touhidalam69.github.io/mess-split/

### What it does

- Members: add by name; empty or duplicate names (any case) are refused; a member with payments can't be removed.
- Payments: payer, whole taka from 1 to 100000, an optional note; a payment can be deleted.
- Balances: all payments added up and shared in whole taka; leftover taka go to the members added first
  (100 Tk for 3 members: 34, 33, 33). Balances always add up to 0.
- Settle up: the biggest debtor pays the biggest creditor until every balance is 0 ("Selim pays Rahim 33 Tk").
- Everything is saved in the browser's localStorage.

### Run it

No install and no build step. Open `index.html` in a browser, or serve the folder:

```
npx serve .
```

### Test it

Node.js 18 or later (the video used Node.js 26.12.1):

```
node --test
```

25 tests: names, amounts, notes, removing members, shares, balances, settle up, with seeded random checks.

### Files

| File | What it is |
| --- | --- |
| `SPEC.md` | the one-page spec the app was built from |
| `split.js` | the money logic as pure functions (works in the browser and in Node) |
| `test/split.test.js` | the tests, written before `split.js` |
| `index.html`, `style.css`, `app.js` | the page, its look, and the code that saves, draws and handles the forms |

Built with Claude Code 2.1.323 (claude-opus-5-5).

## Project structure

Browse the files above, or download them all as [source.zip](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/raw/main/src/ai-app-claude-code/source.zip) (7 files).

```
ai-app-claude-code/
├── test/
│   └── split.test.js
├── app.js
├── index.html
├── README.md
├── SPEC.md
├── split.js
└── style.css
```

## Questions

Ask in the comments of [the video](https://youtu.be/C666JprRJx0), in Bangla or English, or [open an issue](https://github.com/touhidalam69/DevStack_Bangla_tutorial_source_code/issues/new/choose).

More in the playlist on [DevStack Bangla](https://www.youtube.com/@devstackbangla): AI for Developers | Bangla (Claude Code, MCP, AI Agent, RAG).
