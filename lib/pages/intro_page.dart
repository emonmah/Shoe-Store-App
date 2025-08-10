import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //logo
              Padding(
                padding: const EdgeInsets.all(40.0),
                child: Image.asset("lib/shoes/logo.png",height: 240,),
              ),
          
              const SizedBox(height: 25,),
          
              //text
              const Text(
                "World's No. 1 Shoes Company",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              
              ),
          
              const SizedBox(height: 25,),
          
              const Text(
                "Buy Your favourite shoes from Apex",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
          
              //button
              const SizedBox(height: 50,),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/homepage'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(15)
                  ),
                  padding: EdgeInsets.all(25),
                  child: Center(
                    child: Text(
                      "Shop Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}