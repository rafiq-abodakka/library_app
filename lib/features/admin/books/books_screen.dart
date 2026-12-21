import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة الكتب')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'الكتب',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                ElevatedButton.icon(
                  onPressed: () {
                    context.go('/admin/books/add');
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('إضافة كتاب'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
