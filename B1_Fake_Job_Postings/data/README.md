# B1 data

Kaggle dataset: https://www.kaggle.com/datasets/shivamb/real-or-fake-fake-jobposting-prediction — file `fake_job_postings.csv`.

The notebook finds the file automatically, in this order:
1. **Kaggle Notebook:** click *Add Input* → search `shivamb/real-or-fake-fake-jobposting-prediction` → add it (it appears under `/kaggle/input/`).
2. **Local / Colab:** put `fake_job_postings.csv` in this `data/` folder.
3. Otherwise it downloads it with `kagglehub` (on Colab you may need a Kaggle API token: Kaggle → Settings → *Create New Token*).

Command-line alternative: `kaggle datasets download -d shivamb/real-or-fake-fake-jobposting-prediction --unzip -p data/`

The data file is not committed to Git (see `.gitignore`).
