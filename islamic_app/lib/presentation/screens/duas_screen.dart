import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';
import '../widgets/dua_card.dart';

class DuasScreen extends StatefulWidget {
  const DuasScreen({super.key});

  @override
  State<DuasScreen> createState() => _DuasScreenState();
}

class _DuasScreenState extends State<DuasScreen> {
  String selectedCategory = 'الكل';
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchDuas();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Hero Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 20),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/home_bg.png'),
                  fit: BoxFit.cover,
                ),
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.darkBrown,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Positioned(
                        top: 16,
                        right: 16,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: Center(
                          child: Text(
                            'الأدعية والأذكار',
                            style: TextStyle(
                              fontFamily: AppFonts.serifDisplay,
                              fontSize: 26,
                              fontWeight: AppFonts.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(23),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(color: Colors.white, fontFamily: AppFonts.sans),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                        onChanged: (val) {
                          setState(() {
                            searchQuery = val.trim();
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'ابحث في الأذكار والأدعية...',
                          hintStyle: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontFamily: AppFonts.sans,
                            fontSize: 14,
                          ),
                          prefixIcon: const Icon(Icons.search, color: Colors.white70),
                          suffixIcon: searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, color: Colors.white70),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      searchQuery = '';
                                    });
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. Category Filter Bar
            BlocBuilder<AppCubit, AppState>(
              builder: (context, state) {
                if (state.duas.isEmpty) return const SizedBox();
                final categories = ['الكل', ...state.duas.map((e) => e.category).toSet()];
                return Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final isSelected = selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Text(
                            cat,
                            style: TextStyle(
                              fontFamily: AppFonts.sans,
                              fontSize: 13,
                              fontWeight: isSelected ? AppFonts.bold : AppFonts.regular,
                              color: isSelected ? Colors.white : AppColors.primary,
                            ),
                          ),
                          selected: isSelected,
                          selectedColor: AppColors.primary,
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: isSelected ? AppColors.primary : AppColors.primary.withValues(alpha: 0.3),
                          ),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                selectedCategory = cat;
                              });
                            }
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            // 3. Body List
            Expanded(
              child: BlocBuilder<AppCubit, AppState>(
                builder: (context, state) {
                  if (state.status == AppStatus.loading && state.duas.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    );
                  }

                  if (state.status == AppStatus.error && state.duas.isEmpty) {
                    return Center(
                      child: Text(
                        'حدث خطأ: ${state.errorMessage}',
                        style: const TextStyle(
                          fontFamily: AppFonts.sans,
                          color: Colors.redAccent,
                          fontWeight: AppFonts.bold,
                        ),
                      ),
                    );
                  }

                  // Filter duas by category and search query
                  final filteredDuas = state.duas.where((dua) {
                    final matchesCat = selectedCategory == 'الكل' || dua.category == selectedCategory;
                    final matchesSearch = searchQuery.isEmpty ||
                        dua.arabic.contains(searchQuery) ||
                        dua.category.contains(searchQuery) ||
                        dua.reference.contains(searchQuery);
                    return matchesCat && matchesSearch;
                  }).toList();

                  if (filteredDuas.isEmpty) {
                    return const Center(
                      child: Text(
                        'لا توجد أذكار مطابقة للبحث',
                        style: TextStyle(
                          fontFamily: AppFonts.sans,
                          color: AppColors.secondaryText,
                          fontSize: 15,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    itemCount: filteredDuas.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final dua = filteredDuas[index];
                      return DuaCard(
                        dua: dua,
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: '${dua.arabic}\n(${dua.reference})'));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'تم نسخ الذكر إلى الحافظة',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontFamily: AppFonts.sans),
                              ),
                              duration: Duration(seconds: 2),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                      );
                    },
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

