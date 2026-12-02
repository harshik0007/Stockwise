import '../authentication/account_action.dart';
import '../data/repositories/user_repository.dart';
import '../authentication/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_application_1/user/edit_profile_screen.dart';

import '../resources/app_colors.dart';
import '../resources/app_strings.dart';
import '../resources/app_text_size.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

<<<<<<< HEAD
class _ProfileScreenState extends State<ProfileScreen>
    with AccountAction<ProfileScreen> {
  XFile? get profileImage {
    final bytes = UserRepository.current?.image;
    return bytes == null ? null : XFile.fromData(bytes, name: 'Profile photo');
  }
=======
class _ProfileScreenState extends State<ProfileScreen> {
  XFile? profileImage;
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

  @override
  Widget build(BuildContext context) {
    if (UserRepository.current == null) return const SizedBox.shrink();
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      // =====================================================
      // APP BAR
      // =====================================================
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 30),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          AppStrings.profile,
          style: TextStyle(
            fontSize: AppSizes.title,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // =====================================================
      // BODY
      // =====================================================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),

          child: Column(
            children: [
              const SizedBox(height: 45),

              // =================================================
              // PROFILE IMAGE
              // =================================================
              CircleAvatar(
                radius: 57,

                backgroundColor: const Color(0xFFA8D0FF),

                child: profileImage == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Head
                          Container(
                            width: 40,
                            height: 40,

                            decoration: const BoxDecoration(
                              color: Color(0xFF0874E8),
                              shape: BoxShape.circle,
                            ),
                          ),

                          // Body
                          Container(
                            width: 70,
                            height: 40,

                            decoration: const BoxDecoration(
                              color: Color(0xFF0874E8),

                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(40),
                                topRight: Radius.circular(40),
                              ),
                            ),
                          ),
                        ],
                      )
                    : FutureBuilder(
                        future: profileImage!.readAsBytes(),
                        builder: (context, snapshot) => snapshot.hasData
                            ? ClipOval(
                                child: Image.memory(
                                  snapshot.data!,
                                  width: 114,
                                  height: 114,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Icon(Icons.person, color: Colors.white),
                      ),
              ),

              const SizedBox(height: 20),

              // =================================================
              // OWNER NAME
              // =================================================
<<<<<<< HEAD
              Text(
                UserRepository.current!.fullName,
=======
              const Text(
                AppStrings.ownerFullName,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238

                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 4),

              // =================================================
              // ROLE
              // =================================================
              const Text(
                AppStrings.ownerRole,

                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),

              const SizedBox(height: 20),

              // =================================================
              // PROFILE INFORMATION CARD
              // =================================================
              Container(
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  border: Border.all(color: Colors.grey.shade500, width: 1),
                ),

                child: Column(
                  children: [
                    _buildProfileRow(
                      icon: Icons.person_outline,
                      title: AppStrings.fullName,
<<<<<<< HEAD
                      value: UserRepository.current!.fullName,
=======
                      value: AppStrings.ownerFullName,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                    ),

                    Divider(height: 1, color: Colors.grey.shade400),

                    _buildProfileRow(
                      icon: Icons.badge_outlined,
                      title: AppStrings.username,
<<<<<<< HEAD
                      value: UserRepository.current!.username,
=======
                      value: AppStrings.ownerUsername,
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
                    ),

                    Divider(height: 1, color: Colors.grey.shade400),

                    // EMAIL
                    _buildProfileRow(
                      icon: Icons.email_outlined,
                      title: AppStrings.email,
                      value: UserRepository.current!.email,
                    ),

                    Divider(height: 1, color: Colors.grey.shade400),

                    // PHONE
                    _buildProfileRow(
                      icon: Icons.phone_outlined,
                      title: AppStrings.phone,
                      value: UserRepository.current!.phone,
                    ),

                    Divider(height: 1, color: Colors.grey.shade400),

                    _buildProfileRow(
                      icon: Icons.home_outlined,
                      title: AppStrings.shopName,
                      value: UserRepository.current!.shopName,
                    ),

                    Divider(height: 1, color: Colors.grey.shade400),

                    _buildProfileRow(
                      icon: Icons.location_on_outlined,
                      title: AppStrings.location,
                      value: UserRepository.current!.location,
                    ),

                    Divider(height: 1, color: Colors.grey.shade400),

                    _buildProfileRow(
                      icon: Icons.home_outlined,
                      title: AppStrings.shopName,
                      value: AppStrings.ownerShopName,
                    ),

                    Divider(height: 1, color: Colors.grey.shade400),

                    _buildProfileRow(
                      icon: Icons.location_on_outlined,
                      title: AppStrings.location,
                      value: AppStrings.ownerLocation,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 56),

              // =================================================
              // EDIT PROFILE BUTTON
              // =================================================
              SizedBox(
                width: double.infinity,
                height: 40,

                child: ElevatedButton.icon(
                  onPressed: _openEditProfile,

                  icon: const SizedBox.shrink(),

                  label: const Text(AppStrings.editProfile),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,

                    foregroundColor: Colors.white,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 9),

              // =================================================
              // LOGOUT BUTTON
              // =================================================
              // SizedBox(
              //   width: double.infinity,
              //   height: 40,

              //   child: ElevatedButton.icon(
              //     onPressed: () {
              //       _showLogoutDialog(context);
              //     },

              //     icon: const Icon(Icons.logout, size: 18),

              //     label: const Text(AppStrings.logout),

              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: Colors.red,

              //       foregroundColor: Colors.white,

              //       elevation: 0,

              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(9),
              //       ),
              //     ),
              //   ),
              // ),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openEditProfile() async {
    final result = await Navigator.push<Map<String, XFile?>>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            EditProfileScreen(initialProfileImage: profileImage),
      ),
    );
    if (result != null && mounted) {
<<<<<<< HEAD
      setState(() {});
=======
      setState(() => profileImage = result['image']);
>>>>>>> 3bde77c9d1338dcc2946e05d41285fd1bb87d238
    }
  }

  // ==========================================================
  // PROFILE INFORMATION ROW
  // ==========================================================

  Widget _buildProfileRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return SizedBox(
      height: 59,

      child: Row(
        children: [
          const SizedBox(width: 15),

          Icon(icon, size: 25, color: Colors.black87),

          const SizedBox(width: 12),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,

                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                value,

                style: const TextStyle(fontSize: 12, color: Colors.black87),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // LOGOUT CONFIRMATION
  // ==========================================================

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(AppStrings.logout),

          content: const Text(AppStrings.logoutConfirmation),

          actions: [
            // CANCEL
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text(AppStrings.cancel),
            ),

            // LOGOUT
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                perform(() async {
                  await UserRepository.logout();
                  if (!context.mounted) return;
                  message('Logged out.');
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                });
              },

              child: const Text(
                AppStrings.logout,

                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
