import 'package:flutter/material.dart';
import 'package:iti_flutter_projec/core/utils/app_theme.dart';
import 'package:iti_flutter_projec/core/routes/app_routes.dart';

class CustomBottomSheet {
  // Custom bottom sheet widget with a title and a list of items
  final String title;
  final List<String> items;

  CustomBottomSheet({required this.title, required this.items});

  void showCustomModalBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    themeNotifier.value == ThemeMode.dark
                        ? Icons.light_mode
                        : Icons.dark_mode,
                    color: Theme.of(context).iconTheme.color,
                  ),
                  onPressed: () {
                    themeNotifier.value = themeNotifier.value == ThemeMode.light
                        ? ThemeMode.dark
                        : ThemeMode.light;
                  },
                ),
              ],
            ),

            const SizedBox(height: 10),

            ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text('help'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('profile'),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.profile);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('logout'),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.login);
              },
            ),
            ListTile(
              leading: const Icon(Icons.close),
              title: const Text('close'),
              onTap: () {
                Navigator.of(context).pop(); // Close the bottom sheet
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('settings'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
