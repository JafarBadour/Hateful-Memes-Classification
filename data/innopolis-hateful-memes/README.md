# Innopolis Hateful Memes Dataset

A second dataset, collected for this work, used to test whether a model tuned
on the Facebook challenge data generalises to hateful memes pulled randomly off
the web. Unlike the challenge set it was built with no hate-speech policy or
domain taxonomy driving collection — memes were scraped by keyword (see
`../../scraping/`) and labelled by volunteers (see `../../labelling/`).

## Obtaining it

- [Google Drive](https://drive.google.com/drive/folders/1tYQnJc3oZHqZta9kn5pi4V87hppv10Mq?usp=sharing)
- [Telegram channel](https://t.me/innopolishmdataset/2) — mirror and announcements
- Broken link? [@jafarbadour](https://t.me/jafarbadour) or j.badour@innopolis.ru

Unpack into this directory:

```
hateful/   memes at least one volunteer marked hateful
benign/    English-text memes that attack no one hatefully
```

Images are not committed to git (see `.gitignore`); the directories here are
placeholders.

## Labels

Volunteers chose between three classes, defined in
`../../docs/labelling-guidelines.pdf`:

- **hateful** — references something hateful, or attacks a person or group.
  The instruction given to volunteers was deliberately broad: if you can find a
  group that could reasonably be offended, mark it hateful.
- **benign** — has English text and attacks no one hatefully. Calling someone
  stupid in a funny way is benign.
- **not a meme** — no text at all, or text not aimed at an English-speaking
  audience. Excluded from the released set.

Each meme was shown to at most five volunteers. The export in
`../../labelling/server/convert2csv.py` treats a single hateful vote as
decisive, so `hateful/` is a union of volunteer judgements rather than a
majority vote. Keep that in mind when comparing against the Facebook labels.
