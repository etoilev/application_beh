import 'package:beh/home_page.dart';
import 'package:beh/sign_up.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'Connexion',
                style: TextStyle(fontSize: 24),
              ),
              
              
              SizedBox(height: 50),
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
                child: Text('Connexion'),
              ),
              SizedBox(height: 20),
              InkWell(
                child: Text( 
                  'Vous n\'avez pas encore de compte? S\'inscrire',
                  style: TextStyle(color: Colors.blue),
                ),
                onTap: () {
                  // Handle navigation to sign up screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}