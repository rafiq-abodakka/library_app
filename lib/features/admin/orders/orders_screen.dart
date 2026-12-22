import 'package:flutter/material.dart';

import 'orders_data.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلبات الاستعارة')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: orders.isEmpty
            ? const Center(child: Text('لا توجد طلبات حالياً'))
            : ListView.builder(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order['customer'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text('الكتاب: ${order['book']}'),
                          Text('الكمية: ${order['quantity']}'),

                          const SizedBox(height: 15),

                          DropdownButtonFormField<String>(
                            value: order['status'],
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'حالة الطلب',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'قيد التجهيز',
                                child: Text('قيد التجهيز'),
                              ),
                              DropdownMenuItem(
                                value: 'تم الإرسال',
                                child: Text('تم الإرسال'),
                              ),
                              DropdownMenuItem(
                                value: 'تم الاستلام',
                                child: Text('تم الاستلام'),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                order['status'] = value!;
                              });
                            },
                          ),

                          const SizedBox(height: 15),

                          DropdownButtonFormField<String>(
                            value: order['payment'],
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'حالة الدفع',
                              border: OutlineInputBorder(),
                            ),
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
                                order['payment'] = value!;
                              });
                            },
                          ),
                          const SizedBox(height: 10),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: () {
                                setState(() {
                                  orders.removeAt(index);
                                });
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                              label: const Text(
                                'حذف الطلب',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
