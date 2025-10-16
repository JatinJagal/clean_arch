import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/common/widgets/custom_dialogbox.dart';
import 'package:shoppy_app/src/features/auth/presentation/pages/login_page.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/auth_provider.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/page/edit_profile_page.dart';
import 'package:shoppy_app/src/features/products/presentation/page/favourite_page.dart';
import 'package:shoppy_app/src/features/profile/presentation/providers/profile_provider.dart';
import 'package:shoppy_app/src/features/profile/presentation/providers/state/profile_state.dart';
import 'package:shoppy_app/src/features/profile/presentation/widgets/cusom_divider.dart';
import 'package:shoppy_app/src/features/profile/presentation/widgets/menu_item_widget.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileStateNotifierProvider);
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.0,
        scrolledUnderElevation: 0.0,
        foregroundColor: Colors.black87,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header Section
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: const Color(0xFF6C63FF),
                        child: state is Success
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.network(
                                  'https://wac-cdn.atlassian.com/dam/jcr:ba03a215-2f45-40f5-8540-b2015223c918/Max-R_Headshot%20(1).jpg?cdnVersion=2958',
                                ),
                              )
                            : const Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.white,
                              ),
                      ),
                      /*  Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C63FF),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          padding: const EdgeInsets.all(6),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),*/
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    // 'John Doe',
                    state is Success
                        ? "${state.data.name!.firstname!} ${state.data.name!.lastname!}"
                        : 'John Doe',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, size: 16, color: Colors.amber),
                        SizedBox(width: 4),
                        Text(
                          'Premium Member',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.amber,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Quick Stats Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('12', 'Orders', Icons.shopping_bag_outlined),
                  Container(width: 1, height: 30, color: Colors.grey[300]),
                  _buildStatItem('₹2,450', 'Saved', Icons.savings_outlined),
                  Container(width: 1, height: 30, color: Colors.grey[300]),
                  _buildStatItem('8', 'Reviews', Icons.star_outline),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Menu Options
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  MenuItemWidget(
                    icon: Icons.edit_outlined,
                    title: 'Edit Profile',
                    subtitle: 'Update your personal information',
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditProfilePage(),
                          ));
                    },
                  ),
                  const CustomDivider(),
                  MenuItemWidget(
                    icon: Icons.location_on_outlined,
                    title: 'Manage Addresses',
                    subtitle: 'Add or edit delivery addresses',
                    onTap: () {},
                  ),
                  const CustomDivider(),
                  MenuItemWidget(
                    icon: Icons.shopping_cart_outlined,
                    title: 'My Orders',
                    subtitle: 'Track and manage your orders',
                    onTap: () {},
                    badge: '2',
                  ),
                  const CustomDivider(),
                  MenuItemWidget(
                    icon: Icons.favorite_outline,
                    title: 'Wishlist',
                    subtitle: 'Your saved items',
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FavouritePage(),
                          ));
                    },
                  ),
                  const CustomDivider(),
                  MenuItemWidget(
                    icon: Icons.payment_outlined,
                    title: 'Payment Methods',
                    subtitle: 'Manage cards and payment options',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Support & Settings Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  MenuItemWidget(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    subtitle: 'App preferences and privacy',
                    onTap: () {},
                  ),
                  const CustomDivider(),
                  MenuItemWidget(
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                    subtitle: 'FAQs and customer service',
                    onTap: () {},
                  ),
                  const CustomDivider(),
                  MenuItemWidget(
                    icon: Icons.info_outline,
                    title: 'About',
                    subtitle: 'App version and legal info',
                    onTap: () {},
                  ),
                  const CustomDivider(),
                  MenuItemWidget(
                    icon: Icons.logout,
                    title: 'Sign Out',
                    subtitle: 'Log out of your account',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return CustomDialogbox(
                            title: 'Sign Out',
                            content:
                                'Are you sure you want to sign out of your account?',
                            buttonTitle: 'Sign Out',
                            onConfirm: () {
                              ref
                                  .read(authLocalDataSourceProvider)
                                  .deleteToken()
                                  .then(
                                (value) {
                                  Navigator.pushAndRemoveUntil(
                                    // ignore: use_build_context_synchronously
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const LoginPage(),
                                    ),
                                    (route) => false,
                                  );
                                },
                              );
                            },
                          );
                        },
                      );
                    },
                    isDestructive: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF6C63FF), size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
