import 'package:flutter/material.dart';

class StyleHubBooking extends StatefulWidget {
  @override
  _StyleHubBookingState createState() => _StyleHubBookingState();
}

class _StyleHubBookingState extends State<StyleHubBooking> {
  String selectedTime = "11:00 AM";
  int selectedDateIndex = 0;

  final List<String> times = ["09:00 AM", "10:00 AM", "11:00 AM", "12:00 PM", "01:00 PM", "02:00 PM"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(title: Text("Style Hub"), centerTitle: true, backgroundColor: Colors.white, elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shop Header Image
            Container(height: 200, width: double.infinity, color: Colors.grey[300], child: Icon(Icons.store, size: 50)),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Style Hub", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text("Sakchi, Jamshedpur", style: TextStyle(color: Colors.grey)),
                  
                  SizedBox(height: 20),
                  Text("Select Date", style: TextStyle(fontWeight: FontWeight.bold)),
                  Container(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) => _buildDateCard(index),
                    ),
                  ),

                  SizedBox(height: 20),
                  Text("Select Time Slot", style: TextStyle(fontWeight: FontWeight.bold)),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 2.5, mainAxisSpacing: 10, crossAxisSpacing: 10),
                    itemCount: times.length,
                    itemBuilder: (context, index) => _buildTimeChip(times[index]),
                  ),

                  SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF6B423F), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      onPressed: () {}, // Trigger Django service here
                      child: Text("Confirm Booking", style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateCard(int index) {
    bool isSelected = selectedDateIndex == index;
    return GestureDetector(
      onTap: () => setState(() => selectedDateIndex = index),
      child: Container(
        width: 60,
        margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF6B423F) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Mon", style: TextStyle(color: isSelected ? Colors.white : Colors.grey)),
            Text("${20 + index}", style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeChip(String time) {
    bool isSelected = selectedTime == time;
    return GestureDetector(
      onTap: () => setState(() => selectedTime = time),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF6B423F) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Text(time, style: TextStyle(color: isSelected ? Colors.white : Colors.black)),
      ),
    );
  }
}