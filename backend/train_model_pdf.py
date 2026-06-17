import pandas as pd
import joblib
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score
from sklearn.ensemble import (
    RandomForestClassifier,
    VotingClassifier
)
from xgboost import XGBClassifier

df = pd.read_csv(
    "datasets/PDFMalware2022.csv"
)

print(
    f"Total Data Awal: {len(df)}"
)

df = df.dropna(
    subset=["Class"]
)

df["Class"] = (
    df["Class"]
    .astype(str)
    .str.strip()
)

df = df[
    df["Class"].isin([
        "Benign",
        "Malicious"
    ])
]

df = df.drop(
    columns=["Fine name"],
    errors="ignore"
)

#label encoding
df["Class"] = df["Class"].map({
    "Benign": 0,
    "Malicious": 1
})

# fiture label
X = df.drop(
    columns=["Class"]
)

y = df["Class"]

# convert all fiture
for col in X.columns:
    X[col] = pd.to_numeric(
        X[col],
        errors="coerce"
    )

X = X.fillna(0)

# split data
X_train, X_test, y_train, y_test = (
    train_test_split(
        X,
        y,
        test_size=0.2,
        random_state=42,
        stratify=y
    )
)

# random forest
rf = RandomForestClassifier(
    n_estimators=100,
    max_depth=15,
    random_state=42,
    n_jobs=-1
)

# xgboost
xgb = XGBClassifier(
    n_estimators=100,
    max_depth=6,
    learning_rate=0.1,
    eval_metric="logloss",
    random_state=42
)

# voting classifier
model = VotingClassifier(
    estimators=[
        ("rf", rf),
        ("xgb", xgb)
    ],
    voting="soft"
)

# train model
model.fit(
    X_train,
    y_train
)

# evaluate
y_pred = model.predict(
    X_test
)

accuracy = accuracy_score(
    y_test,
    y_pred
)

print(
    f"\nAccuracy: {accuracy:.4f}"
)

joblib.dump(
    model,
    "pdf_model.pkl"
)
print("\nsave")