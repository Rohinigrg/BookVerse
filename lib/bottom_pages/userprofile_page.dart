import 'package:book_verse/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 18,
            color: AppColor.primary,
          ),
        ),
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: AppColor.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Details

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage(
                      'assets/images/profile_image.png',
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Rohini Gurung',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primary,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'rohini@gmail.com',
                    style: TextStyle(color: AppColor.grey),
                  ),

                  const SizedBox(height: 12),

                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Edit Profile'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Profile Options
            profileOption(
              icon: Icons.shopping_bag_outlined,
              title: 'My Orders',
              onTap: () {},
            ),

            profileOption(
              icon: Icons.favorite_border,
              title: 'My Wishlist',
              onTap: () {},
            ),

            profileOption(
              icon: Icons.location_on_outlined,
              title: 'My Address',
              onTap: () {},
            ),

            profileOption(
              icon: Icons.payment,
              title: 'Payment Methods',
              onTap: () {},
            ),

            profileOption(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () {},
            ),

            profileOption(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // Logout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout),
                label: const Text('Log Out'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.lightBrown,
                  foregroundColor: AppColor.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget profileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      color: AppColor.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppColor.primary),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
