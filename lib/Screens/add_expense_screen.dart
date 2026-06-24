import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddExpenseScreen extends StatefulWidget {
  final DocumentSnapshot? expense;

  const AddExpenseScreen({super.key, this.expense});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  String? selectedCategory;
  DateTime? selectedDate;

  bool get isEdit => widget.expense != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      final data = widget.expense!;
      titleController.text = data['title'];
      amountController.text = data['amount'].toString();
      selectedCategory = data['category'];
      selectedDate = (data['date'] as Timestamp).toDate();
    }
  }

  Future<void> saveExpense() async {
    final data = {
      'title': titleController.text,
      'amount': double.parse(amountController.text),
      'category': selectedCategory,
      'date': selectedDate,
    };

    if (isEdit) {
      await FirebaseFirestore.instance
          .collection('expenses')
          .doc(widget.expense!.id)
          .update(data);
    } else {
      await FirebaseFirestore.instance.collection('expenses').add(data);
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Edit Expense" : "Add Expense")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Amount"),
            ),

            DropdownButtonFormField(
              initialValue: selectedCategory,
              items: const [
                DropdownMenuItem(value: "Food", child: Text("Food")),
                DropdownMenuItem(value: "Travel", child: Text("Travel")),
                DropdownMenuItem(value: "Shopping", child: Text("Shopping")),
              ],
              onChanged: (v) => setState(() => selectedCategory = v),
              decoration: const InputDecoration(labelText: "Category"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2030),
                  initialDate: DateTime.now(),
                );

                if (picked != null) {
                  setState(() => selectedDate = picked);
                }
              },
              child: Text(
                selectedDate == null
                    ? "Pick Date"
                    : selectedDate.toString().split(" ")[0],
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveExpense,
                child: Text(isEdit ? "Update" : "Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
