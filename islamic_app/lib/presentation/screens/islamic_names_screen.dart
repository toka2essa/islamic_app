import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';

class IslamicNamesScreen extends StatefulWidget {
  const IslamicNamesScreen({super.key});

  @override
  State<IslamicNamesScreen> createState() => _IslamicNamesScreenState();
}

class _IslamicNamesScreenState extends State<IslamicNamesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchIslamicNames();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  image: const DecorationImage(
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
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Positioned(
                            top: 0,
                            right: 16,
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            child: Center(
                              child: Text(
                                'أسماء المواليد',
                                style: TextStyle(
                                  fontFamily: AppFonts.serifDisplay,
                                  fontSize: 28,
                                  fontWeight: AppFonts.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TabBar(
                        indicatorColor: Colors.white,
                        indicatorWeight: 3,
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.white.withValues(alpha: 0.6),
                        labelStyle: const TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 16,
                          fontWeight: AppFonts.bold,
                        ),
                        unselectedLabelStyle: const TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 14,
                          fontWeight: AppFonts.medium,
                        ),
                        tabs: const [
                          Tab(text: 'بنين (ذكور)'),
                          Tab(text: 'بنات (إناث)'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              Expanded(
                child: BlocBuilder<AppCubit, AppState>(
                  builder: (context, state) {
                    if (state.status == AppStatus.loading && state.islamicNames.isEmpty) {
                      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                    }

                    if (state.status == AppStatus.error && state.islamicNames.isEmpty) {
                      return Center(child: Text('حدث خطأ: ${state.errorMessage}'));
                    }

                    if (state.islamicNames.isEmpty) {
                      return const Center(child: Text('لا توجد بيانات متاحة حالياً'));
                    }

                    final boysNames = state.islamicNames.where((n) => n.gender == 'Male').toList();
                    final girlsNames = state.islamicNames.where((n) => n.gender == 'Female').toList();

                    return TabBarView(
                      children: [
                        _buildNamesList(boysNames, Icons.face_rounded),
                        _buildNamesList(girlsNames, Icons.face_3_rounded),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNamesList(List names, IconData icon) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: names.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final name = names[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: AppColors.primary,
                size: 28,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.name,
                      style: const TextStyle(
                        fontFamily: AppFonts.sans,
                        fontSize: 18,
                        fontWeight: AppFonts.bold,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      name.meaning,
                      style: const TextStyle(
                        fontFamily: AppFonts.sans,
                        fontSize: 14,
                        fontWeight: AppFonts.regular,
                        height: 1.5,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
