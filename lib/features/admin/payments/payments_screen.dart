import 'package:flutter/material.dart';

import 'payments_data.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  @override
  Widget build(BuildContext context) {
    double getTotalPaid() {
      double total = 0;

      for (var payment in payments) {
        if (payment['status'] == 'مدفوع') {
          total += payment['amount'];
        }
      }

      return total;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('المدفوعات')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'إجمالي المبالغ المدفوعة',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${getTotalPaid()}',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: payments.isEmpty
                  ? const Center(child: Text('لا توجد مدفوعات حالياً'))
                  : ListView.builder(
                      itemCount: payments.length,
                      itemBuilder: (context, index) {
                        final payment = payments[index];

                        return Card(
                          child: ListTile(
                            title: Text(payment['customer']),
                            subtitle: Text(
                              'الكتاب: ${payment['book']}\n'
                              'المبلغ: ${payment['amount']}',
                            ),
                            trailing: DropdownButton<String>(
                              value: payment['status'],
                              items: const [
                                DropdownMenuItem(
                                  value: 'مدفوع',
                                  child: Text('مدفوع'),
                                ),
                                DropdownMenuItem(
                                  value: 'غير مدفوع',
                                  child: Text('غير مدفوع'),
                                ),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  payment['status'] = value!;
                                });
                              },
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
