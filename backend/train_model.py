import pandas as pd
import joblib
from sklearn.model_selection import (
    train_test_split
)
from sklearn.ensemble import (
    RandomForestClassifier,
    VotingClassifier,
)
from sklearn.metrics import (
    accuracy_score,
)
from xgboost import XGBClassifier
from utils.feature_extractor import (
    extract_features
)

df = pd.read_csv(
    "datasets/malicious_phish.csv"
)

df["type"] = df["type"].map({
    "benign": 0,
    "phishing": 1,
    "malware": 1,
    "defacement": 1,
})

X = df["url"].apply(
    extract_features
)

X = pd.DataFrame(
    X.tolist(),
    columns=[
        "url_length",
        "has_https",
        "dot_count",
        "dash_count",
        "slash_count",
        "digit_count",
        "suspicious_keyword",
        "has_ip",
        "subdomain_count",
    ]
)
y = df["type"]

#split
X_train, X_test, y_train, y_test = (
    train_test_split(
        X,
        y,
        test_size=0.2,
        random_state=42,
    )
)

#random forest
rf = RandomForestClassifier(
    n_estimators=50,
    max_depth=10,
    class_weight="balanced",
    random_state=42,
)

#xgboost
xgb = XGBClassifier(
    n_estimators=50,
    max_depth=6,
    learning_rate=0.1,
    eval_metric="logloss",
    random_state=42,
)

#voting classifier
model = VotingClassifier(
    estimators=[
        ("rf", rf),
        ("xgb", xgb),
    ],
    voting="soft",
)

#train
model.fit(
    X_train,
    y_train,
)

#evaluate
y_pred = model.predict(X_test)

accuracy = accuracy_score(
    y_test,
    y_pred,
)

print(
    f"Accuracy: {accuracy:.4f}"
)

joblib.dump(
    model,
    "model.pkl",
)

print("save")