import 'package:flutter/material.dart';
import 'package:flutter_application_1/homepage.dart';

class Loginpage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  // void sumbit() {
  //   if (formKey.currentState!.validate()) {}
  // }

  Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Center(
          child: SizedBox(
            height: 300,
            width: 300,
            child: Column(
              children: [
                SizedBox(
                  width: 300,
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(color: Colors.orange, width: 2),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter username";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 30),
                SizedBox(
                  width: 300,
                  child: TextFormField(
                    validator: (value) {
                      if (value!.length < 6) {
                        return "Enter valid password";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(color: Colors.orange, width: 2),
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    // sumbit();
                    if (formKey.currentState!.validate()) {
                      MaterialPageRoute route = MaterialPageRoute(
                        builder: (context) => Homepage(),
                      );
                      Navigator.push(context, route);
                    }
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static textEditingController() {}
}
