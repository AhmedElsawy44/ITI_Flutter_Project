import 'package:flutter/material.dart';
import 'package:iti_flutter_projec/widgets/search_bar.dart';

class SearchBarSection extends StatelessWidget {
  const SearchBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomSearchBar(),
      ),
    );
  }
}
