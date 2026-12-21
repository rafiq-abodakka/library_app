import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'books_data.dart';

class EditBookScreen extends StatefulWidget {
  final int index;

  const EditBookScreen({super.key, required this.index});

  @override
  State<EditBookScreen> createState() => _EditBookScreenState();
}

class _EditBookScreenState extends State<EditBookScreen> {
  late TextEditingController _nameController;
  late TextEditingController _authorController;
  late TextEditingController _quantityController;
  late TextEditingController _priceController;
  late TextEditingController _descriptionController;

  String? _selectedCategory;

  @override
  void initState() {
    super.initState();

    final book = books[widget.index];

    _nameController = TextEditingController(text: book['name']);
    _authorController = TextEditingController(text: book['author']);
    _quantityController = TextEditingController(
      text: book['quantity'].toString(),
    );
    _priceController = TextEditingController(text: book['price'].toString());
    _descriptionController = TextEditingController(text: book['description']);

    _selectedCategory = book['category'];
  }

  void _updateBook() {
    if (_nameController.text.isEmpty ||
        _selectedCategory == null ||
        _authorController.text.isEmpty ||
        _quantityController.text.isEmpty ||
        _priceController.text.isEmpty ||
        _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('يرجى تعبئة جميع الحقول')));
      return;
    }

    int? quantity = int.tryParse(_quantityController.text);

    if (quantity == null || quantity <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال كمية صحيحة أكبر من صفر')),
      );
      return;
    }

    double? price = double.tryParse(_priceController.text);

    if (price == null || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال سعر صحيح أكبر من صفر')),
      );
      return;
    }

    books[widget.index] = {
      'name': _nameController.text,
      'category': _selectedCategory,
      'author': _authorController.text,
      'quantity': quantity,
      'price': price,
      'description': _descriptionController.text,
    };

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تعديل بيانات الكتاب بنجاح')),
    );

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تعديل كتاب')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'اسم الكتاب',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'تصنيف الكتاب',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'روايات', child: Text('روايات')),
                  DropdownMenuItem(value: 'علوم', child: Text('علوم')),
                  DropdownMenuItem(value: 'تاريخ', child: Text('تاريخ')),
                  DropdownMenuItem(value: 'برمجة', child: Text('برمجة')),
                  DropdownMenuItem(value: 'أخرى', child: Text('أخرى')),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _authorController,
                decoration: const InputDecoration(
                  labelText: 'اسم المؤلف',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'الكمية',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'السعر',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'وصف الكتاب',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _updateBook();
                  },
                  child: const Text('حفظ التعديلات'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _authorController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }
}
