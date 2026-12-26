import 'package:flutter/material.dart';
import '../orders/orders_data.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  DateTime? startDate;
  DateTime? endDate;

  Future<void> selectDate(bool isStart) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      setState(() {
        if (isStart) {
          startDate = pickedDate;
        } else {
          endDate = pickedDate;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredOrders = orders.where((order) {
      final isBorrowed =
          order['status'] == 'تم الإرسال' ||
          order['status'] == 'تم الاستلام';
      final orderDate = order['date'];
      final afterStart =
          startDate == null || !orderDate.isBefore(startDate!);
      final beforeEnd = endDate == null ||
          !orderDate.isAfter(
            DateTime(endDate!.year, endDate!.month, endDate!.day, 23, 59, 59),
          );
      return isBorrowed && afterStart && beforeEnd;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('التقارير')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'تقرير الكتب المستعارة',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => selectDate(true),
                    child: Text(
                      startDate == null
                          ? 'تاريخ البداية'
                          : 'من: ${startDate!.day}/${startDate!.month}/${startDate!.year}',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => selectDate(false),
                    child: Text(
                      endDate == null
                          ? 'تاريخ النهاية'
                          : 'إلى: ${endDate!.day}/${endDate!.month}/${endDate!.year}',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredOrders.isEmpty
                  ? const Center(child: Text('لا توجد كتب مستعارة حالياً'))
                  : ListView.builder(
                      itemCount: filteredOrders.length,
                      itemBuilder: (context, index) {
                        final order = filteredOrders[index];
                        return Card(
                          child: ListTile(
                            title: Text(order['book']),
                            subtitle: Text(
                              'المستعير: ${order['customer']}\n'
                              'الكمية: ${order['quantity']}\n'
                              'الحالة: ${order['status']}',
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
