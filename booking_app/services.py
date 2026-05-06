from .models import BarberShop

def get_nearby_shops(location_query):
    """
    Business logic to filter shops based on a specific city 
    like 'Jamshedpur' as seen in your design.
    """
    return BarberShop.objects.filter(address__icontains=location_query)

def get_shop_details(shop_id):
    return BarberShop.objects.prefetch_related('services').get(id=shop_id)