from django.contrib import admin
from .models import BarberService, Appointment

@admin.register(BarberService)
class BarberServiceAdmin(admin.ModelAdmin):
    list_display = ('name', 'price') 
    search_fields = ('name',)

@admin.register(Appointment)
class AppointmentAdmin(admin.ModelAdmin):
    list_display = ('customer_name', 'service', 'date')
    list_filter = ('date', 'service')