# AI-101 Machine Learning Assignment — Three Data Modalities

**The University of Lahore · Department of Intelligent Systems · Introduction to Artificial Intelligence (AI-101)**
Instructor: Dr. Muhammad Awais

| Name | Roll No. | Section | GitHub |
|---|---|---|---|
| Malaika Nawab | 70177748 | SECTION | GITHUBUSER |

## Graded tasks (one per pool)

| Pool | Graded task |
|---|---|
| A — Numerical | **GRADED_A** |
| B — Numerical + Text | **GRADED_B** |
| C — Sequence-to-sequence | **GRADED_C** |

**Bonus:** all nine tasks are attempted, with nine reports; the six tasks not listed above are the bonus tasks.

## Tasks, notebooks and reports

| ID | Task | Notebook (executed, with outputs) | Report | Compute |
|---|---|---|---|---|
| A1 | Breast cancer diagnosis | [A1_notebook.ipynb](A1_Breast_Cancer/A1_notebook.ipynb) | [70177748_A1_Report.pdf](A1_Breast_Cancer/report/70177748_A1_Report.pdf) | CPU |
| A2 | Concrete compressive strength | [A2_notebook.ipynb](A2_Concrete_Strength/A2_notebook.ipynb) | [70177748_A2_Report.pdf](A2_Concrete_Strength/report/70177748_A2_Report.pdf) | CPU |
| A3 | Dry bean variety recognition | [A3_notebook.ipynb](A3_Dry_Bean/A3_notebook.ipynb) | [70177748_A3_Report.pdf](A3_Dry_Bean/report/70177748_A3_Report.pdf) | CPU |
| B1 | Fraudulent job-posting detection | [B1_notebook.ipynb](B1_Fake_Job_Postings/B1_notebook.ipynb) | [70177748_B1_Report.pdf](B1_Fake_Job_Postings/report/70177748_B1_Report.pdf) | CPU |
| B2 | Wine critic-score prediction (fast configuration) | [B2_notebook.ipynb](B2_Wine_Reviews/B2_notebook.ipynb) | [70177748_B2_Report.pdf](B2_Wine_Reviews/report/70177748_B2_Report.pdf) | CPU |
| B3 | Clothing review star rating | [B3_notebook.ipynb](B3_Clothing_Reviews/B3_notebook.ipynb) | [70177748_B3_Report.pdf](B3_Clothing_Reviews/report/70177748_B3_Report.pdf) | CPU |
| C1 | English → Urdu translation | [C1_notebook.ipynb](C1_English_Urdu_Translation/C1_notebook.ipynb) | [70177748_C1_Report.pdf](C1_English_Urdu_Translation/report/70177748_C1_Report.pdf) | Kaggle, Tesla T4 GPU |
| C2 | Abstractive news summarisation, XSum (fast configuration) | [C2_notebook.ipynb](C2_News_Summarisation/C2_notebook.ipynb) | [70177748_C2_Report.pdf](C2_News_Summarisation/report/70177748_C2_Report.pdf) | Kaggle, Tesla T4 GPU |
| C3 | Image captioning (Flickr8k) | [C3_notebook.ipynb](C3_Image_Captioning/C3_notebook.ipynb) | [70177748_C3_Report.pdf](C3_Image_Captioning/report/70177748_C3_Report.pdf) | Kaggle, CPU only |

B2 and C2 were run in a reduced *fast* configuration to fit the available compute (B2: 30,000 sampled reviews; C2: 3,000 / 300 / 300 articles, one T5 epoch). Both reports state this.

## Repository layout

```
AI101-ML-Assignment-70177748/
├── README.md
├── AI_DISCLOSURE.md
├── requirements.txt
├── .gitignore
├── build_reports.sh                 # recompiles every report (needs pdflatex)
└── <TaskID>_<Name>/
    ├── <TaskID>_notebook.ipynb      # executed, with outputs
    ├── figures/                     # figures and result tables written by the notebook
    ├── report/
    │   ├── 70177748_<TaskID>_Report.pdf
    │   └── source/                  # report.tex, ai101report.sty, results.tex
    └── data/README.md               # how to get the dataset (data is not committed)
```

## How to run

1. Python 3.11: `pip install -r requirements.txt`.
2. Open a task folder and run its notebook from top to bottom. Pool C needs a GPU for reasonable run times (Google Colab → *Runtime → Change runtime type → T4 GPU*, or a Kaggle Notebook with the GPU accelerator).
3. The notebooks write figures to `figures/` and the reported numbers to `report/source/results.tex` (for B2 and C2, `results.tex` was filled from the notebook's displayed outputs).
4. Rebuild the reports with `bash build_reports.sh`, or upload `report/source/` and `figures/` to Overleaf and compile `report.tex`.

Reproducibility: every notebook fixes the random seed (`SEED = 42`). Scalers, encoders, vectorisers, tokenisers and vocabularies are fitted on the training split only, and each test set is used once for final evaluation.

## AI use

See [AI_DISCLOSURE.md](AI_DISCLOSURE.md).
