import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_app/pages/list_page.dart';
import 'package:state_app/pages/setting_page.dart';
import 'package:state_app/provider/list_map_provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
    required this.title,
    this.isUpdate = false,
    this.initialName,
    this.initialNumber,
    this.editIdx,
  });

  final String title;
  final bool isUpdate;
  final int? editIdx;
  final String? initialName;
  final String? initialNumber;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.initialName);
    phoneNumberController = TextEditingController(text: widget.initialNumber);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // print('main build!');
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          PopupMenuButton(
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.settings),
                      SizedBox(width: 11),
                      Text("Settings"),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SettingPage();
                        },
                      ),
                    );
                  },
                ),
              ];
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              SizedBox(height: 11),
              TextField(
                controller: phoneNumberController,
                decoration: InputDecoration(
                  labelText: 'Contact',
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              SizedBox(height: 11),
              ElevatedButton(
                onPressed: () {
                  var name = nameController.text.toString();
                  var phoneNumber = phoneNumberController.text.toString();
                  widget.isUpdate
                      ? context.read<ListMapProvider>().updateData({
                          'name': name,
                          'mobNo': phoneNumber,
                        }, widget.editIdx!)
                      : context.read<ListMapProvider>().addData({
                          'name': name,
                          'mobNo': phoneNumber,
                        });
                  nameController.clear();
                  phoneNumberController.clear();
                },
                child: Text(widget.isUpdate ? 'Update' : 'Add'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ListPage(title: 'List')),
          );
        },
        child: Icon(Icons.open_in_full),
      ),
    );
  }
}
