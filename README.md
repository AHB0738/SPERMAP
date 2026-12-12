# SPERMAP
### A Random Forest Framework for Human Semen Profile Classification

**Author:** Abdelhafedh BEN DAHMANE  
**GitHub:** [@AHB0738](https://github.com/AHB0738)  
**Copyright:** Â© 2026 Abdelhafedh BEN DAHMANE. All rights reserved.

---

## Overview

SPERMAP is a Django-based research application for human semen profile classification using a Random Forest machine learning model.

The application provides an interactive web interface for individual predictions and batch processing of semen analysis records in CSV format.

The current model uses a trained Random Forest pipeline with 600 decision trees and 13 input variables.

SPERMAP is designed for computational research and methodological exploration in andrology and male reproductive health.

## Features

- Individual semen profile classification.
- Batch prediction using CSV files.
- Five predefined classification categories.
- Model-generated class probabilities.
- Integrated numerical and categorical preprocessing.
- English and French interface.
- Django-based web application.

## Classification Categories

1. Asthenozoospermia
2. Azoospermia
3. Necrozoospermia
4. Normozoospermia
5. Oligospermia

## Input Variables

The model uses 13 input variables:

| No. | Variable |
|---:|---|
| 1 | Age |
| 2 | Volume (mL) |
| 3 | Abstinence (days) |
| 4 | Sperm concentration |
| 5 | Active motility (%) |
| 6 | Weakly motile (%) |
| 7 | Non-motile (%) |
| 8 | Normal morphology (%) |
| 9 | Abnormal morphology (%) |
| 10 | Pus cells / HPF |
| 11 | Epithelial cells / HPF |
| 12 | Red blood cells / HPF |
| 13 | Collection method |

## Machine Learning Architecture

The current implementation uses:

- RandomForestClassifier
- 600 decision trees
- Median imputation for numerical variables
- Standard scaling for numerical variables
- Most-frequent imputation for categorical variables
- One-hot encoding for categorical variables

The preprocessing operations are integrated into the saved model pipeline.

## Technology Stack

- Python 3.11
- Django 5.2
- scikit-learn 1.6.1
- pandas 2.2.3
- NumPy 2.4.6
- joblib
- WhiteNoise
- HTML, CSS and JavaScript

## Installation

Clone the repository:

```bash
git clone https://github.com/AHB0738/SPERMAP.git
cd SPERMAP
```

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it on Windows:

```powershell
.\.venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
python -m pip install --upgrade pip
pip install -r requirements.txt
```

Check that the following model artifacts are available:

```text
ml_model/artifacts/
â”œâ”€â”€ spermap_rf_pipeline.joblib
â”œâ”€â”€ model_metadata.json
â””â”€â”€ feature_names.json
```

Run the Django system check:

```bash
python manage.py check
```

Start the application:

```bash
python manage.py runserver
```

Open:

http://127.0.0.1:8000/

## Dataset

The project uses the following dataset as its data source:

**CSAD â€“ A Clinical Sperm Analysis Dataset for Male Fertility Studies**

Published: 1 September 2025  
Version: 1  
DOI: https://doi.org/10.17632/ps6kn6hc7z.1

Please consult the original dataset record for its terms of use and citation requirements. The dataset itself is not included in this repository.

## Scientific Scope and Limitations

SPERMAP is a research-oriented computational classification application.

Its predictions reflect patterns learned from the training dataset and must not be interpreted as independent clinical diagnoses.

Important limitations:

- Model probabilities are not necessarily calibrated clinical risks.
- Predictions depend on the quality and characteristics of the training dataset.
- Independent external validation is required to assess generalizability.
- If target categories are derived from the same semen parameters used as predictors, the model may reproduce dataset-defined classification rules rather than provide independent diagnostic information.

SPERMAP is not intended to replace clinical assessment, laboratory procedures, or professional medical judgment.

## Future Development

Planned developments include:

- SHAP-based global and individual interpretability.
- Enhanced input validation.
- Additional model evaluation.
- Independent external validation.
- Expanded reporting and visualization.

These features are planned and should not be considered implemented until validated.

## Author and Copyright

**Abdelhafedh BEN DAHMANE**  
GitHub: https://github.com/AHB0738

Copyright Â© 2026 Abdelhafedh BEN DAHMANE. All rights reserved.

Unless otherwise specified, no permission is granted to reproduce, distribute, modify, or commercially exploit the original source code and materials of this project.

Third-party datasets, libraries, and resources remain subject to their respective licenses and terms.

For permissions or scientific collaboration, please contact the author through GitHub.

---

**SPERMAP â€” Computational research in semen profile classification.**
