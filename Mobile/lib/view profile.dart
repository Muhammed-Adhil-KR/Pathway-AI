import 'dart:convert';
import 'package:career_guidance/home.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class viewprofilePage extends StatefulWidget {
  const viewprofilePage({super.key, required this.title});

  final String title;

  @override
  State<viewprofilePage> createState() => _viewprofilePageState();
}

class _viewprofilePageState extends State<viewprofilePage> {
  _viewprofilePageState() {
    loadProfile();
  }

  String fname = '';
  String lname = '';
  String place = '';
  String post = '';
  String phone = '';
  String email = '';
  String status = '';

  Future<void> loadProfile() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();

      String url = ip + "stud_viewprofile";
      print(url);
      print("=========================");

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String profileStatus = jsondata['status'];

      if (profileStatus == "ok") {
        setState(() {
          fname = jsondata['fname'].toString();
          lname = jsondata['lname'].toString();
          place = jsondata['place'].toString();
          post = jsondata['post'].toString();
          phone = jsondata['phone'].toString();
          email = jsondata['email'].toString();
          status = profileStatus;
        });
      } else {
        setState(() {
          status = "error";
        });
      }

      print("Status: $profileStatus");
      print("Profile: $fname, $lname, $place, $post, $phone, $email");
    } catch (e) {
      print("Error ------------------- " + e.toString());
      setState(() {
        status = "error";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context, home());
            print("Back to home");
          },
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade400, Colors.blue.shade900],
          ),
        ),
        child: WillPopScope(
          onWillPop: () async {
            Navigator.pop(context, home());
            return true;
          },
          child: status == "ok"
              ? SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // Profile Header
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Text(
                          (fname.isNotEmpty ? fname[0] : '') +
                              (lname.isNotEmpty ? lname[0] : ''),
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$fname $lname',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        email,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                // Profile Card
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Card(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    elevation: 8,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            Colors.blue.shade50,
                          ],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Personal Info Section
                            const Text(
                              'Personal Information',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            const Divider(color: Colors.blue),
                            const SizedBox(height: 10),
                            _buildProfileItem(
                              icon: Icons.person,
                              label: 'First Name',
                              value: fname,
                            ),
                            const SizedBox(height: 10),
                            _buildProfileItem(
                              icon: Icons.person_outline,
                              label: 'Last Name',
                              value: lname,
                            ),
                            const SizedBox(height: 10),
                            _buildProfileItem(
                              icon: Icons.location_city,
                              label: 'Place',
                              value: place,
                            ),
                            const SizedBox(height: 10),
                            _buildProfileItem(
                              icon: Icons.local_post_office,
                              label: 'Post',
                              value: post,
                            ),
                            const SizedBox(height: 20),
                            // Contact Info Section
                            const Text(
                              'Contact Information',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            const Divider(color: Colors.blue),
                            const SizedBox(height: 10),
                            _buildProfileItem(
                              icon: Icons.phone,
                              label: 'Phone',
                              value: phone,
                            ),
                            const SizedBox(height: 10),
                            _buildProfileItem(
                              icon: Icons.email,
                              label: 'Email',
                              value: email,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
              : Center(
            child: status == "error"
                ? const Text(
              "Failed to load profile",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            )
                : const CircularProgressIndicator(
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue.shade700, size: 24),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
        ),
      ],
    );
  }
}