from rest_framework import serializers
from .models import BarberShop

class BarberShopSerializer(serializers.ModelSerializer):
    class Meta:
        model = BarberShop
        fields = ['id', 'name', 'address', 'rating', 'review_count', 'image']