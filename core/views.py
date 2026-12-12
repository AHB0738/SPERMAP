import io

import pandas as pd
from django.contrib import messages
from django.http import HttpResponse
from django.shortcuts import render

from .forms import PredictionForm
from .ml import (
    ModelNotReady,
    model_status,
    predict_dataframe,
)


def dashboard(request):
    return render(
        request,
        "core/dashboard.html",
        {"summary": model_status()}
    )



def predict(request):
    form = PredictionForm(request.POST or None)
    result = None
    summary = model_status()

    if request.method == "POST" and form.is_valid():

        if not summary["ready"]:
            messages.error(request, summary["error"])

        else:
            try:
                frame = pd.DataFrame([form.cleaned_data])
                output = predict_dataframe(frame)
                row = output.iloc[0]

                probabilities = []

                for key, value in row.items():
                    if key.startswith("Probability_"):
                        label = key.replace("Probability_", "")
                        probabilities.append({
                            "label": label,
                            "value": float(value) * 100
                        })

                probabilities.sort(
                    key=lambda item: item["value"],
                    reverse=True
                )

                confidence = row.get("Prediction_confidence")

                result = {
                    "label": str(row["SPERMAP_prediction"]),
                    "confidence": (
                        float(confidence) * 100
                        if confidence is not None
                        else None
                    ),
                    "probabilities": probabilities,
                }

            except Exception as exc:
                messages.error(request, f"Prediction error: {exc}")

    return render(
        request,
        "core/predict.html",
        {
            "form": form,
            "result": result,
            "summary": summary,
        }
    )



def batch_predict(request):

    summary = model_status()

    if request.method == "POST":

        uploaded = request.FILES.get("csv_file")

        if not uploaded:
            messages.error(request, "Select a CSV file.")

        elif uploaded.size > 10 * 1024 * 1024:
            messages.error(request, "Maximum file size is 10 MB.")

        elif not summary["ready"]:
            messages.error(request, summary["error"])

        else:
            try:
                content = uploaded.read()

                frame = pd.read_csv(
                    io.BytesIO(content)
                )

                if len(frame) > 5000:
                    raise ValueError(
                        "Maximum 5,000 rows per upload."
                    )

                output = predict_dataframe(frame)

                csv_data = output.to_csv(
                    index=False
                ).encode("utf-8-sig")

                response = HttpResponse(
                    csv_data,
                    content_type="text/csv; charset=utf-8"
                )

                response[
                    "Content-Disposition"
                ] = (
                    'attachment; filename="'
                    'spermap_predictions.csv"'
                )

                return response

            except Exception as exc:
                messages.error(request, str(exc))

    return render(
        request,
        "core/batch.html",
        {"summary": summary}
    )


def model_info(request):
    return render(
        request,
        "core/model.html",
        {"summary": model_status()}
    )
