// import 'dart:convert';
// import 'package:career_guidance/home.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class viewnotificationPage extends StatefulWidget {
//   const viewnotificationPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<viewnotificationPage> createState() => _viewnotificationPageState();
// }
//
// class _viewnotificationPageState extends State<viewnotificationPage> {
//   _viewnotificationPageState() {
//     loadNotifications();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> notification_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> company_ = <String>[];
//
//   Future<void> loadNotifications() async {
//     List<String> id = <String>[];
//     List<String> notification = <String>[];
//     List<String> date = <String>[];
//     List<String> company = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//
//       String url = ip + "stud_viewnotification";
//       print(url);
//       print("=========================");
//
//       var data = await http.post(Uri.parse(url), body: {});
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr);
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         notification.add(arr[i]['notification'].toString());
//         date.add(arr[i]['date'].toString());
//         company.add(arr[i]['COMPANY'].toString());
//       }
//
//       setState(() {
//         id_ = id;
//         notification_ = notification;
//         date_ = date;
//         company_ = company;
//       });
//
//       print(id_.length);
//       print("+++++++++++++++++++++");
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "View All Notifications",
//           style: TextStyle(color: Colors.white),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context, home());
//             print("Back to home");
//           },
//         ),
//       ),
//       body: WillPopScope(
//         onWillPop: () async {
//           Navigator.pop(context, home());
//           return true;
//         },
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [Colors.blue.shade400, Colors.blue.shade900],
//             ),
//           ),
//           child: ListView.builder(
//             physics: const BouncingScrollPhysics(),
//             itemCount: id_.length,
//             itemBuilder: (BuildContext context, int index) {
//               return ListTile(
//                 onTap: () {},
//                 title: Padding(
//                   padding: const EdgeInsets.all(4.0),
//                   child: Column(
//                     children: [
//                       Card(
//                         clipBehavior: Clip.antiAliasWithSaveLayer,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10.0),
//                         ),
//                         elevation: 5,
//                         margin: const EdgeInsets.all(10),
//                         child: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 company_[index],
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                               const SizedBox(height: 8),
//                               Row(
//                                 children: [
//                                   const Text(
//                                     "Date: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                   Expanded(
//                                     child: Text(
//                                       date_[index],
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               Row(
//                                 children: [
//                                   const Text(
//                                     "Notification: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                   Expanded(
//                                     child: Text(
//                                       notification_[index],
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 8),
//                               Align(
//                                 alignment: Alignment.centerRight,
//                                 child: ElevatedButton(
//                                   onPressed: () {
//                                     Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (context) =>
//                                             NotificationDetailsPage(
//                                               company: company_[index],
//                                               date: date_[index],
//                                               notification: notification_[index],
//                                             ),
//                                       ),
//                                     );
//                                   },
//                                   child: const Text('MORE'),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class NotificationDetailsPage extends StatelessWidget {
//   final String company;
//   final String date;
//   final String notification;
//
//   const NotificationDetailsPage({
//     super.key,
//     required this.company,
//     required this.date,
//     required this.notification,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           company,
//           style: const TextStyle(color: Colors.white),
//         ),
//       ),
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Colors.blue.shade400, Colors.blue.shade900],
//           ),
//         ),
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Company Name',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//               ),
//               Text(
//                 company,
//                 style: const TextStyle(fontSize: 16),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Date',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//               ),
//               Text(
//                 date,
//                 style: const TextStyle(fontSize: 16),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Notification',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//               ),
//               Text(
//                 notification,
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }





import 'dart:convert';
import 'package:career_guidance/home.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class viewnotificationPage extends StatefulWidget {
  const viewnotificationPage({super.key, required this.title});

  final String title;

  @override
  State<viewnotificationPage> createState() => _viewnotificationPageState();
}

class _viewnotificationPageState extends State<viewnotificationPage> {
  _viewnotificationPageState() {
    loadNotifications();
  }

  List<String> id_ = <String>[];
  List<String> notification_ = <String>[];
  List<String> date_ = <String>[];
  List<String> company_ = <String>[];

  Future<void> loadNotifications() async {
    List<String> id = <String>[];
    List<String> notification = <String>[];
    List<String> date = <String>[];
    List<String> company = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();

      String url = ip + "stud_viewnotification";
      print(url);
      print("=========================");

      var data = await http.post(Uri.parse(url), body: {});
      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];

      print(arr);
      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        notification.add(arr[i]['notification'].toString());
        date.add(arr[i]['date'].toString());
        company.add(arr[i]['COMPANY'].toString());
      }

      setState(() {
        id_ = id;
        notification_ = notification;
        date_ = date;
        company_ = company;
      });

      print(id_.length);
      print("+++++++++++++++++++++");
      print(status);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "View All Notifications",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, home());
            print("Back to home");
          },
        ),
      ),
      body: WillPopScope(
        onWillPop: () async {
          Navigator.pop(context, home());
          return true;
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue.shade400, Colors.blue.shade900],
            ),
          ),
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: id_.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                onTap: () {},
                title: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    children: [
                      Card(
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        elevation: 5,
                        margin: const EdgeInsets.all(10),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                company_[index],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Text(
                                    "Date: ",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Expanded(
                                    child: Text(
                                      date_[index],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Text(
                                    "Notification: ",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Expanded(
                                    child: Text(
                                      notification_[index],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}