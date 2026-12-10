# Predicting Intervention in Child Welfare

**ENSF 611 — Machine Learning for Software Engineers**  
**Group 13 — Cortex**

This repository contains coursework completed for ENSF 611: Machine Learning for Software Engineers.

## Team Members

- Tegan Warren
- Godfred Nanoa
- Emmanuel Sackey
- Godsfavour Akande
- Muhammad Moinuddin

## Project Overview

This project explores supervised machine learning to classify child welfare intervention needs using case-related, family, institutional, and service-related features. It is an educational investigation, not a system intended for real-world child welfare decisions.

## Dataset

**Dataset:** [Child Welfare Intervention Need Dataset](https://www.kaggle.com/datasets/zara2099/child-welfare-intervention-need-dataset)  
**Source:** Kaggle

The dataset used in the submitted experiment contains:

- 7,000 records
- 55 columns, including 35 numerical features, 19 categorical features, and one target
- 53 predictive input features after excluding the target and `institution_id`
- Four intervention categories

The prediction target is `target_intervention_need_category`.

### Target Categories

1. `No_Immediate_Intervention`
2. `Routine_Support_Needed`
3. `Targeted_Intervention_Needed`
4. `Urgent_Multi_Service_Intervention`

Urgent intervention cases represent approximately 1.81% of the dataset, indicating substantial class imbalance.

### Automatic Dataset Loading

The notebook uses `kagglehub` to download the dataset directly from Kaggle:

```python
path = kagglehub.dataset_download("zara2099/child-welfare-intervention-need-dataset")
```

The downloaded CSV is loaded using pandas. No manual CSV upload is required. Internet access is required for the initial download. KaggleHub may reuse a cached copy on subsequent runs.

The notebook requests the latest dataset version rather than a fixed version, so future dataset updates may affect reproducibility.

## Machine Learning Pipeline

1. Dataset investigation and exploratory data analysis
2. Data preprocessing and stratified train-test splitting
3. Baseline model training and comparison
4. Hyperparameter optimization using GridSearchCV
5. Final evaluation, sensitivity analysis, model interpretation, and limitations

### Preprocessing

- Median imputation and standard scaling for numerical features
- Most-frequent imputation and one-hot encoding for categorical features
- 80/20 stratified train-test split with `random_state=42`
- Scikit-learn pipelines to fit preprocessing within the training workflow
- Exclusion of `institution_id` from predictive features

## Models Evaluated

- Logistic Regression
- K-Nearest Neighbours (KNN)
- Random Forest

Hyperparameters were optimized using five-fold stratified cross-validation with Macro F1-score as the primary tuning metric. Class weighting was used for Logistic Regression and Random Forest to address class imbalance.

## Results

### Tuned Model Performance

| Model | Accuracy | Macro F1 | Macro Recall |
|---|---:|---:|---:|
| Logistic Regression | 0.3929 | **0.3396** | **0.4731** |
| K-Nearest Neighbours | 0.5079 | 0.2909 | 0.2879 |
| Random Forest | **0.5757** | 0.3212 | 0.3204 |

### Final Model Selection

Logistic Regression was selected for further analysis because it achieved the highest test Macro F1-score and Macro Recall among the tuned models, despite Random Forest achieving higher accuracy.

For the urgent intervention category, Logistic Regression achieved:

- Recall: 0.56
- Precision: approximately 0.071
- 14 correctly identified urgent cases out of 25
- 11 missed urgent cases and 184 false positive urgent predictions

These results indicate that the model is not suitable for real-world deployment. The test-set comparison is exploratory; independent validation would be necessary to establish generalization performance after model selection.

## Potential Data Leakage and Sensitivity Analysis

Six service- and intervention-related features were investigated because their availability at prediction time was uncertain. A reduced-feature Logistic Regression model was retrained using the previously selected hyperparameters.

| Configuration | Accuracy | Macro F1 | Urgent Recall |
|---|---:|---:|---:|
| Original feature set | 0.3929 | 0.3396 | 0.56 |
| Reduced feature set | 0.3900 | 0.3376 | 0.56 |

The results were similar, but this does not establish that the dataset is free from leakage. Feature availability at prediction time requires further verification.

## Model Interpretation

Logistic Regression coefficients were examined to understand learned associations with intervention categories. Emotional distress, caregiver stress, and reported safety concerns showed positive associations with the urgent class, while family support network strength and school attendance showed negative associations. These coefficients describe class-specific statistical associations, not causal relationships or evidence of fairness.

## Repository Structure

```text
ENSF-611-machine-learning-for-software-engineers-project/
├── ENSF 611 Project/
│   ├── ENSF 611 Project.pdf
│   └── ENSF611_ProjectProposal.pdf
├── .gitignore
├── child_welfare_intervention_prediction.ipynb
├── README.md
└── requirements.txt
```

## How to Run

### Visual Studio Code / Local Environment

1. Clone the repository:

   ```bash
   git clone https://github.com/ixmmoinuddin/ENSF-611-machine-learning-for-software-engineers-project.git
   cd ENSF-611-machine-learning-for-software-engineers-project
   ```

2. Open the project folder in VS Code. Ensure Python and the VS Code Python and Jupyter extensions are installed.
3. Install the required dependencies from the project root (preferably in a virtual environment):

   ```bash
   python -m pip install -r requirements.txt
   ```

4. Open `child_welfare_intervention_prediction.ipynb` in the repository root.
5. Select the Python kernel where the dependencies were installed.
6. Run all notebook cells sequentially. The dataset is downloaded automatically using KaggleHub. Hyperparameter tuning may take several minutes or longer, depending on available computing resources.

### Google Colab

Open or upload the notebook in Google Colab. If needed, install KaggleHub in a code cell using `%pip install kagglehub` and install any other missing dependencies. Run the notebook sequentially. No manual dataset upload is required.

## Limitations and Ethical Considerations

- Substantial class imbalance makes minority-class prediction challenging.
- Urgent-class precision remains low, despite improved recall.
- Potential prediction-time leakage requires further investigation.
- Institutional and socioeconomic features may encode existing disparities; subgroup fairness has not been established.
- Coefficients represent statistical associations rather than causal effects.
- Generalization to new institutions, regions, or future cases has not been established.

This project is strictly for academic purposes. The models must not replace professional judgment in child welfare decisions. Practical application would require independent validation, fairness assessment, privacy safeguards, and qualified human oversight.
