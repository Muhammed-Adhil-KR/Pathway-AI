// import 'dart:convert';
// import 'package:career_guidance/home.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'package:career_guidance/viewcourses.dart';
//
// class viewcollegepagePage extends StatefulWidget {
//   const viewcollegepagePage({super.key, required this.title});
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
//   State<viewcollegepagePage> createState() => _viewcollegepagePage();
// }
//
// class _viewcollegepagePage extends State<viewcollegepagePage> {
//   // int _counter = 0;
//
//   _viewcollegepagePage() {
//     view_college();
//   }
//
//   List<String> cid_ = <String>[];
//   List<String> cname_ = <String>[];
//   List<String> cphoto_ = <String>[];
//   List<String> caddress_ = <String>[];
//   List<String> cphone_ = <String>[];
//   List<String> cemail_ = <String>[];
//
//   Future<void> view_college() async {
//     List<String> cid = <String>[];
//     List<String> cname = <String>[];
//     List<String> cphoto = <String>[];
//     List<String> caddress = <String>[];
//     List<String> cemail = <String>[];
//     List<String> cphone = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       // String lid= pref.getString("lid").toString();
//
//       String url = ip + "viewcollege";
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
//
//       print(arr.length);
//
//       for (int i = 0; i < arr.length; i++) {
//         print("okkkkkkkkkkkkkkkkkkkkkkkk");
//         cid.add(arr[i]['id'].toString());
//         cname.add(arr[i]['name'].toString());
//         cphoto.add(ip + arr[i]['image'].toString());
//         caddress.add(arr[i]['place'].toString() +
//             "\n" +
//             arr[i]['post'].toString() +
//             "\n" +
//             arr[i]['pin'].toString());
//         cphone.add(arr[i]['phone'].toString());
//         cemail.add(arr[i]['email'].toString());
//         print("ppppppppppppppppppp");
//       }
//
//       setState(() {
//         cid_ = cid;
//         cname_ = cname;
//         cphoto_ = cphoto;
//         caddress_ = caddress;
//         cemail_ = cemail;
//         cphone_ = cphone;
//       });
//
//       print(cid_.length);
//       print("+++++++++++++++++++++");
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
//               "Colleges",
//               style: new TextStyle(color: Colors.white),
//             ),
//             leading: new IconButton(
//               icon: new Icon(Icons.arrow_back),
//               onPressed: () {
//                 Navigator.pop(context, home);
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
//             decoration: BoxDecoration(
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
//               itemCount: cid_.length,
//               itemBuilder: (BuildContext context, int index) {
//                 return ListTile(
//                   onLongPress: () {
//                     print("long press" + index.toString());
//                   },
//                   title: Padding(
//                       padding: const EdgeInsets.all(4.0),
//                       child: Column(
//                         children: [
//                           Container(
//                             width: MediaQuery.of(context).size.width,
//                             height: 500,
//                             child: Card(
//                               clipBehavior: Clip.antiAliasWithSaveLayer,
//                               child: Column(
//                                 children: [
//                                   SizedBox(
//                                     height: 5,
//                                   ),
//
//                                   Container(
//                                     padding: EdgeInsets.all(5),
//                                     child: SizedBox(
//                                       width: MediaQuery.of(context).size.width,
//                                       height: 200,
//                                       child: Image.network(
//                                         cphoto_[index],
//                                         fit: BoxFit.fill,
//                                       ),
//                                     ),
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
//
//                                   SizedBox(
//                                     height: 16,
//                                   ),
//                                   // Row(
//                                   //   children: [
//                                   //     SizedBox(
//                                   //       width: 10,
//                                   //     ),
//                                   //
//                                   //     Flexible(
//                                   //         flex: 2,
//                                   //         fit: FlexFit.loose,
//                                   //         child:
//                                   //             Row(children: [Text("Address")])),
//                                   //     Flexible(
//                                   //         flex: 3,
//                                   //         fit: FlexFit.loose,
//                                   //         child: Row(children: [
//                                   //           Text(caddress_[index])
//                                   //         ])),
//                                   //
//                                   //     // Text("Place"),
//                                   //     // Text(place_[index])
//                                   //   ],
//                                   // ),
//
//                                   Container(
//                                     width: MediaQuery.of(context).size.width, // Use screen width
//                                     child: Row(
//                                       children: [
//                                         SizedBox(width: 10),
//                                         Flexible(
//                                           flex: 2,
//                                           fit: FlexFit.loose,
//                                           child: Row(children: [Text("Address")]),
//                                         ),
//                                         Flexible(
//                                           flex: 3,
//                                           fit: FlexFit.loose,
//                                           child: Row(children: [Text(caddress_[index])]),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     height: 9,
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
//                                               Row(children: [Text("Phone")])),
//                                       Flexible(
//                                           flex: 3,
//                                           fit: FlexFit.loose,
//                                           child: Row(children: [
//                                             Text(cphone_[index])
//                                           ])),
//
//                                       // Text("Place"),
//                                       // Text(place_[index])
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: 9,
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
//                                               Row(children: [Text("Email")])),
//                                       Flexible(
//                                           flex: 3,
//                                           fit: FlexFit.loose,
//                                           child: Row(children: [
//                                             Text(cemail_[index])
//                                           ])),
//
//                                       // Text("Place"),
//                                       // Text(place_[index])
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: 9,
//                                   ),
//
//                                   Container(
//                                     padding: EdgeInsets.all(5.0),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         SizedBox(
//                                           width: 10.0,
//                                         ),
//                                         ElevatedButton(
//                                           onPressed: () async {
//                                             SharedPreferences prefs =
//                                                 await SharedPreferences
//                                                     .getInstance();
//                                             prefs.setString('cid', cid_[index]);
//
//                                             Navigator.push(
//                                               context,
//                                               MaterialPageRoute(
//                                                   builder: (context) =>
//                                                       viewcoursesPage(
//                                                         title: 'vc',
//                                                       )),
//                                             );
//                                           },
//                                           child: Text('COURSES'),
//                                         ),
//                                       ],
//                                     ),
//                                   )
//
//                                   // Column(
//                                   //     mainAxisAlignment: MainAxisAlignment.start,
//                                   //     crossAxisAlignment: CrossAxisAlignment.start,
//                                   //     children:[
//                                   //   Text('Title'),
//                                   //   Text('Subtitle')
//                                   // ])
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
//                 context, MaterialPageRoute(builder: (context) => home()));
//             return true;
//           },
//         )
//
//         // This trailing comma makes auto-formatting nicer for build methods.
//         );
//   }
// }


//
//
// import 'dart:convert';
// import 'package:career_guidance/home.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:career_guidance/viewcourses.dart';
//
// // New CollegeDetailsPage to show full details
// class CollegeDetailsPage extends StatelessWidget {
//   final String id;
//   final String name;
//   final String photo;
//   final String address;
//   final String phone;
//   final String email;
//
//   const CollegeDetailsPage({
//     super.key,
//     required this.id,
//     required this.name,
//     required this.photo,
//     required this.address,
//     required this.phone,
//     required this.email,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "College Details",
//           style: TextStyle(color: Colors.white),
//         ),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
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
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: double.infinity,
//                   height: 250,
//                   child: Image.network(
//                     photo,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Center(child: Text("Image not available"));
//                     },
//                   ),
//                 ),
//                 SizedBox(height: 16),
//                 Text(
//                   "Name",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 SizedBox(height: 8),
//                 Text(name, style: TextStyle(fontSize: 16)),
//                 SizedBox(height: 16),
//                 Text(
//                   "Address",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 SizedBox(height: 8),
//                 Text(address, style: TextStyle(fontSize: 16)),
//                 SizedBox(height: 16),
//                 Text(
//                   "Phone",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 SizedBox(height: 8),
//                 Text(phone, style: TextStyle(fontSize: 16)),
//                 SizedBox(height: 16),
//                 Text(
//                   "Email",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 SizedBox(height: 8),
//                 Text(email, style: TextStyle(fontSize: 16)),
//                 SizedBox(height: 16),
//                 Text(
//                   "College ID",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 SizedBox(height: 8),
//                 Text(id, style: TextStyle(fontSize: 16)),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class viewcollegepagePage extends StatefulWidget {
//   const viewcollegepagePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<viewcollegepagePage> createState() => _viewcollegepagePage();
// }
//
// class _viewcollegepagePage extends State<viewcollegepagePage> {
//   _viewcollegepagePage() {
//     view_college();
//   }
//
//   List<String> cid_ = <String>[];
//   List<String> cname_ = <String>[];
//   List<String> cphoto_ = <String>[];
//   List<String> caddress_ = <String>[];
//   List<String> cphone_ = <String>[];
//   List<String> cemail_ = <String>[];
//
//   Future<void> view_college() async {
//     List<String> cid = <String>[];
//     List<String> cname = <String>[];
//     List<String> cphoto = <String>[];
//     List<String> caddress = <String>[];
//     List<String> cemail = <String>[];
//     List<String> cphone = <String>[];
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//
//       String url = ip + "viewcollege";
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
//         print("okkkkkkkkkkkkkkkkkkkkkkkk");
//         cid.add(arr[i]['id'].toString());
//         cname.add(arr[i]['name'].toString());
//         cphoto.add(ip + arr[i]['image'].toString());
//         caddress.add(arr[i]['place'].toString() +
//             "\n" +
//             arr[i]['post'].toString() +
//             "\n" +
//             arr[i]['pin'].toString());
//         cphone.add(arr[i]['phone'].toString());
//         cemail.add(arr[i]['email'].toString());
//         print("ppppppppppppppppppp");
//       }
//
//       setState(() {
//         cid_ = cid;
//         cname_ = cname;
//         cphoto_ = cphoto;
//         caddress_ = caddress;
//         cemail_ = cemail;
//         cphone_ = cphone;
//       });
//
//       print(cid_.length);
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
//         title: Text(
//           "Colleges",
//           style: TextStyle(color: Colors.white),
//         ),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context, home);
//             print("Hello");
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
//             physics: BouncingScrollPhysics(),
//             itemCount: cid_.length,
//             itemBuilder: (BuildContext context, int index) {
//               return ListTile(
//                 onLongPress: () {
//                   print("long press" + index.toString());
//                 },
//                 title: Padding(
//                   padding: const EdgeInsets.all(4.0),
//                   child: Column(
//                     children: [
//                       Container(
//                         width: MediaQuery.of(context).size.width,
//                         height: 500,
//                         child: Card(
//                           clipBehavior: Clip.antiAliasWithSaveLayer,
//                           child: Column(
//                             children: [
//                               SizedBox(height: 5),
//                               Container(
//                                 padding: EdgeInsets.all(5),
//                                 child: SizedBox(
//                                   width: MediaQuery.of(context).size.width,
//                                   height: 200,
//                                   child: Image.network(
//                                     cphoto_[index],
//                                     fit: BoxFit.fill,
//                                     errorBuilder: (context, error, stackTrace) {
//                                       return Center(
//                                           child: Text("Image not available"));
//                                     },
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(height: 16),
//                               Container(
//                                 width: MediaQuery.of(context).size.width,
//                                 child: Row(
//                                   children: [
//                                     SizedBox(width: 10),
//                                     Flexible(
//                                       flex: 2,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         "Name",
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                     Flexible(
//                                       flex: 3,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         cname_[index],
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(height: 16),
//                               Container(
//                                 width: MediaQuery.of(context).size.width,
//                                 child: Row(
//                                   children: [
//                                     SizedBox(width: 10),
//                                     Flexible(
//                                       flex: 2,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         "Address",
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                     Flexible(
//                                       flex: 3,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         caddress_[index],
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(height: 9),
//                               Container(
//                                 width: MediaQuery.of(context).size.width,
//                                 child: Row(
//                                   children: [
//                                     SizedBox(width: 10),
//                                     Flexible(
//                                       flex: 2,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         "Phone",
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                     Flexible(
//                                       flex: 3,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         cphone_[index],
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(height: 9),
//                               Container(
//                                 width: MediaQuery.of(context).size.width,
//                                 child: Row(
//                                   children: [
//                                     SizedBox(width: 10),
//                                     Flexible(
//                                       flex: 2,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         "Email",
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                     Flexible(
//                                       flex: 3,
//                                       fit: FlexFit.loose,
//                                       child: Text(
//                                         cemail_[index],
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(height: 9),
//                               Container(
//                                 padding: EdgeInsets.all(5.0),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     SizedBox(width: 10.0),
//                                     ElevatedButton(
//                                       onPressed: () async {
//                                         SharedPreferences prefs =
//                                         await SharedPreferences.getInstance();
//                                         prefs.setString('cid', cid_[index]);
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (context) => viewcoursesPage(
//                                               title: 'vc',
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                       child: Text('COURSES'),
//                                     ),
//                                     SizedBox(width: 10.0),
//                                     ElevatedButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (context) =>
//                                                 CollegeDetailsPage(
//                                                   id: cid_[index],
//                                                   name: cname_[index],
//                                                   photo: cphoto_[index],
//                                                   address: caddress_[index],
//                                                   phone: cphone_[index],
//                                                   email: cemail_[index],
//                                                 ),
//                                           ),
//                                         );
//                                       },
//                                       child: Text('MORE'),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10.0),
//                           ),
//                           elevation: 5,
//                           margin: EdgeInsets.all(10),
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
//           Navigator.push(context, MaterialPageRoute(builder: (context) => home()));
//           return true;
//         },
//       ),
//     );
//   }
// }





import 'dart:convert';
import 'package:career_guidance/home.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:career_guidance/viewcourses.dart';

// New CollegeDetailsPage to show full details
class CollegeDetailsPage extends StatelessWidget {
  final String id;
  final String name;
  final String photo;
  final String address;
  final String phone;
  final String email;

  const CollegeDetailsPage({
    super.key,
    required this.id,
    required this.name,
    required this.photo,
    required this.address,
    required this.phone,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "College Details",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 250,
                  child: Image.network(
                    photo,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(child: Text("Image not available"));
                    },
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "Name",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(name, style: TextStyle(fontSize: 16)),
                SizedBox(height: 16),
                Text(
                  "Address",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(address, style: TextStyle(fontSize: 16)),
                SizedBox(height: 16),
                Text(
                  "Phone",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(phone, style: TextStyle(fontSize: 16)),
                SizedBox(height: 16),
                Text(
                  "Email",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(email, style: TextStyle(fontSize: 16)),
                SizedBox(height: 16),
                Text(
                  "College ID",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(id, style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class viewcollegepagePage extends StatefulWidget {
  const viewcollegepagePage({super.key, required this.title});

  final String title;

  @override
  State<viewcollegepagePage> createState() => _viewcollegepagePage();
}

class _viewcollegepagePage extends State<viewcollegepagePage> {
  _viewcollegepagePage() {
    view_college();
  }

  List<String> cid_ = <String>[];
  List<String> cname_ = <String>[];
  List<String> cphoto_ = <String>[];
  List<String> caddress_ = <String>[];
  List<String> cphone_ = <String>[];
  List<String> cemail_ = <String>[];

  Future<void> view_college() async {
    List<String> cid = <String>[];
    List<String> cname = <String>[];
    List<String> cphoto = <String>[];
    List<String> caddress = <String>[];
    List<String> cemail = <String>[];
    List<String> cphone = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();

      String url = ip + "viewcollege";
      print(url);
      print("=========================");

      var data = await http.post(Uri.parse(url), body: {});
      var jsondata = json.decode(data.body);
      String status = jsondata['status'];

      var arr = jsondata["data"];

      print(arr);
      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        print("okkkkkkkkkkkkkkkkkkkkkkkk");
        cid.add(arr[i]['id'].toString());
        cname.add(arr[i]['name'].toString());
        cphoto.add(ip + arr[i]['image'].toString());
        caddress.add(arr[i]['place'].toString() +
            "\n" +
            arr[i]['post'].toString() +
            "\n" +
            arr[i]['pin'].toString());
        cphone.add(arr[i]['phone'].toString());
        cemail.add(arr[i]['email'].toString());
        print("ppppppppppppppppppp");
      }

      setState(() {
        cid_ = cid;
        cname_ = cname;
        cphoto_ = cphoto;
        caddress_ = caddress;
        cemail_ = cemail;
        cphone_ = cphone;
      });

      print(cid_.length);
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
          "Colleges",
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
        onWillPop: () async {
          Navigator.push(context, MaterialPageRoute(builder: (context) => home()));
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
            itemCount: cid_.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(10.0)),
                        child: SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: Image.network(
                            cphoto_[index],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(child: Text("Image not available"));
                            },
                          ),
                        ),
                      ),
                      // Details
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Name
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Name:",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    cname_[index],
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Address
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Address:",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    caddress_[index],
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Phone
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Phone:",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    cphone_[index],
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Email
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    "Email:",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    cemail_[index],
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(
                              onPressed: () async {
                                SharedPreferences prefs = await SharedPreferences.getInstance();
                                prefs.setString('cid', cid_[index]);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => viewcoursesPage(title: 'vc'),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              ),
                              child: const Text('COURSES'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CollegeDetailsPage(
                                      id: cid_[index],
                                      name: cname_[index],
                                      photo: cphoto_[index],
                                      address: caddress_[index],
                                      phone: cphone_[index],
                                      email: cemail_[index],
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              ),
                              child: const Text('MORE'),
                            ),
                          ],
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