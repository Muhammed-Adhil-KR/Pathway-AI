import 'package:career_guidance/view%20job%20notification.dart';
import 'package:flutter/material.dart';
import 'package:career_guidance/drawer.dart';
import 'package:flutter/services.dart';

class home extends StatefulWidget {
  const home({Key? key}) : super(key: key);

  @override
  State<home> createState() => homeState();
}

class homeState extends State<home> {
  Future<bool> showExitConfirmationDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Confirm Exit'),
          content: Text('Do you want to exit the app?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                SystemNavigator.pop();
              },
              child: Text('Yes'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: Text('No'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("HOME"),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(8),
              elevation: 4,
              backgroundColor: Colors.white, // or any color you like
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => viewnotificationPage(title: '',),));
            },
            child: const Icon(
              Icons.notifications,
              color: Colors.black, // icon color
            ),
          ),
        ],
      ),

      drawer: const Drawerclass(),
      body: WillPopScope(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/chat.jpeg'),
              fit: BoxFit.cover,
            ),
          ),
          child: const SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Add your column children here
                ],
              ),
            ),
          ),
        ),
        onWillPop: () async {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => home()));
          return true;
        },
      ),
    );
  }
}
