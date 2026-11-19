import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/cards/prop_card.dart';
import '../../core/widgets/buttons/add_button.dart';
import '../../screens/props/add_prop_screen.dart';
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
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 320, 
                        mainAxisSpacing: 24,
                        crossAxisSpacing: 24,
                        mainAxisExtent: 290, 
                      ),
                      itemCount: _mockProps.length,
                      itemBuilder: (context, index) {
                        final prop = _mockProps[index];
                        
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditPropScreen(propData: prop),
                              ),
                            );
                          },
                          child: PropCard(
                            title: prop['title']!,
                            description: prop['description']!,
                            quantity: prop['quantity']!,
                            imageUrl: prop['imageUrl']!,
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

  List<Map<String, dynamic>> get _mockProps => [
    {
      'title': 'Vintage Leather Chair',
      'description': 'Brown mahogany frame, distressed leather cushioning.',
      'quantity': 1,
      'imageUrl': 'https://images.unsplash.com/photo-1598300042247-d088f8ab3a91?q=80&w=600&auto=format&fit=crop',
    },
    {
      'title': 'Brown Woolen Coat',
      'description': 'Over-sized autumn coat suitable for highland shooting.',
      'quantity': 1,
      'imageUrl': 'https://images.unsplash.com/photo-1544022613-e87ca75a784a?q=80&w=600&auto=format&fit=crop',
    },
    {
      'title': 'Earthy Ceramic Mug',
      'description': 'Hand-thrown local clay mugs for outdoor warm aesthetic.',
      'quantity': 4,
      'imageUrl': 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?q=80&w=600&auto=format&fit=crop',
    },
        {
      'title': 'Earthy Ceramic Mug',
      'description': 'Hand-thrown local clay mugs for outdoor warm aesthetic.',
      'quantity': 4,
      'imageUrl': 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?q=80&w=600&auto=format&fit=crop',
    },
  ];
}