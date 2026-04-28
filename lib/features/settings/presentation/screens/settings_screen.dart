import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theme/cubit/theme_cubit.dart';
import '../../../auth/logic/cubit/auth_cubit.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import '../../../profile/logic/cubit/profile_cubit.dart';
import '../../../profile/presentation/screens/profile_details_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF4A148C);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr()),
        centerTitle: true,
      ),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthInitial) {
            // After logout, token is cleared, navigate to LoginScreen
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const LoginScreen()),
              (route) => false,
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  String name = 'Loading...';
                  String email = 'Loading...';
                  
                  if (state is ProfileLoaded) {
                    name = state.profile.fullName;
                    email = state.profile.email;
                  } else if (state is ProfileFailure) {
                    name = 'Guest User';
                    email = 'Not logged in';
                  }

                  return InkWell(
                    onTap: () {
                      if (state is ProfileLoaded) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProfileDetailsScreen(profile: state.profile),
                          ),
                        );
                      }
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Center(
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: primaryColor.withAlpha(30),
                            child: state is ProfileLoading
                                ? const CircularProgressIndicator()
                                : Icon(
                                    Icons.person,
                                    size: 50,
                                    color: primaryColor,
                                  ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            name,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            email,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 40),
              
              // Settings Options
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
                    BlocBuilder<ThemeCubit, ThemeState>(
                      builder: (context, state) {
                        final isDarkMode = state.themeMode == ThemeMode.dark;
                        return SwitchListTile(
                          title: Text('dark_mode'.tr(), style: const TextStyle(fontWeight: FontWeight.w600)),
                          secondary: Icon(
                            isDarkMode ? Icons.dark_mode : Icons.light_mode,
                            color: primaryColor,
                          ),
                          activeThumbColor: primaryColor,
                          value: isDarkMode,
                          onChanged: (value) {
                            context.read<ThemeCubit>().toggleTheme();
                          },
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.language, color: primaryColor),
                      title: Text('language'.tr(), style: const TextStyle(fontWeight: FontWeight.w600)),
                      trailing: DropdownButton<String>(
                        value: context.locale.languageCode,
                        underline: const SizedBox(),
                        icon: const Icon(Icons.arrow_drop_down),
                        items: [
                          DropdownMenuItem(
                            value: 'en',
                            child: Text('english'.tr()),
                          ),
                          DropdownMenuItem(
                            value: 'ar',
                            child: Text('arabic'.tr()),
                          ),
                        ],
                        onChanged: (String? newLanguage) {
                          if (newLanguage != null) {
                            context.setLocale(Locale(newLanguage));
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Logout Section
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
                child: ListTile(
                  leading: const Icon(Icons.logout, color: Colors.redAccent),
                  title: Text(
                    'logout'.tr(),
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    // Show confirmation dialog before logout
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('logout'.tr()),
                        content: const Text('Are you sure you want to logout?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              context.read<AuthCubit>().logout();
                            },
                            child: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
