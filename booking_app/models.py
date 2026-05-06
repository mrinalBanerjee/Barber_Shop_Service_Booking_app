from django.db import models

class BarberService(models.Model):
    name = models.CharField(max_length=100)
    price = models.IntegerField()

    def __str__(self):
        return self.name


class Appointment(models.Model):
    customer_name = models.CharField(max_length=100)
    service = models.ForeignKey(BarberService, on_delete=models.CASCADE)
    date = models.DateTimeField()

    def __str__(self):
        return self.customer_name