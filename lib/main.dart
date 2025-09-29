import 'package:flutter/material.dart';
import 'AdminHomePage.dart';
import 'CustomerHomePage.dart';

void main() {
  runApp(MatatuSaccoApp());
}

class MatatuSaccoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Matatu SACCO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 54),
            textStyle: TextStyle(fontSize: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: UserSelectionPage(),
    );
  }
}

class UserSelectionPage extends StatefulWidget {
  @override
  _UserSelectionPageState createState() => _UserSelectionPageState();
}

class _UserSelectionPageState extends State<UserSelectionPage> {
  final TextEditingController _passwordController = TextEditingController();

  void _validateAdminPassword() {
    final password = _passwordController.text.trim();
    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Password cannot be empty')),
      );
      return;
    }

    if (password == '5224') {
      _passwordController.clear(); // Clear the password field
      Navigator.of(context).pop(); // Close dialog
      _navigateToPage(context, AdminHomePage());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Incorrect password')),
      );
    }
  }

  void _showAdminDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Admin Login'),
        content: TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: InputDecoration(
            hintText: 'Enter admin password',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            child: Text('CANCEL'),
            onPressed: () {
              _passwordController.clear(); // Clear password on cancel
              Navigator.of(context).pop();
            },
          ),
          ElevatedButton(
            child: Text('CONTINUE'),
            onPressed: _validateAdminPassword,
          ),
        ],
      ),
    );
  }

  void _navigateToPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;

          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

          return SlideTransition(position: animation.drive(tween), child: child);
        },
        transitionDuration: Duration(milliseconds: 300),
      ),
    );
  }

  Widget _buildRoleButton(String label, IconData icon, Color color, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 24),
      label: Text(label, style: TextStyle(fontSize: 18)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 16),
        minimumSize: Size(double.infinity, 54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Matatu SACCO'),
        leading: Icon(Icons.directions_bus),
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/bus.jpg', // Ensure this asset exists in your pubspec.yaml
              height: 120,
              width: 120,
              semanticLabel: 'Bus icon representing the Matatu SACCO',
            ),
            SizedBox(height: 32),
            Text(
              "Welcome",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green[800]),
            ),
            SizedBox(height: 8),
            Text(
              "Select your role to continue",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 32),
            _buildRoleButton("Administrator", Icons.admin_panel_settings, Colors.green, _showAdminDialog),
            SizedBox(height: 16),
            _buildRoleButton("Passenger", Icons.person_outline, Colors.blueGrey, () {
              _navigateToPage(context, CustomerHomePage());
            }),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }
}