import 'package:flutter/material.dart';
import 'package:fluttermodule3/task4/task4Dashboard.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  bool value = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Form")),
      body: Form(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.mail),
                  hintText: "Enter Your Email",
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                obscureText: value,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.password),
                  hintText: "Enter Your Password",
                  suffixIcon: IconButton(
                    icon: Icon(value ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        value = !value;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () {
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context) => Task4dashboard()),);
              }, child: Text("Login"))
            ],
          ),
        ),
      ),
    );
  }
}
