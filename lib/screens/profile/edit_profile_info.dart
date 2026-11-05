import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shoot_book/screens/profile/profile.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/cards/profile_avatar.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/repositories/auth_repository.dart';
import '../../core/widgets/forms/avatar_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _authRepo = AuthRepository();
  
  String? _selectedPhotoUrl;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    final user = FirebaseAuth.instance.currentUser;
    _nameController.text = user?.displayName ?? '';
    _selectedPhotoUrl = user?.photoURL;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    setState(() => _isLoading = true);
    try {
      await _authRepo.updateProfile(
        newName: _nameController.text,
        newPhotoUrl: _selectedPhotoUrl, 
      );
      
      await Future.delayed(const Duration(milliseconds: 500)); 
      
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
      
    } 
    catch (e) 
    {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll('Exception: ', '')), 
          backgroundColor: Colors.redAccent,
        ),
      );
    } 
    finally 
    {
      if (mounted) setState(() => _isLoading = false);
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