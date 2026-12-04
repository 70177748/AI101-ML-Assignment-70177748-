# B3 data

Kaggle dataset: https://www.kaggle.com/datasets/nicapotato/womens-ecommerce-clothing-reviews — file `Womens Clothing E-Commerce Reviews.csv`.

The notebook finds the file automatically, in this order:
1. **Kaggle Notebook:** click *Add Input* → search `nicapotato/womens-ecommerce-clothing-reviews` → add it (it appears under `/kaggle/input/`).
2. **Local / Colab:** put `Womens Clothing E-Commerce Reviews.csv` in this `data/` folder.
3. Otherwise it downloads it with `kagglehub` (on Colab you may need a Kaggle API token: Kaggle → Settings → *Create New Token*).

Command-line alternative: `kaggle datasets download -d nicapotato/womens-ecommerce-clothing-reviews --unzip -p data/`

The data file is not committed to Git (see `.gitignore`).
