
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  // temp user info
  String userName = 'Fashion Lover';
  String userEmail = 'user@example.com';

  // app preference
  bool notificationsEnabled = true;
  bool darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Manage your account and preferences.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryText,
                ),
              ),

              const SizedBox(height: 25),

              // user profile card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: AppColors.lightBeige,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [

                    // profile pic
                    const CircleAvatar(
                      radius: 42,
                      backgroundColor: AppColors.white,

                      child: Icon(
                        Icons.person_outline,
                        size: 45,
                        color: AppColors.darkBrown,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // name
                    Text(
                      userName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // email
                    Text(
                      userEmail,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.secondaryText,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // edit profile button
                    OutlinedButton.icon(
                      onPressed: _editProfile,

                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 17,
                      ),

                      label: const Text('Edit Profile'),

                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.darkBrown,
                        side: const BorderSide(
                          color: AppColors.darkBrown,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'My Statistics',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 15),

              // statistics card
              Row(
                children: [

                  Expanded(
                    child: _buildStatCard(
                      'Clothing',
                      '0',
                      Icons.checkroom_outlined,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _buildStatCard(
                      'Outfits',
                      '0',
                      Icons.style_outlined,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _buildStatCard(
                      'Favourites',
                      '0',
                      Icons.favorite_border,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'Preferences',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 12),

              // notif setting
              _buildSettingsTile(
                icon: Icons.notifications_outlined,
                title: 'Notifications',
                subtitle: 'Manage app notifications',

                trailing: Switch(
                  value: notificationsEnabled,

                  activeThumbColor: AppColors.darkBrown,

                  onChanged: (value) {
                    setState(() {
                      notificationsEnabled = value;
                    });
                  },
                ),
              ),

              const SizedBox(height: 10),

              // dark mode
              _buildSettingsTile(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                subtitle: 'Change app appearance',

                trailing: Switch(
                  value: darkModeEnabled,

                  activeThumbColor: AppColors.darkBrown,

                  onChanged: (value) {
                    setState(() {
                      darkModeEnabled = value;
                    });
                  },
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'About',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 12),

              _buildSettingsTile(
                icon: Icons.info_outline,
                title: 'About Outfitly',
                subtitle: 'Your style, your wardrobe.',

                trailing: const Icon(
                  Icons.chevron_right,
                  color: AppColors.secondaryText,
                ),

                onTap: _showAbout,
              ),

              const SizedBox(height: 10),

              _buildSettingsTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                subtitle: 'Learn about your privacy',

                trailing: const Icon(
                  Icons.chevron_right,
                  color: AppColors.secondaryText,
                ),

                onTap: () {
                  _showMessage('Privacy Policy');
                },
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'OUTFITLY',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                    color: AppColors.darkBrown,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              const Center(
                child: Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.secondaryText,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
  ) {

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
        horizontal: 8,
      ),

      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        children: [

          Icon(
            icon,
            size: 23,
            color: AppColors.accent,
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBrown,
            ),
          ),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
      ),

      child: ListTile(
        onTap: onTap,

        leading: Icon(
          icon,
          color: AppColors.accent,
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.darkBrown,
          ),
        ),

        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.secondaryText,
          ),
        ),

        trailing: trailing,
      ),
    );
  }

  void _editProfile() {

    final nameController =
        TextEditingController(text: userName);

    final emailController =
        TextEditingController(text: userEmail);

    showDialog(
      context: context,

      builder: (dialogContext) {

        return AlertDialog(
          title: const Text('Edit Profile'),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                ),
              ),

              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                nameController.dispose();
                emailController.dispose();
                Navigator.pop(dialogContext);
              },

              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {

                setState(() {
                  userName = nameController.text;
                  userEmail = emailController.text;
                });

                nameController.dispose();
                emailController.dispose();

                Navigator.pop(dialogContext);
              },

              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showAbout() {

    showAboutDialog(
      context: context,
      applicationName: 'Outfitly',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.checkroom,
        color: AppColors.darkBrown,
        size: 35,
      ),
      children: const [
        Text(
          'Outfitly helps you organise your wardrobe '
          'and plan your daily outfits.',
        ),
      ],
    );
  }

  void _showMessage(String title) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title feature will be available later.'),
      ),
    );
  }
}
