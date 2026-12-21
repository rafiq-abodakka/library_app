import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'books_data.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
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
                  onPressed: () async {
                    await context.push('/admin/books/add');

                    if (!mounted) return;

                    setState(() {});
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('إضافة كتاب'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: books.isEmpty
                  ? const Center(child: Text('لا توجد كتب حالياً'))
                  : ListView.builder(
                      itemCount: books.length,
                      itemBuilder: (context, index) {
                        final book = books[index];

                        return Card(
                          child: ListTile(
                            title: Text(book['name']),
                            subtitle: Text(
                              'المؤلف: ${book['author']}\n'
                              'التصنيف: ${book['category']}\n'
                              'السعر: ${book['price']}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('الكمية: ${book['quantity']}'),

                                IconButton(
                                  onPressed: () async {
                                    await context.push(
                                      '/admin/books/edit/$index',
                                    );

                                    if (!mounted) return;

                                    setState(() {});
                                  },
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      books.removeAt(index);
                                    });
                                  },
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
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
