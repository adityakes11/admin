import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          right: BorderSide(color: Color(0xFFE0E0E0)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "BullsAssets",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          _item(Icons.dashboard, "Dashboard"),
          _item(Icons.lightbulb_outline, "Tips", active: true),
          _item(Icons.show_chart, "Performance"),
          _item(Icons.people, "Users"),
          _item(Icons.receipt_long, "Transactions"),
          const Spacer(),
          const Divider(),
          const ListTile(
            leading: CircleAvatar(radius: 16),
            title: Text("Emily"),
            subtitle: Text("Admin"),
          ),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String title, {bool active = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFE8F0FE) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon, color: active ? Colors.blue : Colors.grey),
        title: Text(
          title,
          style: TextStyle(
            color: active ? Colors.blue : Colors.black,
            fontWeight: active ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
