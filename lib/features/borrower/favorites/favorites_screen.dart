import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/borrower_auth_service.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Map<String, dynamic>> favorites = [];
  bool loading = true;
  String? error;
  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }
  Future<void> _loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null){
        throw Exception('error!, Please log in again');
      }
      final response = await http.get(
        Uri.parse('${BorrowerAuthService.baseUrl}/favorites'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
          'Accept-Language': 'en',
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Request failed (${response.statusCode})');
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! Map || decoded['data'] is! List) {
        throw Exception('Invalid server response');
      }
      final result = (decoded['data'] as List).map((item) => Map<String, dynamic>.from(item as Map))
                                              .toList();
      if (!mounted) return;
      setState(() => favorites = result);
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
      appBar: AppBar(title: const Text('My Favorite Books')),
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
    if (favorites.isEmpty) {
      return const Center(child: Text('no favorite books added from you yet'));
    }
    return ListView.builder(
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final book = favorites[index];
        return ListTile(
          title: Text(book['title']?.toString() ?? 'Untitled'),
          subtitle: Text(book['author']?.toString() ?? 'Unknown'),
          trailing: const Icon(Icons.favorite, color: Colors.red),
          onTap: () => context.push(
            '/borrower/books/${book['id']}',
          ),
        );
      },
    );
  }
}