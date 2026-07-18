import 'package:flutter/material.dart';
import 'package:zuno/screens/search_results_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SearchResultsScreen(searchTerm: '');
  }
}
