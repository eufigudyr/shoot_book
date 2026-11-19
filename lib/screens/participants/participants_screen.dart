import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/cards/participant_card.dart';
import '../../core/widgets/buttons/add_button.dart';
import 'add_participants_screen.dart';
import 'edit_participants_screen.dart';

class ParticipantsScreen extends StatelessWidget {
  const ParticipantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: AddButton(
        label: 'Add Participant',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddParticipantScreen()),
          );
        },
      ),
      body: Row(
        children: [
          const AppSidebar(currentIndex: 3),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Team & Participants',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _mockParticipants.length,
                      itemBuilder: (context, index) {
                        final p = _mockParticipants[index];
                        
                        // Обгортаємо картку для редагування
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditParticipantScreen(participantData: p),
                              ),
                            );
                          },
                          child: ParticipantCard(
                            name: p['name']!,
                            role: p['role']!,
                            description: p['description']!,
                            contact: p['contact']!,
                            avatarColor: p['color']!,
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

  List<Map<String, dynamic>> get _mockParticipants => [
    {
      'name': 'Alisha Miller',
      'role': 'Model',
      'description': 'Vanguard Models Management • Seattle Agency',
      'contact': 'alisha@vanguard.com',
      'color': const Color(0xFFB39DDB),
      'imageUrl': null,
    },
    {
      'name': 'Kevin Porter',
      'role': 'Stylist',
      'description': 'Freelance wardrobe curator • Rustic and vintage specialist',
      'contact': '(555) 293-1104',
      'color': const Color(0xFF9575CD),
      'imageUrl': null,
    },
    {
      'name': 'David Ling',
      'role': 'Photographer',
      'description': 'Lead Outdoor & Editorial photographer at Julia Studio',
      'contact': 'david.ling@juliastudio.com',
      'color': const Color(0xFF7E57C2),
      'imageUrl': null,
    },
    {
      'name': 'Sarah Connor',
      'role': 'Assistant',
      'description': 'Production management apprentice • Schedule controller',
      'contact': 'sarah@studio.com',
      'color': const Color.fromARGB(255, 83, 42, 153),
      'imageUrl': 'https://i.pravatar.cc/150?img=10',
    },
  ];
}