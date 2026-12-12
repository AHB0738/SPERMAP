
from django import forms


class PredictionForm(forms.Form):

    Age = forms.FloatField(
        min_value=0,
        max_value=100,
        initial=30,
        label="Age (years)"
    )

    Volume_ml = forms.FloatField(
        min_value=0,
        max_value=30,
        initial=3.0,
        label="Volume (mL)"
    )

    Abstinence_days = forms.FloatField(
        min_value=0,
        max_value=30,
        initial=3,
        label="Abstinence (days)"
    )

    Sperm_concentration = forms.FloatField(
        min_value=0,
        max_value=500,
        initial=20,
        label="Sperm concentration (million/mL)"
    )

    Active_Motile_pct = forms.FloatField(
        min_value=0,
        max_value=100,
        initial=35,
        label="Active motility (%)"
    )

    Weakly_Motile_pct = forms.FloatField(
        min_value=0,
        max_value=100,
        initial=15,
        label="Weakly motile (%)"
    )

    Non_Motile_pct = forms.FloatField(
        min_value=0,
        max_value=100,
        initial=50,
        label="Non-motile (%)"
    )

    Morphology_Normal_pct = forms.FloatField(
        min_value=0,
        max_value=100,
        initial=4,
        label="Normal morphology (%)"
    )

    Morphology_Abnormal_pct = forms.FloatField(
        min_value=0,
        max_value=100,
        initial=96,
        label="Abnormal morphology (%)"
    )

    Pus_cells_per_HPF = forms.FloatField(
        min_value=0,
        initial=1,
        label="Pus cells / HPF"
    )

    Epithelial_cells_per_HPF = forms.FloatField(
        min_value=0,
        initial=1,
        label="Epithelial cells / HPF"
    )

    RBC_per_HPF = forms.FloatField(
        min_value=0,
        initial=0,
        label="Red blood cells / HPF"
    )

    Collection_method = forms.ChoiceField(
        choices=[
            ("coitus", "Coitus"),
            ("masturbation", "Masturbation"),
            ("masturbation/coitus", "Masturbation / Coitus"),
        ],
        initial="masturbation",
        label="Collection method"
    )
