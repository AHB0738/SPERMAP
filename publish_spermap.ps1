
# ============================================================
# SPERMAP - PROFESSIONAL GITHUB PUBLICATION SCRIPT
# Author: Abdelhafedh BEN DAHMANE
# GitHub: https://github.com/AHB0738
# Copyright (c) 2026 Abdelhafedh BEN DAHMANE
# ============================================================

$ErrorActionPreference = "Stop"

$ProjectPath = "C:\Users\QUICK_TECH\Downloads\SPERMAP_Django_Project"
$RepositoryUrl = "https://github.com/AHB0738/SPERMAP.git"
$Branch = "main"

Write-Host ""
Write-Host "====================================================" -ForegroundColor Cyan
Write-Host "       SPERMAP - GITHUB PUBLICATION" -ForegroundColor Cyan
Write-Host "       Author: Abdelhafedh BEN DAHMANE" -ForegroundColor Cyan
Write-Host "====================================================" -ForegroundColor Cyan

# 1. Check project directory
if (!(Test-Path $ProjectPath)) {
    throw "Project directory not found: $ProjectPath"
}

Set-Location $ProjectPath

# 2. Check Git installation
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git is not installed. Install Git from https://git-scm.com/"
}

Write-Host "`n[1/7] Checking project..." -ForegroundColor Yellow

if (!(Test-Path "manage.py")) {
    throw "manage.py not found. Wrong project directory."
}

# 3. Create professional .gitignore
Write-Host "[2/7] Creating .gitignore..." -ForegroundColor Yellow

$GitIgnore = @'
.venv/
venv/
env/
__pycache__/
*.py[cod]
*.log
db.sqlite3
.env
.env.*
.idea/
.vscode/
.DS_Store
Thumbs.db
staticfiles/
media/
.pytest_cache/
.mypy_cache/
'@

Set-Content -Path ".gitignore" -Value $GitIgnore -Encoding UTF8

# 4. Create professional README
Write-Host "[3/7] Creating README.md..." -ForegroundColor Yellow

$Readme = @'
# SPERMAP
### A Random Forest Framework for Human Semen Profile Classification

**Author:** Abdelhafedh BEN DAHMANE  
**GitHub:** [@AHB0738](https://github.com/AHB0738)  
**Copyright:** © 2026 Abdelhafedh BEN DAHMANE. All rights reserved.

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
├── spermap_rf_pipeline.joblib
├── model_metadata.json
└── feature_names.json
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

**CSAD – A Clinical Sperm Analysis Dataset for Male Fertility Studies**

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

Copyright © 2026 Abdelhafedh BEN DAHMANE. All rights reserved.

Unless otherwise specified, no permission is granted to reproduce, distribute, modify, or commercially exploit the original source code and materials of this project.

Third-party datasets, libraries, and resources remain subject to their respective licenses and terms.

For permissions or scientific collaboration, please contact the author through GitHub.

---

**SPERMAP — Computational research in semen profile classification.**
'@

Set-Content -Path "README.md" -Value $Readme -Encoding UTF8

# 5. Verify model artifacts
Write-Host "[4/7] Checking model artifacts..." -ForegroundColor Yellow

$Artifacts = @(
    "ml_model/artifacts/spermap_rf_pipeline.joblib",
    "ml_model/artifacts/model_metadata.json",
    "ml_model/artifacts/feature_names.json"
)

foreach ($File in $Artifacts) {
    if (!(Test-Path $File)) {
        throw "Missing required artifact: $File"
    }
    Write-Host "  OK: $File" -ForegroundColor Green
}

# 6. Initialize Git and stage files
Write-Host "[5/7] Preparing Git repository..." -ForegroundColor Yellow

if (!(Test-Path ".git")) {
    git init
    if ($LASTEXITCODE -ne 0) { throw "Git initialization failed." }
}

git branch -M $Branch
if ($LASTEXITCODE -ne 0) { throw "Could not set branch." }

# Avoid staging known sensitive files if they exist
$SensitiveFiles = @(".env", ".env.local", "db.sqlite3")

foreach ($File in $SensitiveFiles) {
    if (Test-Path $File) {
        Write-Host "WARNING: Sensitive file exists: $File" -ForegroundColor Red
    }
}

git add .
if ($LASTEXITCODE -ne 0) { throw "Git add failed." }

Write-Host "`nStaged files:" -ForegroundColor Cyan
git status --short

Write-Host "`nReview the staged files carefully." -ForegroundColor Yellow
Write-Host "Do not publish passwords, patient data, private datasets or secrets."

$Confirmation = Read-Host "Do you authorize the commit and push? Type YES"

if ($Confirmation -cne "YES") {
    Write-Host "Publication cancelled. Your staged files have not been pushed." -ForegroundColor Yellow
    exit
}

# 7. Commit and push
Write-Host "`n[6/7] Creating Git commit..." -ForegroundColor Yellow

git commit -m "Initial release: SPERMAP research application"
if ($LASTEXITCODE -ne 0) {
    throw "Git commit failed. Check your Git identity and staged changes."
}

Write-Host "[7/7] Publishing to GitHub..." -ForegroundColor Yellow

$ExistingRemote = git remote get-url origin 2>$null

if ($LASTEXITCODE -eq 0) {
    git remote set-url origin $RepositoryUrl
} else {
    git remote add origin $RepositoryUrl
}

if ($LASTEXITCODE -ne 0) { throw "Could not configure GitHub remote." }

git push -u origin $Branch

if ($LASTEXITCODE -ne 0) {
    throw "Push failed. Check GitHub repository existence and authentication."
}

Write-Host ""
Write-Host "====================================================" -ForegroundColor Green
Write-Host "       SPERMAP SUCCESSFULLY PUBLISHED" -ForegroundColor Green
Write-Host "====================================================" -ForegroundColor Green
Write-Host "Repository: https://github.com/AHB0738/SPERMAP" -ForegroundColor Cyan
Write-Host "Author: Abdelhafedh BEN DAHMANE" -ForegroundColor Cyan
Write-Host "Copyright (c) 2026" -ForegroundColor Cyan
