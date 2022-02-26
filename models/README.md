# Models

The two classification approaches evaluated in the paper. Both notebooks were
written for **Google Colab** with the data mounted from Google Drive, so the
first cells `drive.mount(...)` and `%cd drive/My Drive/ColabFiles/FacebookAI`.
Change those paths to run elsewhere.

| Notebook | What it does |
|---|---|
| `image_captioning.ipynb` | Trains the attention-based captioner (InceptionV3 encoder + GRU decoder with attention, after [Show, Attend and Tell](https://arxiv.org/abs/1502.03044)) on MS-COCO, then captions every meme. Output: `dataset_captions.txt`, one `caption::image_path` per line. |
| `facebook_hateful_memes.ipynb` | Consumes those captions, builds `caption + '. ' + meme_text` per example, and trains/evaluates the text classifiers. |

## `facebook_hateful_memes.ipynb` walkthrough

1. **Load the challenge data** — `train.jsonl`, `dev_seen/dev_unseen.jsonl`,
   `test_unseen.jsonl` from `data/facebook-hateful-memes/`.
2. **Join the image channel in as text** — look up each image's generated
   caption and prepend it to the meme's own text.
3. **Baseline** — tokenise (vocab 10k, sequence length 40), 2-layer LSTM
   (256 units) over a trainable 200-d embedding.
4. **Naive Bayes** — `GaussianNB` over the same padded sequences, as a floor.
5. **GloVe + transfer learning** — swap in frozen `glove.6B.200d` embeddings and
   augment the training set with [Davidson et al.'s hate-speech
   tweets](https://github.com/t-davidson/hate-speech-and-offensive-language),
   relabelled onto `[0, 1]`. Architecture becomes 2 stacked BiLSTMs +
   `GlobalMaxPool1D` + dropout.
6. **Evaluate** — AUROC (the challenge metric) via
   `sklearn.metrics.roc_auc_score`, plus accuracy. Best checkpoints are written
   to `./models/weights-improvement-{epoch}-{val_auc}.hdf5`.
7. **Export** — `results.csv` with `id,proba,label` for challenge submission,
   and `SVM_dataset.csv` for downstream experiments.

## Requirements

TensorFlow 2.x, scikit-learn, pandas, numpy, matplotlib, Pillow. A GPU is
needed in practice — the captioning notebook processes the full MS-COCO
training split.

External downloads the notebooks expect:

- [MS-COCO 2014](http://cocodataset.org/#download) train images + captions
  (~13 GB) — captioning notebook.
- [GloVe 6B](http://nlp.stanford.edu/data/glove.6B.zip), the 200-d vectors.
- [`labeled_data.csv`](https://raw.githubusercontent.com/t-davidson/hate-speech-and-offensive-language/master/data/labeled_data.csv)
  — the hate-speech tweet corpus.

No trained weights are checked in; `*.h5`/`*.hdf5` are gitignored.
