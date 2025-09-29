import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const CustomerHomePage());
}

class CustomerHomePage extends StatelessWidget {
  const CustomerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const MatatuBookingScreen(),
    );
  }
}

class MatatuBookingScreen extends StatefulWidget {
  const MatatuBookingScreen({super.key});

  @override
  State<MatatuBookingScreen> createState() => _MatatuBookingScreenState();
}

class _MatatuBookingScreenState extends State<MatatuBookingScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Sacco> filteredSaccos = List.from(saccos);
  List<Booking> bookingHistory = [];

  @override
  void initState() {
    super.initState();
    // Sample booking history
    bookingHistory = [
      Booking(
        vehicle: saccos[0].vehicles[0],
        bookingTime: DateTime.now().subtract(const Duration(days: 2)),
        status: 'Completed',
        paymentMethod: 'M-Pesa',
      ),
      Booking(
        vehicle: saccos[1].vehicles[1],
        bookingTime: DateTime.now().subtract(const Duration(days: 1)),
        status: 'Cancelled',
        paymentMethod: 'Credit Card',
      ),
    ];
  }

  void _filterSaccos(String query) {
    setState(() {
      filteredSaccos = saccos.where((sacco) {
        final saccoName = sacco.name.toLowerCase();
        final vehicleRoutes = sacco.vehicles
            .map((vehicle) => vehicle.route.toLowerCase())
            .join(' ');
        return saccoName.contains(query.toLowerCase()) ||
            vehicleRoutes.contains(query.toLowerCase());
      }).toList();
    });
  }

  void _addToHistory(Booking booking) {
    setState(() {
      bookingHistory.insert(0, booking);
    });
  }

  void _cancelBooking(int index) {
    setState(() {
      bookingHistory[index].status = 'Cancelled';
      bookingHistory[index].cancellationTime = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Matatu Booking"),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_bus), text: "Available"),
              Tab(icon: Icon(Icons.history), text: "History"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Available Matatus Tab
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search routes or Saccos...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: _filterSaccos,
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: filteredSaccos
                        .map((sacco) => SaccoCard(
                              sacco: sacco,
                              onBook: _addToHistory,
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
            // Booking History Tab
            BookingHistoryScreen(
              history: bookingHistory,
              onCancel: _cancelBooking,
            ),
          ],
        ),
      ),
    );
  }
}

class SaccoCard extends StatelessWidget {
  final Sacco sacco;
  final Function(Booking) onBook;

  const SaccoCard({
    super.key,
    required this.sacco,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: const Icon(Icons.directions_bus, color: Colors.blue),
        title: Text(sacco.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Customer Service: ${sacco.customerService}"),
        children: sacco.vehicles.map((vehicle) => VehicleTile(
          vehicle: vehicle,
          onBook: onBook,
        )).toList(),
      ),
    );
  }
}

class VehicleTile extends StatelessWidget {
  final Vehicle vehicle;
  final Function(Booking) onBook;

  const VehicleTile({
    super.key,
    required this.vehicle,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: vehicle.availableSeats > 3 ? Colors.green : Colors.orange,
        child: Text(vehicle.availableSeats.toString(), style: const TextStyle(color: Colors.white)),
      ),
      title: Text("${vehicle.route} - KES ${vehicle.price}"),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Driver: ${vehicle.driverName} (${vehicle.driverPhone})"),
          Text("Plate: ${vehicle.numberPlate}"),
          Text("Seats Left: ${vehicle.availableSeats}"),
          Text("Departure: ${vehicle.departureTime}"),
          GestureDetector(
            onTap: () => _launchUrl(vehicle.liveLocationUrl),
            child: const Text(
              "Track Location",
              style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  icon: const Icon(Icons.book_online, size: 18),
                  label: const Text("Book Now"),
                  onPressed: () => _showBookingDialog(context),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextButton.icon(
                  icon: const Icon(Icons.info_outline, size: 18),
                  label: const Text("Details"),
                  onPressed: () => _showVehicleDetails(context),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  void _showBookingDialog(BuildContext context) {
    String selectedPayment = 'M-Pesa';
    
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text("Confirm Booking"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Route: ${vehicle.route}"),
                  Text("Price: KES ${vehicle.price}"),
                  Text("Departure: ${vehicle.departureTime}"),
                  const SizedBox(height: 16),
                  const Text("Select Payment Method:"),
                  DropdownButton<String>(
                    value: selectedPayment,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: 'M-Pesa', child: Text('M-Pesa')),
                      DropdownMenuItem(value: 'Credit Card', child: Text('Credit Card')),
                      DropdownMenuItem(value: 'PayPal', child: Text('PayPal')),
                      DropdownMenuItem(value: 'Cash', child: Text('Cash on Board')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedPayment = value!;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    final booking = Booking(
                      vehicle: vehicle,
                      bookingTime: DateTime.now(),
                      status: 'Confirmed',
                      paymentMethod: selectedPayment,
                    );
                    onBook(booking);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Booking confirmed successfully!")),
                    );
                  },
                  child: const Text("Confirm Payment"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showVehicleDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(vehicle.route),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Sacco: ${vehicle.driverName}"),
            Text("Price: KES ${vehicle.price}"),
            Text("Plate: ${vehicle.numberPlate}"),
            Text("Seats: ${vehicle.availableSeats} available"),
            Text("Departure: ${vehicle.departureTime}"),
            const SizedBox(height: 8),
            const Text("Safety Features:", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("• Seat belts"),
            const Text("• Speed governor"),
            const Text("• First aid kit"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }
}

class BookingHistoryScreen extends StatelessWidget {
  final List<Booking> history;
  final Function(int) onCancel;

  const BookingHistoryScreen({
    super.key,
    required this.history,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return history.isEmpty
        ? const Center(child: Text("No booking history yet"))
        : ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: history.length,
            itemBuilder: (context, index) {
              final booking = history[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.directions_bus, color: Colors.blue),
                  title: Text(booking.vehicle.route),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("KES ${booking.vehicle.price} • ${booking.paymentMethod}"),
                      Text("Booked on: ${_formatDate(booking.bookingTime)}"),
                      if (booking.cancellationTime != null)
                        Text("Cancelled on: ${_formatDate(booking.cancellationTime!)}"),
                    ],
                  ),
                  trailing: Chip(
                    label: Text(booking.status),
                    backgroundColor: booking.status == 'Cancelled'
                        ? Colors.grey[300]
                        : Colors.green[100],
                  ),
                  onTap: () => _showBookingDetails(context, booking),
                  onLongPress: booking.status != 'Cancelled'
                      ? () => _showCancelDialog(context, index)
                      : null,
                ),
              );
            },
          );
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }

  void _showBookingDetails(BuildContext context, Booking booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Booking Details"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Route: ${booking.vehicle.route}"),
            Text("Price: KES ${booking.vehicle.price}"),
            Text("Payment: ${booking.paymentMethod}"),
            Text("Status: ${booking.status}"),
            Text("Booked on: ${_formatDate(booking.bookingTime)}"),
            if (booking.cancellationTime != null)
              Text("Cancelled on: ${_formatDate(booking.cancellationTime!)}"),
            const SizedBox(height: 16),
            const Text("Vehicle Details:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("Driver: ${booking.vehicle.driverName}"),
            Text("Contact: ${booking.vehicle.driverPhone}"),
            Text("Plate: ${booking.vehicle.numberPlate}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Cancel Booking"),
        content: const Text("Are you sure you want to cancel this booking?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () {
              onCancel(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Booking cancelled successfully")),
              );
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }
}

// Data Models
class Sacco {
  final String name;
  final String customerService;
  final List<Vehicle> vehicles;

  Sacco({
    required this.name,
    required this.customerService,
    required this.vehicles,
  });
}

class Vehicle {
  final String route;
  final int price;
  final String driverName;
  final String driverPhone;
  final String numberPlate;
  final int availableSeats;
  final String departureTime;
  final String liveLocationUrl;

  Vehicle({
    required this.route,
    required this.price,
    required this.driverName,
    required this.driverPhone,
    required this.numberPlate,
    required this.availableSeats,
    required this.departureTime,
    required this.liveLocationUrl,
  });
}

class Booking {
  final Vehicle vehicle;
  final DateTime bookingTime;
  String status;
  final String paymentMethod;
  DateTime? cancellationTime;

  Booking({
    required this.vehicle,
    required this.bookingTime,
    required this.status,
    required this.paymentMethod,
    this.cancellationTime,
  });
}

// Sample Data
final List<Sacco> saccos = [
  Sacco(
    name: "Menya Sacco",
    customerService: "+254700111222",
    vehicles: List.generate(5, (i) => Vehicle(
      route: "Nairobi - Meru",
      price: 700 + i * 50,
      driverName: "Driver Menya ${i + 1}",
      driverPhone: "+25471000000${i + 1}",
      numberPlate: "KAA ${100 + i}A",
      availableSeats: 10 - i,
      departureTime: "${8 + i}:00 AM",
      liveLocationUrl: "https://maps.google.com?q=-0.1${i}23,37.6543${i}"
    )),
  ),
  Sacco(
    name: "Maua Shark",
    customerService: "+254700333444",
    vehicles: List.generate(5, (i) => Vehicle(
      route: "Nairobi - Maua",
      price: 800 + i * 60,
      driverName: "Driver Shark ${i + 1}",
      driverPhone: "+25472000000${i + 2}",
      numberPlate: "KBB ${120 + i}B",
      availableSeats: 9 - i,
      departureTime: "${9 + i}:30 AM",
      liveLocationUrl: "https://maps.google.com?q=0.2${i}56,38.7654${i}"
    )),
  ),
  Sacco(
    name: "KenSilver",
    customerService: "+254700555666",
    vehicles: List.generate(5, (i) => Vehicle(
      route: "Nairobi - Kisumu",
      price: 1000 + i * 80,
      driverName: "Driver Ken ${i + 1}",
      driverPhone: "+25473000000${i + 3}",
      numberPlate: "KCC ${140 + i}C",
      availableSeats: 8 - i,
      departureTime: "${10 + i}:15 AM",
      liveLocationUrl: "https://maps.google.com?q=-0.3${i}78,34.8654${i}"
    )),
  ),
  Sacco(
    name: "4NTE",
    customerService: "+254700777888",
    vehicles: List.generate(5, (i) => Vehicle(
      route: "Nairobi - Eldoret",
      price: 1100 + i * 70,
      driverName: "Driver 4NTE ${i + 1}",
      driverPhone: "+25474000000${i + 4}",
      numberPlate: "KDD ${160 + i}D",
      availableSeats: 7 - i,
      departureTime: "${11 + i}:45 AM",
      liveLocationUrl: "https://maps.google.com?q=0.4${i}89,35.9765${i}"
    )),
  ),
];