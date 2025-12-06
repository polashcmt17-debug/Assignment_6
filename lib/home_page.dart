import 'package:flutter/material.dart';
import 'package:pk01141/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HomePage"),
        backgroundColor: const Color.fromARGB(255, 100, 20, 197),
      ),

      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 212, 18, 18),
              ),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("01141_POLASH KUMAR"),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color.fromARGB(255, 204, 218, 8),
        foregroundColor: const Color.fromARGB(255, 158, 7, 228),
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/pk01141.png",
              height: 200,
            ),

            const SizedBox(height: 20),

            // -----------------------------
            // 🔥 All Buttons inside ONE ROW
            // -----------------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Elevated button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    );
                  },
                  child: const Text("Elevated"),
                ),

                const SizedBox(width: 10),

                // Hello button
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Hello"),
                ),

                const SizedBox(width: 10),

                // Outline button
                OutlinedButton(
                  onPressed: () {},
                  child: const Text("Outline"),
                ),

                const SizedBox(width: 10),

                // Home button
                TextButton(
                  onPressed: () {},
                  child: const Text("Home"),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
