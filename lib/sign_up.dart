import 'package:beh/home_page.dart';
import 'package:beh/sign_in.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'Inscription',
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(height: 50),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Nom Complet',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Prenom',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
        
        
              SizedBox(height: 50), 
        
        
               TextFormField(
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Handle sign in logic here
                   Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                child: Text('Inscription'),
              ),
              SizedBox(height: 20),
              InkWell(
                child: Text( 
                  'Vous avez déjà un compte Se connecter',
                  style: TextStyle(color: Colors.blue),
                ),
                onTap: () {
                  // Handle navigation to sign up screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignInScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );;
  }
}