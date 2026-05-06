import 'package:flutter/material.dart';
import 'booking_screen.dart';

// Yeh global variable hai jo pure app mein kahin bhi use ho sakta hai
final String apiUrl = "http://10.0.2.2:8000/api/services/"; 

void main() {
  runApp(BarberShopApp());
}

class BarberShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Debug tag hatane ke liye
      title: 'Barber Shop Booking',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
     home: StyleHubBooking(),
    );
  }
}