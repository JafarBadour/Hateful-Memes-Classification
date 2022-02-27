# Hateful Memes Classification

### Hateful Memes Classification using Machine Learning

**Published at IEEE SSCI 2021** &nbsp;·&nbsp; Orlando, Florida

[![Paper](https://img.shields.io/badge/DOI-10.1109%2FSSCI50451.2021.9659896-b31b1b.svg)](https://doi.org/10.1109/SSCI50451.2021.9659896)
[![Venue](https://img.shields.io/badge/IEEE-SSCI%202021-00629b.svg)](https://ieeexplore.ieee.org/document/9659896)
[![Challenge](https://img.shields.io/badge/Hateful%20Memes%20Challenge-32%20%2F%203172-ff6f00.svg)](https://ai.meta.com/blog/hateful-memes-challenge-and-data-set/)
[![Python](https://img.shields.io/badge/python-3.7%2B-3776ab.svg)](https://www.python.org/)
[![Flutter](https://img.shields.io/badge/Flutter-Android%20%7C%20Web-02569b.svg)](https://flutter.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[Jafar Badour](https://jafarbadour.com), Joseph Alexander Brown
*Innopolis University, Russia*

---

A meme is multimodal: a visual image plus a textual caption. Neither channel is
reliably sufficient on its own, and the hateful/benign boundary is often carried
by the *interaction* between the two. This repository holds the two approaches
the paper evaluates, plus the full pipeline used to build a second,
independently collected dataset to test whether those approaches generalise.

- **Approach 1 — collapse to text.** Caption the image with an attention-based
  captioning model, concatenate the caption with the meme's own text, and feed
  the result to text classifiers (LSTM/BiLSTM over GloVe embeddings, naive
  Bayes).
- **Approach 2 — fuse vector representations.** Encode both channels as
  vectors, then combine them into a single visual-textual representation. This
  yielded the better results.

The model deliberately encodes **no domain knowledge of hate speech** — no
hand-written rules, no curated lexicon — so that "hatefulness" is learned from
whichever dataset it is given. It placed **32nd of 3172 entrants** in the
Facebook Hateful Memes Challenge.

> **Content warning.** This project is about hate speech detection. The
> datasets, the scraper's search terms (`scraping/memes/memes/queries.py`) and
> the labelling guidelines contain racist, antisemitic, homophobic, misogynistic
> and otherwise abusive material. It is here as research material only.

## Publication

> J. Badour and J. A. Brown, "Hateful Memes Classification using Machine
> Learning," *2021 IEEE Symposium Series on Computational Intelligence (SSCI)*,
> 2021, pp. 1–8, doi: 10.1109/SSCI50451.2021.9659896.

- [IEEE Xplore](https://ieeexplore.ieee.org/document/9659896)
- [Google Scholar](https://scholar.google.com/citations?view_op=view_citation&hl=en&user=DN_eXY8AAAAJ&citation_for_view=DN_eXY8AAAAJ:u-x6o8ySG0sC)

```bibtex
@inproceedings{badour2021hateful,
  title={Hateful Memes Classification using Machine Learning},
  author={Badour, Jafar and Brown, Joseph Alexander},
  booktitle={2021 IEEE Symposium Series on Computational Intelligence (SSCI)},
  pages={1--8},
  year={2021},
  doi={10.1109/SSCI50451.2021.9659896},
  organization={IEEE}
}
```

## Repository layout

```
models/        ML experiments (Jupyter/Colab notebooks)
data/          dataset placeholders + provenance for both datasets
scraping/      Scrapy project that collects candidate memes from the web
labelling/     the human annotation system
  server/        Flask server: serves memes, records volunteer labels, runs OCR
  app/           Flutter client (Android + web) volunteers swipe memes in
analysis/      notebook producing the code-statistics figures for the thesis
tools/         supporting utilities (Telegram bot used to drive the training box)
docs/          labelling guidelines handed to volunteers
```

Each directory has its own `README.md` with setup and run instructions. Start
there — the components are independent and are not wired together by a
top-level entry point.

## The two datasets

| | Facebook Hateful Memes | Innopolis Hateful Memes |
|---|---|---|
| Origin | Facebook AI challenge release | collected for this work |
| Size | 10k memes (8.5k train / 0.5k dev / 1k test) | see the download |
| Labels | hateful / not-hateful | hateful / benign / not-a-meme |
| Built by | Facebook AI annotators | volunteers, via `labelling/` |
| Location | `data/facebook-hateful-memes/` | `data/innopolis-hateful-memes/` |

The second dataset exists to answer a specific question: does a generic model
that was tuned on the challenge data still work on hateful memes pulled
*randomly off the web*, with a different annotation process and a different
label set? See `data/innopolis-hateful-memes/README.md` for how to obtain it.

### Innopolis Hateful Memes Dataset

- Download: [Google Drive](https://drive.google.com/drive/folders/1tYQnJc3oZHqZta9kn5pi4V87hppv10Mq?usp=sharing)
- Mirror / announcements: [Telegram](https://t.me/innopolishmdataset/2)
- Problems with the link? [@jafarbadour](https://t.me/jafarbadour) on Telegram,
  or j.badour@innopolis.ru

## How the pieces fit together

```
scraping/  ──scrapes memes──▶  memes_images/
                                   │
                        labelling/server (Flask)
                          /get_links · /src · /classify · /stats
                                   │
                  ┌────────────────┴────────────────┐
         labelling/app (Flutter)            get-ocr-images.py
         volunteers swipe memes             extracts meme text via OCR
                  │                                 │
                  ▼                                 ▼
          results (JSONL labels)              OCR-Dump/*.json
                  │
        convert2csv.py ──▶ data/innopolis-hateful-memes/{hateful,benign}/
                                   │
                                   ▼
                              models/ notebooks
```

Volunteers were given `docs/labelling-guidelines.pdf`, which defines the three
classes and walks through the app. The server shows each meme to at most five
volunteers, preferring the least-labelled ones. `convert2csv.py` then collapses
the votes into directories: any *not-a-meme* vote wins outright, otherwise any
single *hateful* vote marks the meme hateful, and the remainder are benign.
(Note that this is more aggressive than the majority rule the `/stats` endpoint
reports — see "Known gaps".)

## Quick start

The repository is a set of independent components, not one installable package.
Pick the one you need:

```bash
# Run the labelling server locally
cd labelling/server && pip install -r requirements.txt && python app.py

# Scrape fresh memes into scraping/memes_images/
cd scraping/memes && scrapy crawl memedriod
```

To reproduce the models, see [`models/README.md`](models/README.md) — the
notebooks are written for Google Colab and need a GPU.

## Configuration

Nothing is hard-coded to a particular host any more; the components read their
configuration from the environment.

| Variable | Used by | Default |
|---|---|---|
| `MEMES_SERVER_URL` | `labelling/server/{get-ocr-images,convert2csv}.py` | `http://localhost:5545` |
| `MEMES_IMAGES_ROOT` | `labelling/server/app.py`, `convert2csv.py` | `./memes_images` |
| `MEMES_RESULTS_FILE` | `labelling/server/app.py` | `./results` |
| `PORT` | `labelling/server/app.py` | `5545` |
| `OCR_API_KEYS_FILE` | `labelling/server/get-ocr-images.py` | `./ocr-api-keys.txt` |
| `SUDO_PASSWORD` | `labelling/server/utils.py` (VPN rotation) | — (required) |
| `SERVER_URL` (dart-define) | `labelling/app` | `http://localhost:5545/` |

## Known gaps

This is research code published alongside a paper, not a maintained product.
Specifically:

- `labelling/server/static/` — the web front-end served by `app.py` at `/` — was
  never committed. The Flask API endpoints work; the browser UI does not. Use
  the Flutter client in `labelling/app` instead.
- No trained model weights are checked in. The notebooks were run on Google
  Colab against Google Drive paths and need those paths adjusted to re-run.
- The labelling server has no authentication; the "volunteer id" is a free-text
  field used only to keep per-volunteer progress, as described in the
  guidelines. Do not expose it on a public address.
- `convert2csv.py` and the `/stats` endpoint disagree on how to aggregate
  votes: `/stats` uses a majority rule, `convert2csv.py` treats a single
  hateful vote as decisive. The exported dataset reflects the latter.

## A note on credentials

Earlier commits in this repository's history contained live secrets: a Telegram
bot token, a machine password, and a pool of ocr.space API keys. They have been
removed from the working tree in favour of environment variables, but **they are
still in the git history and must be treated as compromised** — rotate them
rather than relying on this change.

## License

This repository's own code is released under the [MIT License](LICENSE). The
datasets are not: the Facebook Hateful Memes data carries its own licence, in
`data/facebook-hateful-memes/LICENSE.txt`, and the independently collected
Innopolis set consists of memes scraped from the web whose copyright remains
with their respective owners — it is distributed as research material only. The
vendored Telegram bot under `tools/telegram-bot/` is third-party code.

## Contact

Jafar Badour — j.badour@innopolis.ru · [@jafarbadour](https://t.me/jafarbadour)
