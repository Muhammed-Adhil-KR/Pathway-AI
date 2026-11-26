import 'dart:convert';

import 'package:career_guidance/home.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class EnquiryPage extends StatefulWidget {
  @override
  _EnquiryPageState createState() => _EnquiryPageState();
}

class _EnquiryPageState extends State<EnquiryPage> {
  // Lists to store enquirys and their replies
  List<String> enquirys = [];
  List<String> replies = [];

  List<String> ccid_ = <String>[];
  List<String> date_ = <String>[];
  List<String> reply_ = <String>[];

  List<String> enquiry_ = <String>[];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    List<String> ccid = <String>[];
    List<String> date = <String>[];
    List<String> reply = <String>[];
    List<String> enquiry = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      String lid = pref.getString("lid").toString();
      String ip = pref.getString("url").toString();

      String url = ip + "viewenqreply";
      var data = await http.post(Uri.parse(url), body: {'lid': lid});

      var jsondata = json.decode(data.body);

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        ccid.add(arr[i]['id'].toString());
        date.add(arr[i]['date'].toString());
        reply.add(arr[i]['reply'].toString());
        enquiry.add(arr[i]['enquiry'].toString());
      }
      setState(() {
        ccid_ = ccid;
        date_ = date;
        reply_ = reply;
        enquiry_ = enquiry;
      });
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Enquiries"),
      ),
      body: WillPopScope(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/status.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: ccid_.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                onTap: () {},
                title: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Column(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 200,
                        child: Card(
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: Column(
                            children: [
                              SizedBox(height: 16),
                              Row(
                                children: [
                                  SizedBox(width: 10),
                                  Flexible(
                                    flex: 2,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text(" Date")],
                                    ),
                                  ),
                                  Flexible(
                                    flex: 3,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text(date_[index])],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Row(
                                children: [
                                  SizedBox(width: 10),
                                  Flexible(
                                    flex: 2,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text("Enquiry")],
                                    ),
                                  ),
                                  Flexible(
                                    flex: 3,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text(enquiry_[index])],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Row(
                                children: [
                                  SizedBox(width: 10),
                                  Flexible(
                                    flex: 2,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text("Reply")],
                                    ),
                                  ),
                                  Flexible(
                                    flex: 3,
                                    fit: FlexFit.loose,
                                    child: Row(
                                      children: [Text(reply_[index])],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          elevation: 5,
                          margin: EdgeInsets.all(10),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        onWillPop: () async {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => home()));
          return true;
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NewenquiryPage(
                onSubmit: () {
                  // Reload enquiries after submitting a new one
                  load();
                },
              ),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class NewenquiryPage extends StatefulWidget {
  final VoidCallback onSubmit; // Callback function

  NewenquiryPage({required this.onSubmit});

  @override
  _NewenquiryPageState createState() => _NewenquiryPageState();
}

class _NewenquiryPageState extends State<NewenquiryPage> {
  final TextEditingController _enquiryController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // Add a global key for the form

  String? selectedName;
  String? selectedid;
  List<String> names = [];
  List<String> login_id = [];

  @override
  void initState() {
    super.initState();
    fetchNames();
  }

  @override
  void dispose() {
    _enquiryController.dispose();
    super.dispose();
  }

  Future<void> fetchNames() async {
    try {
      final pref = await SharedPreferences.getInstance();

      String url = pref.getString("url").toString();
      var response = await http.post(
        Uri.parse(url + "stafflist"),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'ok') {
          final namesList = data['data'];
          List<String> _names = [];
          List<String> _login_id = [];
          for (int ii = 0; ii < namesList.length; ii++) {
            _names.add(namesList[ii]["name"]);
            _login_id.add(namesList[ii]["id"].toString());
          }
          setState(() {
            names = _names;
            login_id = _login_id;
          });
        } else {
          print('Failed to fetch names');
        }
      } else {
        print('Failed to fetch names');
      }
    } catch (e) {
      print('Error fetching names: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Write a New enquiry"),
      ),
      body: WillPopScope(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/status.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DropdownButton<String>(
                    value: selectedName,
                    hint: Text("Select Name"),
                    onChanged: (String? newValue) {
                      setState(() {
                        int j = names.indexOf(newValue!);
                        selectedid = login_id[j];
                        selectedName = newValue;
                      });
                    },
                    items: names.map((String name) {
                      return DropdownMenuItem<String>(
                        value: name,
                        child: Text(name),
                      );
                    }).toList(),
                  ),
                  TextFormField(
                    controller: _enquiryController,
                    decoration: InputDecoration(
                      hintText: "Enter your enquiry...",
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your enquiry..';
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (selectedid == null) {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text('Error'),
                              content: Text('Please select a staff.'),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context, rootNavigator: true)
                                        .pop();
                                  },
                                  child: Text('OK'),
                                ),
                              ],
                            );
                          },
                        );
                        return;
                      } else if (!_formKey.currentState!.validate()) {
                        print("Not validated");
                      } else {
                        final sh = await SharedPreferences.getInstance();
                        String enquiry = _enquiryController.text.toString();
                        String url = sh.getString("url").toString();
                        String lid = sh.getString("lid").toString();
                        var data =
                            await http.post(Uri.parse(url + "enqadd"), body: {
                          'enquiry': enquiry,
                          'lid': lid,
                          'sid': selectedid,
                        });
                        var jasondata = json.decode(data.body);
                        String status = jasondata['task'].toString();
                        if (status == "ok") {
                          // Call the callback function to reload enquiries
                          widget.onSubmit();
                          // Show success message and navigate back
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Successfully Send'),
                              duration: Duration(seconds: 2),
                            ),
                          );

                          Future.delayed(Duration(seconds: 2), () {
                            Navigator.pop(context);
                          });
                        } else {
                          print("error");
                        }
                      }
                    },
                    child: Text("Submit"),
                  ),
                ],
              ),
            ),
          ),
        ),
        onWillPop: () async {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => EnquiryPage()));
          return true;
        },
      ),
    );
  }
}
