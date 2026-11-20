import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/cards/location_card.dart';
import '../../core/widgets/buttons/add_button.dart';
import '../../core/providers/location_provider.dart';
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
                    child: Consumer<LocationProvider>(
                      builder: (context, locationProvider, child) {
                        // лоадер, поки дані вантажаться
                        if (locationProvider.isLoading) 
                        {
                          return const Center(child: CircularProgressIndicator());
                        }

                        // список порожній
                        if (locationProvider.locations.isEmpty) {
                          return const Center(child: Text('Немає жодної локації'));
                        }

                        // список
                        return GridView.builder(
                          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 320, 
                            mainAxisSpacing: 24,
                            crossAxisSpacing: 24,
                            mainAxisExtent: 300, 
                          ),
                          itemCount: locationProvider.locations.length,
                          itemBuilder: (context, index) {
                            final location = locationProvider.locations[index];
                            
                            return GestureDetector(
                              onTap: () {
                                // Перехід на редагування. 
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditLocationScreen(
                                      locationIndex: index,
                                      locationData: location,
                                    ),
                                  ),
                                );
                              },
                              child: LocationCard(
                                title: location.title,
                                subtitle: location.subtitle,
                                extraInfo: location.notes,
                                imageUrl: location.imageUrl,
                              ),
                            );
                          },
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
}