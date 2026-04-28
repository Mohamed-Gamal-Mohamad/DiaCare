import 'package:flutter/material.dart';
import '../../data/models/profile_model.dart';

class ProfileDetailsScreen extends StatelessWidget {
  final ProfileModel profile;

  const ProfileDetailsScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: primaryColor.withAlpha(30),
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withAlpha(20),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileItem(
                    context,
                    icon: Icons.person_outline,
                    title: 'Full Name',
                    value: profile.fullName,
                    showDivider: true,
                  ),
                  _buildProfileItem(
                    context,
                    icon: Icons.email_outlined,
                    title: 'Email Address',
                    value: profile.email,
                    showDivider: true,
                  ),
                  _buildProfileItem(
                    context,
                    icon: Icons.cake_outlined,
                    title: 'Age',
                    value: '${profile.age} years',
                    showDivider: true,
                  ),
                  _buildProfileItem(
                    context,
                    icon: Icons.people_outline,
                    title: 'Gender',
                    value: profile.gender,
                    showDivider: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required bool showDivider,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withAlpha(20),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Theme.of(context).primaryColor),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          subtitle: Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: null, // use default text color
            ),
          ),
        ),
        if (showDivider)
          const Divider(
            height: 1,
            indent: 72,
            endIndent: 16,
          ),
      ],
    );
  }
}
