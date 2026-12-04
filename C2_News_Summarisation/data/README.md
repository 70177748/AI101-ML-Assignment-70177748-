# C2 data — XSum

Downloaded automatically by the notebook from Hugging Face:

```python
from datasets import load_dataset
xsum = load_dataset("EdinburghNLP/xsum")
```

Dataset: https://huggingface.co/datasets/EdinburghNLP/xsum. The notebook samples 3,000 / 300 / 300 articles (fast configuration) from the
official train / validation / test splits with seed 42. Nothing is committed to Git; checkpoints go to `checkpoints/`
(or Google Drive on Colab).
