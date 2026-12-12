from django.contrib import admin
from django.urls import path
from core import views

urlpatterns = [
    path("admin/", admin.site.urls),
    path("", views.dashboard, name="dashboard"),
    path("predict/", views.predict, name="predict"),
    path("batch/", views.batch_predict, name="batch"),
    path("model/", views.model_info, name="model"),
]
