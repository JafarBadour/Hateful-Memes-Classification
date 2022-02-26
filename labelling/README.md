# Labelling

The system used to build the Innopolis Hateful Memes dataset: volunteers were
shown scraped memes and swiped them into one of three classes.

```
server/   Flask API — serves memes, records labels, reports stats, runs OCR
app/      Flutter client (Android + web) that volunteers actually used
```

The volunteer-facing instructions are in `../docs/labelling-guidelines.pdf`:
**hateful**, **benign**, and **not a meme** (no text, or not aimed at an
English-speaking audience).

Start the server first, then point the app at it — see each subdirectory's
README.
