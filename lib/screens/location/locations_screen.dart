import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/cards/location_card.dart';
import '../../core/widgets/buttons/add_button.dart';
import 'add_location_screen.dart';
import 'edit_location_screen.dart';

class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: AddButton(
        label: 'Add Location',
        onPressed: () {
          // Перехід на форму створення
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddLocationScreen()),
          );
        },
      ),
      body: Row(
        children: [
          const AppSidebar(currentIndex: 2),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Shoot Locations',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 320, 
                        mainAxisSpacing: 24,
                        crossAxisSpacing: 24,
                        mainAxisExtent: 300, 
                      ),
                      itemCount: _mockLocations.length,
                      itemBuilder: (context, index) {
                        final location = _mockLocations[index];
                        
                        // Обгортаємо картку для переходу на редагування
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditLocationScreen(locationData: location),
                              ),
                            );
                          },
                          child: LocationCard(
                            title: location['title']!,
                            subtitle: location['subtitle']!,
                            extraInfo: location['extraInfo']!,
                            imageUrl: location['imageUrl']!,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Тимчасові дані
  List<Map<String, dynamic>> get _mockLocations => [
    {
      'title': 'Forest Cabin',
      'subtitle': 'Highland Forest Reserve, Cabin 4B',
      'extraInfo': '400\$ a day',
      'imageUrl': 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?q=80&w=600&auto=format&fit=crop',
    },
    {
      'title': 'Studio 11',
      'subtitle': '1102 Broadway, New York',
      'extraInfo': '\$120 an hour',
      'imageUrl': 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?q=80&w=600&auto=format&fit=crop',
    },
    {
      'title': 'Arts District Alleys',
      'subtitle': '4th Street Alleys, Los Angeles, CA',
      'extraInfo': 'Public • Crowded after 4 PM',
      'imageUrl': 'https://images.unsplash.com/photo-1513694203232-719a280e022f?q=80&w=600&auto=format&fit=crop',
    },
  ];
}