import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_rent/home.dart';
import 'package:go_rent/pageSign.dart';
import 'package:http/http.dart' as http;

class BuatAkun extends StatefulWidget {
  const BuatAkun({Key? key}) : super(key: key);
  @override
  _BuatAkunState createState() => _BuatAkunState();
}

class _BuatAkunState extends State<BuatAkun> {
  bool _obscureText = true;
  bool _isChecked = false;
  FocusNode nameFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();


  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autoValidate = AutovalidateMode.disabled;
  Future<void> sendPostRequest() async {
    final String apiUrl = "http://localhost/api/create_user.php";
    var response = await http.post(Uri.parse(apiUrl),
        //headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "nama": _nama,
          "email": _email,
          "password": _password,
        }));

    if (response.statusCode == 200) {
      print(response.body);
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LoginPage(),
          ));
    } else {
      print('Gagal disimpan');
    }
  }

  String? _nama;
  String? _email;
  String? _password;

  void _validateInputs() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      sendPostRequest();
    } else {
      setState(() {
        _autoValidate = AutovalidateMode.always;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Back', style: TextStyle(fontSize: 14,fontFamily: 'Plus Jakarta Sans', color: Colors.black, fontWeight: FontWeight.w600 )),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(25.0),
          child : Form(
            key: _formKey,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: Container(
                    child: Column(
                      children: [
                        Text(
                          'Sign Up',
                          style: TextStyle(
                              fontSize: 42.0,
                              fontFamily: 'Plus Jakarta Sans',
                              fontWeight: FontWeight.w600,
                              color: Colors.blue
                          ),
                        ),
                        Text(
                            'Mohon buat akun',
                            style: TextStyle(
                                fontSize: 16.0,
                                fontFamily: 'Plus Jakarta Sans',
                                fontWeight: FontWeight.w600,
                                color: Colors.black
                            ),
                          ),

                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                focusNode: nameFocusNode,
                decoration: InputDecoration(
                  labelText: 'Nama',
                  hintText: 'Input Your Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: nameFocusNode.hasFocus ? Colors.blue : Colors.grey,
                    ),
                  ),
                ),
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Name Cannot be empty';
                  }
                  if (value.length < 3) {
                    return 'Name must be more than 2 charater';
                  } else {
                    return null;
                  }
                },
                onSaved: (String? val) {
                  _nama = val;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                focusNode: emailFocusNode,
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'Input your email address',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: emailFocusNode.hasFocus ? Colors.blue : Colors.grey,
                    ),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  String pattern =
                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
                  RegExp regex = RegExp(pattern);
                  if (value!.isEmpty) {
                    return 'Email cannot be empty';
                  }
                  if (!regex.hasMatch(value)) {
                    return 'Enter Valid Email';
                  } else {
                    return null;
                  }
                },
                onSaved: (String? val) {
                  _email = val;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                focusNode: passwordFocusNode,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Input your password',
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
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Password Cannot be empty';
                  } else {
                    return null;
                  }
                },
                onSaved: (String? val) {
                  _password = val;
                },
              ),
              SizedBox(height: 20),
              Row(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Checkbox(
                    value: _isChecked,
                    onChanged: (bool?value) {
                      setState(() {
                        _isChecked = value!;
                      });
                    },
                  ),
                  Text(
                    'Setujui ketentuan penggunaan dan kebijakan privasi',
                    style: TextStyle(
                      fontSize: 14.0,
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _validateInputs,
                    child: Text('Sign up'),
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
            ],
          ),
        ),
      ),
      ),
    );
  }
}
