import 'package:flutter/material.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Schedule'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Updates'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Header
            Row(
              children: [
                const Icon(Icons.directions_bus, color: Colors.blue, size: 32),
                const SizedBox(width: 8),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("SafeRide", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 2),
                    Text("Parent Dashboard", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage("https://randomuser.me/api/portraits/women/10.jpg"),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Map placeholder (replace with real map later)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 200,
                color: Colors.grey.shade200,
                child: const Center(
                  child: Icon(Icons.map, size: 58, color: Colors.blue),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Bus arrival info
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFE9F5EF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: const [
                  Icon(Icons.location_on, color: Colors.green),
                  SizedBox(width: 8),
                  Text("Bus arriving in ", style: TextStyle(fontSize: 16)),
                  SizedBox(width: 4),
                  Text("5 minutes", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                  Spacer(),
                  Icon(Icons.refresh, color: Colors.grey),
                ],
              ),
            ),

            // Student Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage("https://randomuser.me/api/portraits/women/12.jpg"),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Emma Johnson", style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Grade 3-B • Route #42", style: TextStyle(color: Colors.grey)),
                        SizedBox(height: 8),
                        Text("Driver: Mr. Thomas", style: TextStyle(fontSize: 12)),
                        Text("Bus ID: SB-1042", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  TextButton(onPressed: () {}, child: const Text("Call")),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Recent Updates
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Recent Updates", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text("View All", style: TextStyle(color: Colors.blue)),
              ],
            ),

            const SizedBox(height: 12),

            _buildUpdateTile(
              icon: Icons.info_outline,
              color: Colors.orange,
              title: "Slight Delay",
              subtitle: "Bus is running 5 minutes behind schedule due to traffic.",
              time: "10:15 AM",
            ),
            _buildUpdateTile(
              icon: Icons.directions_bus,
              color: Colors.green,
              title: "Journey Started",
              subtitle: "Bus has departed from school and is on its way.",
              time: "8:05 AM",
            ),
            _buildUpdateTile(
              icon: Icons.check_circle_outline,
              color: Colors.blue,
              title: "Emma Boarded",
              subtitle: "Emma boarded the bus at 7:45 AM.",
              time: "7:45 AM",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpdateTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade100),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(color: Color(0x0F000000), blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(backgroundColor: color.withOpacity(0.12), child: Icon(icon, color: color, size: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(time, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}
