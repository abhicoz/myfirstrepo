import 'package:flutter/material.dart';

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 300,
          width: 300,
          child: Image.network(
            "https://images.pexels.com/photos/29992614/pexels-photo-29992614.jpeg?cs=srgb&dl=pexels-bkd--29992614.jpg&fm=jpg",
          ),
        ),
      ),
    );
  }
}
