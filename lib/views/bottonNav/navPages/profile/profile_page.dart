import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ovchi/providers/user_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Widget buildItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? Color(0xFF0B7285)),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget dividerWidget() {
    return Divider(thickness: 0.8, indent: 16, endIndent: 16);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Mening profilim",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),

        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<UserProvider>(
              builder: (context, user, child) => Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: Colors.green.shade600,
                      ),
                    ),

                    SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.nameOfUser,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),

                          Text(
                            user.emailOfUser,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, "/edit_profile");
                      },
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            buildItem(
              icon: Icons.local_shipping_outlined,
              title: "Buyurtmalarim",
              onTap: () => Navigator.pushNamed(context, "/orders"),
            ),

            dividerWidget(),

            buildItem(
              icon: Icons.discount_outlined,
              title: "Kuponlarim",
              onTap: () => Navigator.pushNamed(context, "/coupons"),
            ),
            dividerWidget(),
            buildItem(
              icon: Icons.support_agent,
              title: "support",
              onTap: () => Navigator.pushNamed(context, "/support"),
            ),
            dividerWidget(),
            buildItem(
              icon: Icons.policy_outlined,
              title: "terms and policies",
              onTap: () async {
                final Uri url = Uri.parse(
                  "https://sites.google.com/view/ovchi-market/home",
                );
                if (!await launchUrl(url, mode: LaunchMode.platformDefault)) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("url_launch_error")));
                }
              },
            ),
            dividerWidget(),

            buildItem(
              icon: Icons.logout_outlined,
              title: "Chiqish",
              iconColor: Colors.red,
              onTap: () async {
                Provider.of<UserProvider>(
                  context,
                  listen: false,
                ).declineProvider();

                await FirebaseAuth.instance.signOut();

                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/login",
                  (route) => true,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
