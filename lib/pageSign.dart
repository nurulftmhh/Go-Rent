import 'package:flutter/material.dart';
import 'package:go_rent/home.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscureText = true;
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Back', style: TextStyle(fontSize: 14,fontFamily: 'Plus Jakarta Sans', color: Colors.black, fontWeight: FontWeight.w600 )),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: Text(
                    'Sign in',
                    style: TextStyle(
                        fontSize: 42.0,
                        fontFamily: 'Plus Jakarta Sans',
                        fontWeight:FontWeight.w600,
                        color : Colors.blue
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                focusNode: emailFocusNode,
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'Your email address',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: emailFocusNode.hasFocus ? Colors.blue : Colors.grey,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                focusNode: passwordFocusNode,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Your password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: passwordFocusNode.hasFocus ? Colors.blue : Colors.grey,
                    ),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                    iconSize: 20,
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  ),
                ),
                obscureText: _obscureText,
              ),
              SizedBox(height: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  TextButton(
                    onPressed: () {},
                    child: Text('Forgot Password?',
                      style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                    ),),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => home()));
                    },
                    child: Text('Sign in'),
                    style: ElevatedButton.styleFrom(
                      primary: Colors.blue,
                      onPrimary: Colors.white,
                      minimumSize: Size(360.0, 48.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0)
                      )
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  ElevatedButton(
                    onPressed: () {},
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage('assets/images/google.png'),
                          width: 24,
                            height: 24,
                        ),
                        SizedBox(width: 8),
                        Text('Sign in with Google',
                          style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Plus Jakarta Sans',
                          color: Colors.blue,
                            fontWeight: FontWeight.w500,
                        ),),
                      ],
                    ),
                    style: ElevatedButton.styleFrom(
                      primary: Colors.white,
                      minimumSize: Size(340.0, 48.0),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                      side: BorderSide(color: Colors.blue),
                      padding: EdgeInsets.symmetric(horizontal: 85, vertical: 10),
                    ),
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {},
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage('assets/images/facebook.png'),
                          width: 29,
                          height: 29,
                        ),
                        SizedBox(width: 8),
                        Text('Sign in with Facebook',
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'Plus Jakarta Sans',
                            color: Colors.blue,
                            fontWeight: FontWeight.w500,
                          ),),
                      ],
                    ),
                    style: ElevatedButton.styleFrom(
                      primary: Colors.white,
                      minimumSize: Size(340.0, 48.0),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                      side: BorderSide(color: Colors.blue),
                      padding: EdgeInsets.symmetric(horizontal: 85, vertical: 10),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
