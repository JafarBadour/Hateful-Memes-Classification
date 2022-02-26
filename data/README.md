# Data

Two datasets. Neither payload is committed — these directories hold provenance,
licences and placeholders.

| Directory | Dataset | Source |
|---|---|---|
| `facebook-hateful-memes/` | The Hateful Memes Challenge | [Facebook AI](https://ai.facebook.com/hatefulmemes) — accept the challenge licence to download |
| `innopolis-hateful-memes/` | Collected for this work | [Google Drive](https://drive.google.com/drive/folders/1tYQnJc3oZHqZta9kn5pi4V87hppv10Mq?usp=sharing) |

The notebooks in `../models/` expect the Facebook set laid out as
`facebook-hateful-memes/{train,dev_seen,dev_unseen,test_unseen}.jsonl` plus
`facebook-hateful-memes/img/`.

See each subdirectory's README for layout and label semantics. Note the two
datasets use **different label sets** — the Facebook set is binary, the
Innopolis set has a third *not-a-meme* class that is filtered out before export.
