import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  void _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance.collection('users').doc(uid).get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          
          Map<String, dynamic> user = {};
          if (snapshot.data!.exists) {
            user = snapshot.data!.data() as Map<String, dynamic>;
          }

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50, 
                  backgroundImage: NetworkImage(user['photoUrl'] ?? 'https://via.placeholder.com/150')
                ),
                const SizedBox(height: 16),
                Text(user['nama'] ?? 'User', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text(user['email'] ?? '-'),
                const SizedBox(height: 8),
                Text("IG: ${user['instagram'] ?? '-'}", style: const TextStyle(fontSize: 16, color: Colors.grey)),
                const SizedBox(height: 8),
                const Text("NPM: 1462300154", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.indigo)), 
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () => _logout(context),
                  child: const Text('Log Out', style: TextStyle(color: Colors.white)),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}