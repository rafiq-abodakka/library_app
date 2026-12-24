import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/borrower_auth_service.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({super.key, required this.bookId});
  final int bookId;
  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();                     
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  Map<String, dynamic>? book;
  bool loading = true;
  String? error;
  @override
  void initState() {
    super.initState();
    _loadBook();
  }
  Future<void> _loadBook() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null){
        throw Exception('Please log in again');
      }
      final response = await http.get(
        Uri.parse('${BorrowerAuthService.baseUrl}/books/${widget.bookId}'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
          'Accept-Language': 'en',
        },
      );

      if (response.statusCode != 200){ 
        throw Exception('The request failed (${response.statusCode})');
      }  
      final decoded = jsonDecode(response.body);
      if (decoded is! Map || decoded['data'] is! Map) {
        throw Exception('Invalid server response');
      }
      final result = Map<String, dynamic>.from(decoded['data'] as Map);
      if (!mounted) return;
      setState(() => book = result);  
    } catch(e) {
       if (!mounted) return;
       setState(() {
         error = e.toString();
       });
    } finally {
       if (mounted){ 
         setState(() => loading = false);
       }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: _buildContent(),
    );
  }
  
  Widget _buildContent() {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (error != null){
      return Center(child: Text(error!));
    }
    final data = book;
    if (data == null) {
      return const Center(child: Text('Book is not found'));
    }
    final category = data['category'];
    final categoryName = category is Map  ?
      category['name']?.toString() ?? 'Unknown' : 'Unknown';
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Text(data['title']?.toString() ?? 'Untitled',
             style: Theme.of(context).textTheme.headlineSmall),
         const SizedBox(height: 16),
         Text('Author: ${data['author'] ?? 'Unknown'}'),
         Text('Category: $categoryName'),
         Text('Available quantity: ${data['quantity'] ?? 0}'),
         Text('Price: ${data['price'] ?? 0}'),
         const SizedBox(height: 16),
         Text(data['description']?.toString() ?? 'No description.'),
        ],
      ),
    );
  }
}
