import 'dart:convert';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/borrower_auth_service.dart';

class BorrowerHomeScreen extends StatefulWidget {
  const BorrowerHomeScreen({super.key});
  @override
  State<BorrowerHomeScreen> createState() => _BorrowerHomeScreenState();
}

class _BorrowerHomeScreenState extends State<BorrowerHomeScreen> {
  final searchController = TextEditingController();
  List<Map<String, dynamic>> categories = [];
  List<Map<String, dynamic>> books = [];
  int? selectedCategoryId;
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<List<Map<String, dynamic>>> _fetchList(
    String path, [
    Map<String, String>? query,
  ]) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) {
      throw Exception('Please log in again');
    }
    final uri = Uri.parse('${BorrowerAuthService.baseUrl}/$path')
        .replace(queryParameters: query);
    final response = await http.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
        'Accept-Language': 'en',
      },
    );
    if (response.statusCode != 200) {
      throw Exception('Request failed (${response.statusCode}).');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! Map || decoded['data'] is! List) {
      throw Exception('Invalid server response');
    }
    return (decoded['data'] as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  Future<void> _loadData({String search = '', int? categoryId}) async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final query = <String, String>{
        if (search.isNotEmpty) 'search': search,
        if (categoryId != null) 'category_id': categoryId.toString(),
      };
      final categoryData = categories.isEmpty
          ? await _fetchList('categories')
          : categories;
      final bookData = await _fetchList('books', query);
      if (!mounted) return;
      setState(() {
        categories = categoryData;
        books = bookData;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        error = e.toString();
      });
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Books')),
      body: Column(
        children: [
          _buildSearchField(),
          if (categories.isNotEmpty) _buildCategories(),
          Expanded(child: _buildBooks()),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: searchController,
        onSubmitted: (value) =>
            _loadData(search: value.trim(), categoryId: selectedCategoryId),
        decoration: const InputDecoration(
          hintText: 'Search books',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          ChoiceChip(
            label: const Text('All'),
            selected: selectedCategoryId == null,
            onSelected: (_) {
              setState(() => selectedCategoryId = null);
              _loadData(search: searchController.text.trim());
            },
          ),
          ...categories.map((category) {
            final id = int.parse(category['id'].toString());
            return Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: ChoiceChip(
                label: Text(category['name'].toString()),
                selected: selectedCategoryId == id,
                onSelected: (_) {
                  setState(() => selectedCategoryId = id);
                  _loadData(
                    search: searchController.text.trim(),
                    categoryId: id,
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBooks() {
    if (loading) return const Center(child: CircularProgressIndicator());
    if (error != null) return Center(child: Text(error!));
    if (books.isEmpty) return const Center(child: Text('No books found'));

    return ListView.builder(
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        final category = book['category'];
        final categoryName = category is Map
            ? category['name']?.toString() ?? ''
            : '';
        return ListTile(
          onTap: () => context.push(
            '/borrower/books/${book['id']}',
          ),
          title: Text(book['title']?.toString() ?? 'Untitled'),
          subtitle: Text('${book['author'] ?? ''} • $categoryName'),
          trailing: Text('${book['quantity'] ?? 0} available'),
        );
      },
    );
  }
}
