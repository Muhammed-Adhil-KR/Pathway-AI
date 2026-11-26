// import 'dart:convert';
// import 'package:career_guidance/viewcollege.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class viewcoursesPage extends StatefulWidget {
//   const viewcoursesPage({super.key, required this.title});
//
//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.
//
//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".
//
//   final String title;
//
//   @override
//   State<viewcoursesPage> createState() => _viewcoursesPageState();
// }
//
// class _viewcoursesPageState extends State<viewcoursesPage> {
//   // int _counter = 0;
//
//   _viewcoursesPageState() {
//     load();
//   }
//
//   List<String> ccid_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> details_ = <String>[];
//   List<String> cname_ = <String>[];
//
//   Future<void> load() async {
//     List<String> ccid = <String>[];
//     List<String> date = <String>[];
//     List<String> details = <String>[];
//     List<String> cname = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String vid = pref.getString("cid").toString();
//       String ip = pref.getString("url").toString();
//       // String lid= pref.getString("lid").toString();
//
//       String url = ip + "viewcourses";
//       print(url);
//       var data = await http.post(Uri.parse(url), body: {'cid': vid});
//
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr);
//
//       print(arr.length);
//
//       // List<String> schid_ = <String>[];
//       // List<String> date_ = <String>[];
//       // List<String> type_ = <String>[];
//
//       for (int i = 0; i < arr.length; i++) {
//         ccid.add(arr[i]['id'].toString());
//         date.add(arr[i]['date'].toString());
//         details.add(arr[i]['details'].toString());
//         cname.add(arr[i]['name'].toString());
//       }
//       setState(() {
//         ccid_ = ccid;
//         date_ = date;
//         details_ = details;
//         cname_ = cname;
//       });
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//       //there is error during converting file image to base64 encoding.
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//         appBar: AppBar(
//             title: new Text(
//               "Courses",
//               style: new TextStyle(color: Colors.white),
//             ),
//             leading: new IconButton(
//               icon: new Icon(Icons.arrow_back),
//               onPressed: () {
//                 Navigator.pop(context, viewcollegepagePage);
//                 // Navigator.pushNamed(context, '/home');
//                 // Navigator.push(context, MaterialPageRoute(builder: (context) => const  MyHomePage(title: '',)),);
//                 print("Hello");
//                 // Navigator.push(
//                 //   context,
//                 //   MaterialPageRoute(builder: (context) => ThirdScreen()),
//                 // );
//               },
//             )),
//         body: WillPopScope(
//           child: Container(
//            decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [Colors.blue.shade400, Colors.blue.shade900],
//           ),
//         ),
//             child: ListView.builder(
//               physics: BouncingScrollPhysics(),
//               // padding: EdgeInsets.all(5.0),
//               // shrinkWrap: true,
//               itemCount: ccid_.length,
//               itemBuilder: (BuildContext context, int index) {
//                 return ListTile(
//                   onTap: () {},
//                   title: Padding(
//                       padding: const EdgeInsets.all(4.0),
//                       child: Column(
//                         children: [
//                           Container(
//                             width: MediaQuery.of(context).size.width,
//                             height: 195,
//                             child: Card(
//                               clipBehavior: Clip.antiAliasWithSaveLayer,
//                               child: Column(
//                                 children: [
//                                   SizedBox(
//                                     height: 16,
//                                   ),
//                                   Row(
//                                     children: [
//                                       SizedBox(
//                                         width: 10,
//                                       ),
//
//                                       Flexible(
//                                           flex: 2,
//                                           fit: FlexFit.loose,
//                                           child: Row(children: [Text("Date")])),
//                                       Flexible(
//                                           flex: 3,
//                                           fit: FlexFit.loose,
//                                           child: Row(
//                                               children: [Text(date_[index])])),
//
//                                       // Text("Place"),
//                                       // Text(place_[index])
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: 16,
//                                   ),
//                                   Row(
//                                     children: [
//                                       SizedBox(
//                                         width: 10,
//                                       ),
//
//                                       Flexible(
//                                           flex: 2,
//                                           fit: FlexFit.loose,
//                                           child: Row(children: [Text("Name")])),
//                                       Flexible(
//                                           flex: 3,
//                                           fit: FlexFit.loose,
//                                           child: Row(
//                                               children: [Text(cname_[index])])),
//
//                                       // Text("Place"),
//                                       // Text(place_[index])
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: 16,
//                                   ),
//                                   Row(
//                                     children: [
//                                       SizedBox(
//                                         width: 10,
//                                       ),
//
//                                       Flexible(
//                                           flex: 2,
//                                           fit: FlexFit.loose,
//                                           child:
//                                               Row(children: [Text("Details")])),
//                                       Flexible(
//                                           flex: 3,
//                                           fit: FlexFit.loose,
//                                           child: Row(children: [
//                                             Text(details_[index])
//                                           ])),
//
//                                       // Text("Place"),
//                                       // Text(place_[index])
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10.0),
//                               ),
//                               elevation: 5,
//                               margin: EdgeInsets.all(10),
//                             ),
//                           ),
//                         ],
//                       )),
//                 );
//               },
//             ),
//           ),
//           onWillPop: () async {
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => viewcollegepagePage(
//                           title: 'sd',
//                         )));
//             return true;
//           },
//         )
//
//         // This trailing comma makes auto-formatting nicer for build methods.
//         );
//   }
// }



//
// import 'dart:convert';
// import 'package:career_guidance/viewcollege.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class viewcoursesPage extends StatefulWidget {
//   const viewcoursesPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<viewcoursesPage> createState() => _viewcoursesPageState();
// }
//
// class _viewcoursesPageState extends State<viewcoursesPage> {
//   _viewcoursesPageState() {
//     load();
//   }
//
//   List<String> ccid_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> details_ = <String>[];
//   List<String> cname_ = <String>[];
//   List<bool> isExpanded_ = <bool>[]; // Track expansion state for each course
//
//   Future<void> load() async {
//     List<String> ccid = <String>[];
//     List<String> date = <String>[];
//     List<String> details = <String>[];
//     List<String> cname = <String>[];
//     List<bool> isExpanded = <bool>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String vid = pref.getString("cid").toString();
//       String ip = pref.getString("url").toString();
//
//       String url = ip + "viewcourses";
//       print(url);
//       var data = await http.post(Uri.parse(url), body: {'cid': vid});
//
//       var jsondata = json.decode(data.body);
//       String status = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       print(arr);
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         ccid.add(arr[i]['id'].toString());
//         date.add(arr[i]['date'].toString());
//         details.add(arr[i]['details'].toString());
//         cname.add(arr[i]['name'].toString());
//         isExpanded.add(false); // Initialize all cards as collapsed
//       }
//       setState(() {
//         ccid_ = ccid;
//         date_ = date;
//         details_ = details;
//         cname_ = cname;
//         isExpanded_ = isExpanded;
//       });
//       print(status);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   // Helper function to truncate text
//   String truncateText(String text, int maxLength) {
//     if (text.length <= maxLength) return text;
//     return text.substring(0, maxLength) + '...';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Courses",
//           style: TextStyle(color: Colors.white),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: WillPopScope(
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
//             itemCount: ccid_.length,
//             itemBuilder: (BuildContext context, int index) {
//               return Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child: Card(
//                   clipBehavior: Clip.antiAliasWithSaveLayer,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10.0),
//                   ),
//                   elevation: 5,
//                   margin: const EdgeInsets.all(10),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(10.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const SizedBox(height: 6),
//                             Row(
//                               children: [
//                                 const Flexible(
//                                   flex: 2,
//                                   fit: FlexFit.loose,
//                                   child: Text(
//                                     "Area: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(
//                                   flex: 3,
//                                   fit: FlexFit.loose,
//                                   child: Text(date_[index]),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 const Flexible(
//                                   flex: 2,
//                                   fit: FlexFit.loose,
//                                   child: Text(
//                                     "Name: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(
//                                   flex: 3,
//                                   fit: FlexFit.loose,
//                                   child: Text(cname_[index]),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 16),
//                             Row(
//                               children: [
//                                 const Flexible(
//                                   flex: 2,
//                                   fit: FlexFit.loose,
//                                   child: Text(
//                                     "Details: ",
//                                     style: TextStyle(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                                 Flexible(
//                                   flex: 3,
//                                   fit: FlexFit.loose,
//                                   child: Text(
//                                     isExpanded_[index]
//                                         ? details_[index]
//                                         : truncateText(details_[index], 50),
//                                     style: const TextStyle(fontSize: 14),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                         child: Align(
//                           alignment: Alignment.centerRight,
//                           child: TextButton(
//                             onPressed: () {
//                               setState(() {
//                                 isExpanded_[index] = !isExpanded_[index];
//                               });
//                             },
//                             child: Text(
//                               isExpanded_[index] ? "Less" : "More",
//                               style: const TextStyle(color: Colors.blue),
//                             ),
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
//         onWillPop: () async {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => const viewcollegepagePage(
//                 title: 'sd',
//               ),
//             ),
//           );
//           return true;
//         },
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:career_guidance/viewcollege.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class viewcoursesPage extends StatefulWidget {
  const viewcoursesPage({super.key, required this.title});

  final String title;

  @override
  State<viewcoursesPage> createState() => _viewcoursesPageState();
}

class _viewcoursesPageState extends State<viewcoursesPage> {
  _viewcoursesPageState() {
    load();
  }

  List<String> ccid_ = <String>[];
  List<String> date_ = <String>[];
  List<String> details_ = <String>[];
  List<String> cname_ = <String>[];
  List<bool> isExpanded_ = <bool>[]; // Track expansion state for each course

  Future<void> load() async {
    List<String> ccid = <String>[];
    List<String> date = <String>[];
    List<String> details = <String>[];
    List<String> cname = <String>[];
    List<bool> isExpanded = <bool>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String vid = pref.getString("cid").toString();
      String ip = pref.getString("url").toString();

      String url = ip + "viewcourses";
      print(url);
      var data = await http.post(Uri.parse(url), body: {'cid': vid});

      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];

      print(arr);
      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        ccid.add(arr[i]['id'].toString());
        date.add(arr[i]['date'].toString());
        details.add(arr[i]['details'].toString());
        cname.add(arr[i]['name'].toString());
        isExpanded.add(false); // Initialize all cards as collapsed
      }
      setState(() {
        ccid_ = ccid;
        date_ = date;
        details_ = details;
        cname_ = cname;
        isExpanded_ = isExpanded;
      });
      print(status);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  // Helper function to truncate text
  String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return text.substring(0, maxLength) + '...';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Courses",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: WillPopScope(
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
            itemCount: ccid_.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                child: Card(
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  elevation: 4,
                  margin: const EdgeInsets.all(0),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Course Name
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Name: ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                cname_[index],
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Area (Date)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Area: ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                date_[index],
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Details
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Details: ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                isExpanded_[index]
                                    ? details_[index]
                                    : truncateText(details_[index], 50),
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // More/Less Button
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              setState(() {
                                isExpanded_[index] = !isExpanded_[index];
                              });
                            },
                            child: Text(
                              isExpanded_[index] ? "Less" : "More",
                              style: const TextStyle(
                                color: Colors.blue,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        onWillPop: () async {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const viewcollegepagePage(
                title: 'sd',
              ),
            ),
          );
          return true;
        },
      ),
    );
  }
}