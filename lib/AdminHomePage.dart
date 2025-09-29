import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AdminHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          "Admin Dashboard",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          _NotificationBadge(
            count: 3,
            onPressed: () => _showNotifications(context),
          ),
          IconButton(
            icon: Icon(Iconsax.logout, size: 22),
            tooltip: "Logout",
            onPressed: () => _confirmLogout(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeHeader(context),
            SizedBox(height: 24),
            _buildStatsGrid(),
            SizedBox(height: 24),
            _buildQuickActions(context),
            SizedBox(height: 24),
            _buildRecentBookings(),
            SizedBox(height: 24),
            _buildSystemAlerts(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showQuickAddMenu(context),
        child: Icon(Iconsax.add, size: 28),
        backgroundColor: Colors.blue[600],
        elevation: 2,
      ),
    );
  }

  Widget _buildWelcomeHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome back,",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Admin User",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[900],
                  ),
                ),
              ],
            ),
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.blue[100],
              child: Icon(Iconsax.user, color: Colors.blue[600]),
            ),
          ],
        ),
        SizedBox(height: 16),
        _buildDateCard(),
      ],
    );
  }

  Widget _buildDateCard() {
    final now = DateTime.now();
    final formattedDate = "${_getWeekday(now.weekday)}, ${now.day} ${_getMonth(now.month)} ${now.year}";
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Iconsax.calendar, color: Colors.blue[600], size: 20),
          SizedBox(width: 8),
          Text(
            formattedDate,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.blue[800],
            ),
          ),
          Spacer(),
          Text(
            "${now.hour}:${now.minute.toString().padLeft(2, '0')}",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.blue[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildStatCard(
          title: "Active Matatus",
          value: "12",
          change: "+2%",
          icon: Iconsax.bus,
          color: Colors.green,
          isPositive: true,
        ),
        _buildStatCard(
          title: "Drivers",
          value: "8",
          change: "0%",
          icon: Iconsax.profile_2user,
          color: Colors.blue,
          isPositive: false,
        ),
        _buildStatCard(
          title: "Today's Bookings",
          value: "34",
          change: "+12%",
          icon: Iconsax.receipt,
          color: Colors.orange,
          isPositive: true,
        ),
        _buildStatCard(
          title: "Revenue",
          value: "KSh 42.8K",
          change: "+8%",
          icon: Iconsax.wallet,
          color: Colors.purple,
          isPositive: true,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String change,
    required IconData icon,
    required Color color,
    required bool isPositive,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: isPositive ? Colors.green[50] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isPositive ? Iconsax.arrow_up_2 : Iconsax.arrow_down_1,
                        size: 12,
                        color: isPositive ? Colors.green : Colors.grey,
                      ),
                      SizedBox(width: 2),
                      Text(
                        change,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: isPositive ? Colors.green : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.grey[900],
              ),
            ),
            SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Quick Actions",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.8,
          children: [
            _buildIconActionButton(
              context,
              "Matatus",
              Iconsax.bus,
              Colors.green,
              () => _navigateTo(context, "matatus"),
            ),
            _buildIconActionButton(
              context,
              "Drivers",
              Iconsax.profile_2user,
              Colors.blue,
              () => _navigateTo(context, "drivers"),
            ),
            _buildIconActionButton(
              context,
              "Bookings",
              Iconsax.receipt,
              Colors.orange,
              () => _navigateTo(context, "bookings"),
            ),
            _buildIconActionButton(
              context,
              "Routes",
              Iconsax.map,
              Colors.purple,
              () => _navigateTo(context, "routes"),
            ),
            _buildIconActionButton(
              context,
              "Reports",
              Iconsax.chart,
              Colors.red,
              () => _navigateTo(context, "reports"),
            ),
            _buildIconActionButton(
              context,
              "Payments",
              Iconsax.wallet,
              Colors.teal,
              () => _navigateTo(context, "payments"),
            ),
            _buildIconActionButton(
              context,
              "Users",
              Iconsax.user,
              Colors.indigo,
              () => _navigateTo(context, "users"),
            ),
            _buildIconActionButton(
              context,
              "Settings",
              Iconsax.setting,
              Colors.grey,
              () => _navigateTo(context, "settings"),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIconActionButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentBookings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Recent Bookings",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "View All",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blue[600],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildBookingItem(
                "Nairobi - Meru",
                "John Mwangi",
                "KSh 1,200",
                "10:30 AM",
                Iconsax.bus,
                Colors.green,
                "Confirmed",
                Colors.green,
              ),
              Divider(height: 1, indent: 16, endIndent: 16),
              _buildBookingItem(
                "Nairobi - Kisumu",
                "Sarah Wambui",
                "KSh 1,500",
                "11:45 AM",
                Iconsax.bus,
                Colors.blue,
                "Pending",
                Colors.orange,
              ),
              Divider(height: 1, indent: 16, endIndent: 16),
              _buildBookingItem(
                "Nairobi - Mombasa",
                "David Omondi",
                "KSh 2,300",
                "2:15 PM",
                Iconsax.bus,
                Colors.purple,
                "Completed",
                Colors.green,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBookingItem(
    String route,
    String passenger,
    String price,
    String time,
    IconData icon,
    Color iconColor,
    String status,
    Color statusColor,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        route,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        passenger,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            price,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          SizedBox(height: 4),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
      onTap: () {},
    );
  }

  Widget _buildSystemAlerts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "System Alerts",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildAlertItem(
                "Maintenance Due",
                "KBS 123A requires service",
                Iconsax.warning_2,
                Colors.orange,
              ),
              Divider(height: 1, indent: 16, endIndent: 16),
              _buildAlertItem(
                "New Update Available",
                "Version 2.3.0 ready",
                Iconsax.document_download,
                Colors.blue,
              ),
              Divider(height: 1, indent: 16, endIndent: 16),
              _buildAlertItem(
                "Low Seat Availability",
                "Route 23 has only 2 seats left",
                Iconsax.info_circle,
                Colors.red,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAlertItem(String title, String message, IconData icon, Color color) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        message,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: Icon(Iconsax.arrow_right_3, size: 16, color: Colors.grey[400]),
      onTap: () {},
    );
  }

  void _showQuickAddMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Quick Add",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                childAspectRatio: 1,
                children: [
                  _buildAddOption(Iconsax.bus, "Matatu", Colors.green, () {
                    Navigator.pop(context);
                    _navigateTo(context, "add_matatu");
                  }),
                  _buildAddOption(Iconsax.profile_2user, "Driver", Colors.blue, () {
                    Navigator.pop(context);
                    _navigateTo(context, "add_driver");
                  }),
                  _buildAddOption(Iconsax.map, "Route", Colors.orange, () {
                    Navigator.pop(context);
                    _navigateTo(context, "add_route");
                  }),
                  _buildAddOption(Iconsax.calendar, "Schedule", Colors.purple, () {
                    Navigator.pop(context);
                    _navigateTo(context, "add_schedule");
                  }),
                ],
              ),
              SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel"),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAddOption(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Notifications (3)"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildNotificationItem(
                "New Booking",
                "John Doe booked Route 23",
                "2 mins ago",
                Iconsax.receipt,
                Colors.green,
              ),
              Divider(height: 16),
              _buildNotificationItem(
                "Driver Assigned",
                "Michael to KBS 123A",
                "30 mins ago",
                Iconsax.profile_2user,
                Colors.blue,
              ),
              Divider(height: 16),
              _buildNotificationItem(
                "Maintenance Alert",
                "KBS 456B service due",
                "2 hours ago",
                Iconsax.warning_2,
                Colors.orange,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Dismiss All"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNotificationItem(String title, String message, String time, IconData icon, Color color) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 2),
          Text(
            time,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
      trailing: Icon(Iconsax.more, size: 16, color: Colors.grey[400]),
      onTap: () {},
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Confirm Logout"),
          content: Text("Are you sure you want to log out of your admin account?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[700],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context); // Return to login screen
              },
              child: Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[50],
                foregroundColor: Colors.red,
                elevation: 0,
              ),
            ),
          ],
        );
      },
    );
  }

  void _navigateTo(BuildContext context, String route) {
    // TODO: Implement navigation to different routes
    print("Navigating to $route");
  }

  String _getWeekday(int weekday) {
    switch (weekday) {
      case 1: return "Monday";
      case 2: return "Tuesday";
      case 3: return "Wednesday";
      case 4: return "Thursday";
      case 5: return "Friday";
      case 6: return "Saturday";
      case 7: return "Sunday";
      default: return "";
    }
  }

  String _getMonth(int month) {
    switch (month) {
      case 1: return "January";
      case 2: return "February";
      case 3: return "March";
      case 4: return "April";
      case 5: return "May";
      case 6: return "June";
      case 7: return "July";
      case 8: return "August";
      case 9: return "September";
      case 10: return "October";
      case 11: return "November";
      case 12: return "December";
      default: return "";
    }
  }
}

class _NotificationBadge extends StatelessWidget {
  final int count;
  final VoidCallback onPressed;

  const _NotificationBadge({
    required this.count,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          icon: Icon(Iconsax.notification, size: 22),
          onPressed: onPressed,
        ),
        if (count > 0)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(6),
              ),
              constraints: BoxConstraints(
                minWidth: 14,
                minHeight: 14,
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}