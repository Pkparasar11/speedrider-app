import 'package:flutter/material.dart';
import 'map_screen.dart'; //

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Logo & Status
              Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  children: [
                    Icon(Icons.speed, size: 80, color: Colors.white),
                    SizedBox(height: 20),
                    Text(
                      '🚀 SPEEDRIDER',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Ready for your ride?',
                      style: TextStyle(fontSize: 18, color: Colors.white70),
                    ),
                  ],
                ),
              ),

              // Live Status Cards
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        color: Colors.white.withOpacity(0.2),
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Icon(Icons.location_on,
                                  color: Colors.yellow, size: 30),
                              Text('Live GPS',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16)),
                              Text('Active',
                                  style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Card(
                        color: Colors.white.withOpacity(0.2),
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Icon(Icons.security,
                                  color: Colors.blue, size: 30),
                              Text('RTO Verified',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16)),
                              Text('100% Safe',
                                  style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),

              // BIG Action Buttons
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // 🗺️ LIVE MAPS
                      SizedBox(
                        width: double.infinity,
                        height: 80,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => MapScreen()),
                            );
                          },
                          icon: Icon(Icons.map, size: 35, color: Colors.white),
                          label: Text(
                            '🗺️ LIVE GPS TRACKING',
                            style: TextStyle(
                                fontSize: 22,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            elevation: 10,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // Book Ride
                      SizedBox(
                        width: double.infinity,
                        height: 80,
                        child: ElevatedButton.icon(
                          onPressed: () => _showRideOptions(context),
                          icon: Icon(Icons.motorcycle,
                              size: 35, color: Colors.white),
                          label: Text(
                            '🏍️🚗 BOOK RIDE NOW',
                            style: TextStyle(
                                fontSize: 22,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[600],
                            elevation: 10,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // Driver Login
                      SizedBox(
                        width: double.infinity,
                        height: 70,
                        child: OutlinedButton.icon(
                          onPressed: () => print('👨‍💼 DRIVER LOGIN'),
                          icon:
                              Icon(Icons.person, size: 30, color: Colors.white),
                          label: Text(
                            '👨‍💼 DRIVER LOGIN',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.white, width: 2),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // SOS Bottom
              Padding(
                padding: EdgeInsets.all(30),
                child: SizedBox(
                  width: double.infinity,
                  height: 70,
                  child: ElevatedButton.icon(
                    onPressed: () => print('🚨 SOS ACTIVATED!'),
                    icon: Icon(Icons.sos, size: 35, color: Colors.white),
                    label: Text(
                      '🚨 EMERGENCY SOS',
                      style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[800],
                      elevation: 15,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRideOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Choose Ride',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 30),
              ListTile(
                leading:
                    Icon(Icons.two_wheeler, color: Colors.orange, size: 40),
                title: Text('Bike (₹15/km)', style: TextStyle(fontSize: 20)),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () => print('🏍️ BIKE SELECTED'),
              ),
              ListTile(
                leading: Icon(Icons.local_taxi, color: Colors.red, size: 40),
                title: Text('Car (₹35/km)', style: TextStyle(fontSize: 20)),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () => print('🚗 CAR SELECTED'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
