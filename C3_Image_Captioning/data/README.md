# C3 data — Flickr8k

Kaggle dataset: https://www.kaggle.com/datasets/adityajn105/flickr8k (`captions.txt` + `Images/`, about 1 GB).

The notebook finds it automatically, in this order:
1. **Kaggle Notebook (recommended):** *Add Input* → search `adityajn105/flickr8k` → add it; turn on the GPU accelerator.
2. **Local / Colab:** unzip it into this `data/` folder so that `data/captions.txt` and `data/Images/` exist.
3. Otherwise it downloads it with `kagglehub`.

Images, cached CNN features (`feats_*.npy`) and checkpoints are not committed to Git.
