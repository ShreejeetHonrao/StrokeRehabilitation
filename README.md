# Classification Models for Stroke Rehabilitation

## Table of Contents
1. [Overview](#overview)
2. [Project Structure](#project-structure)
3. [Data Description](#data-description)
4. [Environment Setup](#environment-setup)
5. [Usage Instructions](#usage-instructions)
6. [Dependencies](#dependencies)

---

## Overview
This repository contains a case study that focuses on applying machine learning and deep learning techniques for **motor imagery classification**, specifically distinguishing between right-hand and left-hand movements based on EEG signals.
The aim is to develop models that can classify brain activity patterns, that can used for neuro rehabilitation (for example stroke patients). The project can serve as a foundation for more complex binary or multiclass classification tasks.

---

## Project Structure
Below is the directory structure of this project:

```
.
├── data/
│   ├── features/             # Results to share between jupyter notebooks
│   ├── sourcedata/           # Raw data and metadata
│       ├── edf/                                # Preprocessed EEG data in EDF format
│       ├── mat/                                # Raw EEG data in MATLAB format
│       ├── participants.json                   # Participant metadata (JSON format)
│       ├── participants.tsv                    # Participant metadata (Tabular format)
│       ├── task-motor-imagery_channels.tsv     # Channel information
│       ├── task-motor-imagery_coordsystem.json # Coordinate system metadata
│       ├── task-motor-imagery_eeg.json         # EEG task information
│       ├── task-motor-imagery_electrodes.tsv   # Electrode data
│       ├── task-motor-imagery_events.json      # Event metadata
│       ├── task-motor-imagery_events.tsv       # Event markers
│
├── notebooks/                # Jupyter notebooks
│   ├── 01_data_analysis.ipynb         # Data exploration and analysis
│   ├── 02_feature_extraction.ipynb    # Feature extraction workflows
│   ├── 03_model_training.ipynb        # Machine learning model training
│   ├── 04_neural_network_models.ipynb # Deep learning model training
│
├── Dockerfile                # Dockerfile
├── environment.yml           # Conda environment configuration
```

---

## Data Description

Source of the dataset: https://figshare.com/articles/dataset/EEG_datasets_of_stroke_patients/21679035  
The edf files of this dataset had some corrupted header. This was fixed by using [EDFBrowser](https://www.teuniz.net/edfbrowser/).

The EEG data used in this project has the following dimensions:
- **50 Patients × 40 Trials × 33 Channels × 4000 Time Samples**

### **Sourcedata Directory**
The `data/sourcedata` directory includes:
- **EDF Files:** Raw EEG recordings
- **MAT Files:** MATLAB-compatible preprocessed data
- **Metadata Files:** Channel, electrode, event, and participant information in TSV/JSON formats

### **Features**
The `data/features` directory contains data which will be produced and reused by the different jupyter notebooks:
- **01_data.npz:** Raw feature data
- **02_features_all.pkl:** All extracted features
- **02_features_scaled.pkl:** Scaled feature data
- **02_features.npz:** Contains key arrays used for training and evaluation:
  - `patients_triallabels`: Trial labels associated with each patient (right-hand vs left-hand)
  - `csp_features_flat`: Flattened CSP (Common Spatial Pattern) features for the training set
  - `csp_features_test_flat`: Flattened CSP features for the test set
  - `csp_label_train`: Labels corresponding to the training CSP features
  - `csp_label_test`: Labels corresponding to the test CSP features

---

## Environment Setup

To set up the development environment, you can choose between running on your host machine or in a docker container. Running native on the host machine
supports using gpu for tensorflow. Follow the steps described for the variant you choose.

### Running native on host machine

1. Ensure that [Conda](https://docs.conda.io/en/latest/) is installed on your system.
2. Set the working directory to the root of this repository.
3. Create a new Conda environment named `strokerehabilitation` using the provided `environment.yml` file:
   ```
   conda env create --file=environment.yml
   ```
4. Activate the environment:
   ```
   conda activate strokerehabilitation
   ```

For **GPU support** refer to [TensorFlow Documentation](https://www.tensorflow.org/install/pip#step-by-step_instructions).

### Running in Docker Container

1. Ensure that [Docker](https://www.docker.com/) is installed on your system.
2. Set the working directory to the root of this repository.
3. Build the dockerfile
    ```
    docker build -t strokerehabilitation .
    ```
4. Run docker container
    ```
    docker run -i -t -p 8888:8888 strokerehabilitation
    ```

---

## Usage Instructions

### 1. Data Exploration
Use `01_data_analysis.ipynb` to analyze and visualize raw data.

### 2. Feature Extraction
Use `02_feature_extraction.ipynb` to extract features from the EEG data.

### 3. Machine Learning Models
For machine learning models, use `03_model_training.ipynb`

### 4. Deep Learning Model
For deep learning models, use `04_neural_network_models.ipynb`

---

## Dependencies

The environment is defined in the `environment.yml` file.

Install all dependencies using:
```
conda env create --file=environment.yml
```