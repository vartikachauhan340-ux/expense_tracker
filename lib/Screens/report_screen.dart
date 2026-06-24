import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Monthly Report")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('expenses')
            .orderBy('date', descending: true)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          // 👉 Month-wise grouping
          Map<String, double> monthlyData = {};

          for (var d in docs) {
            final data = d.data() as Map<String, dynamic>;

            if (data['date'] == null) continue;

            final date = (data['date'] as Timestamp).toDate();
            final key = "${date.month}-${date.year}";
            final amount = (data['amount'] ?? 0).toDouble();

            monthlyData[key] = (monthlyData[key] ?? 0) + amount;
          }

          if (monthlyData.isEmpty) {
            return const Center(child: Text("No report data available"));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                "Monthly Expense Summary",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              ...monthlyData.entries.map((e) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(Icons.calendar_month),
                    title: Text("Month: ${e.key}"),
                    trailing: Text(
                      "₹${e.value.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
