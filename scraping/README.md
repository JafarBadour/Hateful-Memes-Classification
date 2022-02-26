# Scraping

A [Scrapy](https://scrapy.org) project that collects candidate memes from the
web. These are *unlabelled* — they feed the labelling pipeline in
`../labelling/`, which is where the hateful/benign decision gets made.

## Spiders

| Spider | Status |
|---|---|
| `memedriod` | active — searches memedroid.com for each query term and follows links to depth 2 |
| `reddit` | commented out |
| `duckduckgo` | commented out (image search via the `i.js` endpoint) |

The query terms live in `memes/memes/queries.py`. **They are deliberately
offensive** — the point is to surface hateful memes to be labelled. Read the
content warning in the top-level README first.

## Running

```bash
pip install scrapy
cd memes
scrapy crawl memedriod
```

Images land in `scraping/memes_images/<spider-name>/<sha1>.<ext>`, which is the
path layout the labelling server expects. Set `MEMES_IMAGES_ROOT` to point both
this crawler and the server at a shared store.

`CostumedPipeLine` overrides Scrapy's `ImagesPipeline.file_path` to prefix the
sha1 filename with the current spider's name, which `Flagger` passes between the
spider and the pipeline through the `current_domain` file. Images smaller than
256×256 are dropped.

Note `ROBOTSTXT_OBEY = False` and the VPN-rotation helper in
`../labelling/server/utils.py`: this crawler was written to work around rate
limits. Check the terms of service of any site you point it at.
