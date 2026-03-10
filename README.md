# Parkinson's Disease Detection Using Speech Signal in MATLAB

This repository presents a Parkinson's disease detection system using speech signal analysis developed in MATLAB. 
In this project, speech features are extracted from voice recordings and then classified using different machine learning models
to distinguish between healthy subjects and patients with Parkinson's disease.

## Overview

Parkinson's disease affects motor control, and one of its early symptoms can appear in a person's speech. 
Variations in voice characteristics such as **jitter**, **shimmer**, and MFCCs can be used to 
identify patterns associated with Parkinson’s disease.

This project follows a standard machine learning pipeline:

1. Acquire speech signals
2. Extract relevant speech features
3. Prepare training and testing datasets
4. Train multiple machine learning classifiers
5. Evaluate and compare classification performance
6. Detect Parkinson’s disease from speech signals automatically

The entire implementation is carried out in **MATLAB**.

## Features Extracted

The project uses speech signal processing techniques to extract important acoustic features, including:

- Jitter
- Shimmer
- Zero-crossing rate
- MFCCs

These extracted features are used as inputs to the machine learning models.

## Machine Learning Models Used

- Logistic Regression
- Naive Bayes
- Random Forest
- Support Vector Machine (SVM)
- K-Nearest Neighbors (KNN)
- Neural Network
- Linear Discriminant Analysis (LDA)
- Ensemble Learning

## Repository Contents

### Dataset Files
- `healthytrain.xlsx` – training dataset for healthy speech samples
- `healthytest.xlsx` – testing dataset for healthy speech samples
- `patienttrain.xlsx` – training dataset for Parkinson’s patient speech samples
- `patienttest.xlsx` – testing dataset for Parkinson’s patient speech samples

### Audio File
- `ID34_pd_2_0_0_04.wav` – sample speech signal/audio file

### MATLAB Session File
- `ClassificationLearnerSession.mat` – saved MATLAB Classification Learner session

### Feature Extraction / Utility Files
- `ashik_audio`
- `cal_jitter`
- `cal_shimmer`
- `cal_zerocross`
- `feature_testing`
- `confMatrix`
- `costFunction`
- `graddes`
- `sigmoid`

### Classification Model Files
- `logistic_regression`
- `naive_bayes`
- `random_forest`
- `svm`
- `knn`
- `neural_network`
- `Linear_Discriminant_Analysis`
- `ensemble_learning`

### Testing / Prediction Files
- `individual_test`
- `INDIVIDUAL_TESTING`
- `Test_Audio`

## How to Run

1. Open the project in **MATLAB**.
2. Load the training and testing datasets.
3. Run the feature extraction scripts if features need to be generated from raw speech signals.
4. Train the classifiers using the provided model files or the MATLAB Classification Learner app.
5. Test the trained model using the test datasets or sample audio file.
6. Evaluate the results using the confusion matrix and classification outputs.

## Author

**Md Muktadir Hasan**
