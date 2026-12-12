import json
from functools import lru_cache
from pathlib import Path

import joblib
import pandas as pd
from django.conf import settings

from .features import FEATURES, CLASSES


ARTIFACT_DIR = (
    settings.BASE_DIR / "ml_model" / "artifacts"
)

MODEL_PATH = ARTIFACT_DIR / "spermap_rf_pipeline.joblib"
METADATA_PATH = ARTIFACT_DIR / "model_metadata.json"
FEATURES_PATH = ARTIFACT_DIR / "feature_names.json"


class ModelNotReady(Exception):
    pass


@lru_cache(maxsize=1)
def load_model():

    required = [
        MODEL_PATH,
        METADATA_PATH,
        FEATURES_PATH,
    ]

    missing = [
        p.name for p in required if not p.exists()
    ]

    if missing:
        raise ModelNotReady(
            "Missing artifact files: " + ", ".join(missing)
        )

    try:
        model = joblib.load(MODEL_PATH)

        metadata = json.loads(
            METADATA_PATH.read_text(encoding="utf-8")
        )

        feature_data = json.loads(
            FEATURES_PATH.read_text(encoding="utf-8")
        )

        if isinstance(feature_data, dict):
            feature_names = (
                feature_data.get("features")
                or feature_data.get("feature_names")
            )
        else:
            feature_names = feature_data

        if not isinstance(feature_names, list):
            raise ModelNotReady(
                "Invalid feature_names.json format."
            )

        if feature_names != FEATURES:
            raise ModelNotReady(
                "Feature names or order do not match "
                "the SPERMAP input schema."
            )

        if not hasattr(model, "predict"):
            raise ModelNotReady(
                "The artifact does not contain a prediction model."
            )

        return model, metadata

    except ModelNotReady:
        raise
    except Exception as exc:
        raise ModelNotReady(
            f"Model loading error: {exc}"
        ) from exc


def predict_dataframe(frame):

    model, metadata = load_model()

    missing = [
        feature
        for feature in FEATURES
        if feature not in frame.columns
    ]

    if missing:
        raise ValueError(
            "Missing columns: " + ", ".join(missing)
        )

    X = frame[FEATURES].copy()

    predictions = model.predict(X)

    result = frame.copy()
    result["SPERMAP_prediction"] = predictions

    if hasattr(model, "predict_proba"):

        probabilities = model.predict_proba(X)

        classifier = model

        if hasattr(model, "named_steps"):
            for step in reversed(
                list(model.named_steps.values())
            ):
                if hasattr(step, "classes_"):
                    classifier = step
                    break

        labels = getattr(
            classifier,
            "classes_",
            CLASSES
        )

        for index, label in enumerate(labels):
            result[
                f"Probability_{label}"
            ] = probabilities[:, index]

        result["Prediction_confidence"] = (
            probabilities.max(axis=1)
        )

    return result


def model_status():

    try:
        model, metadata = load_model()

        classifier = model

        if hasattr(model, "named_steps"):
            for step in reversed(
                list(model.named_steps.values())
            ):
                if hasattr(step, "classes_"):
                    classifier = step
                    break

        return {
            "ready": True,
            "metadata": metadata,
            "classes": list(
                getattr(classifier, "classes_", CLASSES)
            ),
            "trees": getattr(
                classifier, "n_estimators", "Not available"
            ),
        }

    except ModelNotReady as exc:

        return {
            "ready": False,
            "error": str(exc),
            "classes": CLASSES,
            "trees": "—",
        }
