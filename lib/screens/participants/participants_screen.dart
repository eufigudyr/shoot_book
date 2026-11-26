import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/cards/participant_card.dart';
import '../../core/widgets/buttons/add_button.dart';
import '../../core/providers/participant_provider.dart';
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

                    child: Consumer<ParticipantProvider>(
                      builder: (context, participantProvider, child) {
                        // лоадер, поки дані вантажаться
                        if (participantProvider.isLoading) 
                        {
                          return const Center(child: CircularProgressIndicator());
                        }

                        // список порожній
                        if (participantProvider.participants.isEmpty) {
                          return const Center(child: Text('Nothins`s here now'));
                        }
                    
                        return ListView.builder(
                          itemCount: participantProvider.participants.length,
                          itemBuilder: (context, index) {
                            final participant = participantProvider.participants[index];
                            
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditParticipantScreen(
                                      participantIndex: index,
                                      participantData: participant,
                                    ),
                                  )
                                );
                              },
                              child: ParticipantCard(
                                name: participant.name,
                                role: participant.role,
                                description: participant.notes,
                                contact: participant.contactInfo,
                                avatarColor: AppColors.primary,
                                imageUrl: participant.imageUrl,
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
