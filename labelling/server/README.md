# Labelling server

Flask app that hands memes to volunteers, records their labels, and extracts
meme text with OCR.

## Running

```bash
pip install -r requirements.txt
export MEMES_IMAGES_ROOT=../../scraping/memes_images
python app.py            # listens on 0.0.0.0:$PORT, default 5545
```

Or with Docker:

```bash
docker build -t memes-labelling .
docker run -p 5545:5545 \
  -v /path/to/memes_images:/data/memes_images \
  -v /path/to/results:/data/results \
  -e MEMES_IMAGES_ROOT=/data/memes_images \
  -e MEMES_RESULTS_FILE=/data/results \
  memes-labelling
```

The meme list is built once at import time by walking `MEMES_IMAGES_ROOT`;
restart the server after scraping new memes.

> `app.py` serves a front-end from `static/` at `/`, but `static/` was never
> committed — that route will fail. The API endpoints below all work, and the
> Flutter client in `../app` uses them.

## API

| Endpoint | Purpose |
|---|---|
| `GET /get_links/<profile>` | Memes this volunteer hasn't labelled yet, ordered least-labelled first (capped at 5 labels per meme), DuckDuckGo-sourced memes first |
| `GET /src/<dir>/<img>/<profile>` | The image bytes |
| `GET /classify/<dir>/<img>/<label>/<profile>` | Record a label — `0` benign, `1` hateful, `2` not-a-meme |
| `GET /get_labels` | The whole label log, as newline-delimited JSON |
| `GET /stats` | `"<hateful>/<benign>"` across all volunteers (majority vote) |
| `GET /stats/<profile>` | The same, for one volunteer |

`profile` is the free-text volunteer id from the app — it only scopes progress,
it is not authentication. Every endpoint sets
`Access-Control-Allow-Origin: *` so the Flutter web build can call it. There is
no auth and no rate limiting: do not expose this publicly.

Labels are appended to `MEMES_RESULTS_FILE` (default `./results`), one JSON
object per line:

```json
{"remote_ip": "...", "dir": "memedriod", "file": "abc123.jpg", "label": "1", "profile": "jafar"}
```

## Scripts

### `get-ocr-images.py` — extract meme text

Sends each meme to [ocr.space](https://ocr.space) and dumps the JSON response
to `OCR-Dump/<source>/<name>.json`. Already-processed memes are skipped, so it
is safe to re-run.

Free ocr.space keys are rate limited, so the script rotates through a pool of
them. Put one key per line in the file named by `OCR_API_KEYS_FILE`
(default `./ocr-api-keys.txt`; gitignored):

```
cat > ocr-api-keys.txt <<'KEYS'
<key-1>
<key-2>
KEYS
MEMES_SERVER_URL=http://localhost:5545 python get-ocr-images.py
```

On a rate-limit error it advances to the next key and calls `change_ip()`,
which reconnects NordVPN to a random country. That needs `SUDO_PASSWORD` in the
environment and an existing `nordvpn login`; drop the `change_ip()` calls if you
do not want it.

`run-ocr.sh` launches 26 copies in parallel — note that the loop index it
passes is never read by the script, so every copy walks the same list.

### `convert2csv.py` — export the dataset

Pulls the label log off the server and copies each meme into
`Volunteers_data/<profile>/{hateful,benign,not_meme}/`.

```bash
MEMES_SERVER_URL=http://localhost:5545 \
MEMES_IMAGES_ROOT=../../scraping/memes_images \
python convert2csv.py
```

Aggregation rule: any `2` vote makes it not-a-meme; otherwise any single `1`
vote makes it hateful; otherwise benign. (`/stats` uses a majority rule
instead — the two disagree.)

### `utils.py`

Shared helpers: JSONL error logging, a progress bar, `whats_my_ip()`, and the
`change_ip()` VPN rotation described above.
