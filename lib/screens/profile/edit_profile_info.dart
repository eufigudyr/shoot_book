import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/cards/profile_avatar.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/forms/avatar_picker.dart';
import '../../core/providers/auth_provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  
  String? _selectedPhotoUrl;

  @override
  void initState() {
    super.initState();

    final authProvider = context.read<AppAuthProvider>();
    final user = authProvider.user;

    _nameController.text = user?.displayName ?? '';
    _selectedPhotoUrl = user?.photoURL;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

Future<void> _handleSave() async {
    final authProvider = context.read<AppAuthProvider>();
    
    final success = await authProvider.updateProfile(
      newName: _nameController.text,
      newPhotoUrl: _selectedPhotoUrl,
    );

    if (success) {
      if (!mounted) return;
      Navigator.pop(context);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authProvider.errorMessage ?? 'Помилка'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  void _openAvatarPicker() async 
  {
    final selectedUrl = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const AvatarPicker(),
    );

    if (selectedUrl != null) 
    {
      setState(() 
      {
        _selectedPhotoUrl = selectedUrl;
      });
    }
  }

  @override
  Widget build(BuildContext context) 
  {
    final _isLoading = context.watch<AppAuthProvider>().isLoading;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          const AppSidebar(currentIndex: 4),
          Expanded(
            child: Center(
              child: Container(
                width: 450,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textHeading.withValues(alpha: 0.05),
                      blurRadius: 28,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: _openAvatarPicker,
                      child: ProfileAvatar(
                        name: _nameController.text.isEmpty ? 'User' : _nameController.text,
                        photoUrl: _selectedPhotoUrl,
                        showEditIcon: true,
                      ),
                    ),
                    const SizedBox(height: 8),
                    
                    TextButton(
                      onPressed: () 
                      {
                        setState(() 
                        {
                          _selectedPhotoUrl = '';
                        });
                      },
                      child: const Text('Remove photo', style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                    ),
                    const SizedBox(height: 16),

                    const Text(
                      'Personal details',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textHeading),
                    ),
                    const SizedBox(height: 16),
                    
                    DefLabeledField(
                      label: 'Name', 
                      hintText: 'Your Name',
                      controller: _nameController,
                    ),
                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppCancelButton(
                          onPressed: () => Navigator.pop(context),
                        ),
                        _isLoading 
                            ? const CircularProgressIndicator()
                            : AppSaveButton(
                                onPressed: _handleSave,
                              ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}