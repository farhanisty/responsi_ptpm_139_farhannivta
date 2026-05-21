import 'package:flutter/material.dart';
import 'package:responsi/services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  String username = "";

  @override
  void initState() {
    loadCharacters();

    super.initState();
  }

  Future<void> loadCharacters() async {
    String usn = await AuthService.instance.getUsername();

    setState(() {
      username = usn;
    });
  }
  
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            AuthService.instance.logout();
          }, 
          child: Text("Logout")),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: Card(
                  color: Colors.lightBlueAccent,
                  child: Expanded(child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Text(username[0], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),)],
                  )),
                )
              ),
              Text(
                username,
                style: TextStyle(
                  fontWeight: FontWeight.bold
                )
              ),
              Text(
                "Praktikum TPM sangat seru sama seperti teori."
              )
            ],
          ),
        ),
      )
    );
  }
}