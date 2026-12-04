# B2 data

Kaggle dataset: https://www.kaggle.com/datasets/zynicide/wine-reviews — file `winemag-data-130k-v2.csv`.

The notebook finds the file automatically, in this order:
1. **Kaggle Notebook:** click *Add Input* → search `zynicide/wine-reviews` → add it (it appears under `/kaggle/input/`).
2. **Local / Colab:** put `winemag-data-130k-v2.csv` in this `data/` folder.
3. Otherwise it downloads it with `kagglehub` (on Colab you may need a Kaggle API token: Kaggle → Settings → *Create New Token*).

Command-line alternative: `kaggle datasets download -d zynicide/wine-reviews --unzip -p data/`

The data file is not committed to Git (see `.gitignore`).

The executed notebook uses a fast configuration: a random sample of 30,000 de-duplicated reviews (seed 42).
