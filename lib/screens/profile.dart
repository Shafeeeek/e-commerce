// file: screens/profile.dart

import 'package:flutter/material.dart';
import 'package:shop_example/screens/cart_screen.dart';
import 'package:shop_example/screens/main_screen.dart';

class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class MyImage {
  final String image;

  MyImage({required this.image});
}

class _ProfileState extends State<Profile> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  final List<MyImage> images = [
    MyImage(image: 'assets/10.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 45.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Picture
            FadeTransition(
              opacity: _fadeAnimation,
              child: _buildProfilePicture(),
            ),
            const SizedBox(height: 20),

            // User Info
            SlideTransition(
              position: _slideAnimation,
              child: Column(
                children: [
                  _buildUserName(),
                  const SizedBox(height: 8),
                  _buildUserEmail(),
                  const SizedBox(height: 15),
                  _buildUserBio(),
                ],
              ),
            ),

            // Push copyright to bottom
            const Spacer(),

            // Copyright
            FadeTransition(
              opacity: _fadeAnimation,
              child: const Text(
                '© 2025 Shafeeeek. All rights reserved.',
                style: TextStyle(
                  fontSize: 25,
                  color: Color.fromARGB(159, 0, 0, 0),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilePicture() {
    return Hero(
      tag: 'profileImage',
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            images[0].image,
            width: 180,
            height: 180,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const CircleAvatar(
                radius: 90,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildUserName() {
    return const Text(
      'Alaa Shafeek',
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _buildUserEmail() {
    return const Text(
      'alaa.shafeek@yahoo.com',
      style: TextStyle(
        fontSize: 16,
        color: Color.fromARGB(255, 60, 113, 153),
      ),
    );
  }

  Widget _buildUserBio() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.3), width: 1),
      ),
      child: Text(
        'CEO at InterNational Group For Import & Export.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          color: Colors.blue[800],
          height: 1.5,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: const Text(
        "My Profile",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
      ),
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartScreen()),
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MainScreen()),
            );
          },
        ),
      ],
    );
  }
}