import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/animations/page_transitions.dart';
import '../../core/animations/scale_tap.dart';
import '../../core/animations/staggered_fade_slide.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/dish_card.dart';
import '../../data/mock_data.dart';
import '../../data/models/dish_model.dart';
import '../dish_detail/dish_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'all';
  String _query = '';
  final List<String> _popularSuggestions = [
    'Thiéboudienne',
    'Burger',
    'Yassa Poulet',
    'Pastels',
    'Alloco',
    'Jus de Bissap',
    'Chawarma',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DishModel> get _filteredDishes {
    return MockData.dishes.where((dish) {
      final matchesQuery = _query.isEmpty ||
          dish.name.toLowerCase().contains(_query.toLowerCase()) ||
          dish.description.toLowerCase().contains(_query.toLowerCase());
      final matchesCategory = _selectedCategory == 'all' || dish.categoryId == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredDishes;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Search Input Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        autofocus: false,
                        onChanged: (val) => setState(() => _query = val),
                        style: GoogleFonts.poppins(fontSize: 14),
                        decoration: InputDecoration(
                          hintText: 'Rechercher plats, restaurants...',
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: AppColors.textSecondary,
                            size: 22,
                          ),
                          suffixIcon: _query.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, size: 18),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _query = '');
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Category Chips Row
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildCategoryChip('Tous les mets', 'all'),
                  ...MockData.categories.map((c) => _buildCategoryChip(c.name, c.id)),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Content Area
            Expanded(
              child: _query.isEmpty && _selectedCategory == 'all'
                  ? _buildSuggestedSearches()
                  : results.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          itemCount: results.length,
                          itemBuilder: (context, index) {
                            final dish = results[index];
                            return StaggeredFadeSlide(
                              index: index,
                              child: DishCard(
                                dish: dish,
                                heroTag: 'search_${dish.id}',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    FadeSlidePageRoute(
                                      page: DishDetailScreen(
                                        dish: dish,
                                        heroTag: 'search_${dish.id}',
                                      ),
                                    ),
                                  );
                                },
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

  Widget _buildCategoryChip(String label, String id) {
    final isSelected = _selectedCategory == id;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ScaleTap(
        onTap: () => setState(() => _selectedCategory = id),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestedSearches() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recherches populaires',
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _popularSuggestions.map((item) {
              return ScaleTap(
                onTap: () {
                  _searchController.text = item;
                  setState(() => _query = item);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.trending_up, size: 14, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Text(
                        item,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),

          Text(
            'Plats recommandés',
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: MockData.dishes.take(3).length,
              itemBuilder: (context, index) {
                final dish = MockData.dishes[index];
                return DishCard(
                  dish: dish,
                  heroTag: 'suggest_${dish.id}',
                  onTap: () {
                    Navigator.push(
                      context,
                      FadeSlidePageRoute(
                        page: DishDetailScreen(
                          dish: dish,
                          heroTag: 'suggest_${dish.id}',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 40,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun résultat trouvé',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Essayez avec d\'autres mots-clés ou filtres.',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
