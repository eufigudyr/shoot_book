import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/cards/prop_card.dart';
import '../../core/widgets/buttons/add_button.dart';
import '../../screens/props/add_prop_screen.dart';
import '../../core/providers/prop_provider.dart';
import '../../screens/props/edit_prop_screen.dart';

class PropsScreen extends StatelessWidget {
  const PropsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: AddButton(
        label: 'Add Prop',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddPropScreen()),
          );
        },
      ),
      body: Row(
        children: [
          const AppSidebar(currentIndex: 1),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Props Inventory',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: Consumer<PropProvider>(
                      builder: (context, propProvider, child) {
                        // лоадер, поки дані вантажаться
                        if (propProvider.isLoading) 
                        {
                          return const Center(child: CircularProgressIndicator());
                        }

                        // список порожній
                        if (propProvider.props.isEmpty) {
                          return const Center(child: Text('Nothins`s here now'));
                        }

                        // список
                        return GridView.builder(
                          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 320, 
                            mainAxisSpacing: 24,
                            crossAxisSpacing: 24,
                            mainAxisExtent: 300, 
                          ),
                          itemCount: propProvider.props.length,
                          itemBuilder: (context, index) {
                            final prop = propProvider.props[index];
                            
                            return GestureDetector(
                              onTap: () {
                                // Перехід на редагування. 
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditPropScreen(
                                      propIndex: index,
                                      propData: prop,
                                    ),
                                  ),
                                );
                              },
                              child: PropCard(
                                title: prop.title,
                                quantity: prop.quantity,
                                description: prop.description,
                                imageUrl: prop.imageUrl,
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