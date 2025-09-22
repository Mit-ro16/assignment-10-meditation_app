import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meditation_app/data/repository/category_repository_impl.dart';
import 'package:meditation_app/presentation/features/home/widgets/category_card_widget.dart';
import 'package:meditation_app/presentation/features/home/widgets/recommended_card_widget.dart';
import 'package:meditation_app/presentation/features/meditate/screen/meditate_screen.dart';
import 'package:meditation_app/presentation/features/music/music_list_screen.dart';

import 'package:meditation_app/domain/usecases/get_categories_usecase.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesProvider = FutureProvider((ref) {
      final repo = CategoryRepositoryImpl(FirebaseFirestore.instance);
      final useCase = GetCategoriesUseCase(repo);
      return useCase();
    });

    final categories = ref.watch(categoriesProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Silent   Moon",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Text(
                "Good Morning,",
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "We Wish you have a good day",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 25),

              categories.when(
                data: (list) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.9,
                        ),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final category = list[index];
                      return categoryCard(
                        title: category.title,
                        subtitle: category.subtitle,
                        time: category.time,
                        color: Color(
                          int.parse(category.color.replaceFirst('#', '0xff')),
                        ),
                        image: Image.network(category.imageUrl),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text("Error: $e")),
              ),

              const SizedBox(height: 20),

              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  title: Text(
                    "Daily Thought",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  subtitle: Text(
                    "MEDITATION • 3-10 MIN",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                  trailing: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MusicListScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.play_arrow, color: Colors.black),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Text(
                "Recommended for you",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    recommendedCard(
                      "Focus",
                      "MEDITATION • 3-10 MIN",
                      "assets/images/happiness.png",
                    ),
                    recommendedCard(
                      "Happiness",
                      "MEDITATION • 3-10 MIN",
                      "assets/images/happiness.png",
                    ),
                    recommendedCard(
                      "Calm",
                      "MEDITATION • 3-10 MIN",
                      "assets/images/happiness.png",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.nightlight_round),
            label: "Sleep",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MeditateScreen(),
                  ),
                );
              },
              icon: Icon(Icons.self_improvement),
            ),
            label: "Meditate",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: "Music"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Afsar"),
        ],
      ),
    );
  }
}
