import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  // logout user
  void logout() {
    FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              // drawer header with image and title
              DrawerHeader(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/MIITGuide.png',
                      width: 80, // Adjust size as needed
                      height: 80,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "M I I T G u i d e",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.inversePrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // home tile
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.home,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: Text("H O M E"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, 'home_page');
                  },
                ),
              ),

              // profile tile
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.person,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("P R O F I L E"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, 'profile_page');
                  },
                ),
              ),

              // Augmented Reality tile
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.airplay,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("A U G M E N T E D\nR E A L I T Y"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, 'ar_page');
                  },
                ),
              ),

              // Facilities tile
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.apartment,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("F A C I L I T I E S"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, 'facilities_page');
                  },
                ),
              ),

              // Directory tile
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.attribution,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("D I R E C T O R Y"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, 'directory_page');
                  },
                ),
              ),

              // News and Event tile
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.newspaper,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("N E W S   &   E V E N T"),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, 'news_page');
                  },
                ),
              ),
            ],
          ),

          // logout tile
          Padding(
            padding: const EdgeInsets.only(left: 25.0, bottom: 25),
            child: ListTile(
              leading: Icon(
                Icons.logout,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
              title: const Text("L O G O U T"),
              onTap: () {
                Navigator.pop(context);
                logout();
              },
            ),
          ),
        ],
      ),
    );
  }
}
