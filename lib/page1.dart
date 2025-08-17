import 'package:flutter/material.dart';
import 'package:go_rent/buatakun.dart';
import 'package:go_rent/pageSign.dart';

class Page1 extends StatefulWidget {
  const Page1({Key? key}) : super(key: key);

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(25.0),
          child: Column(
            children: <Widget>[
              Align(
                alignment: Alignment.topLeft,
                child: Text('Welcome', style: TextStyle(fontSize: 42.0, fontFamily: 'Plus Jakarta Sans', fontWeight:FontWeight.w600, color : Colors.blue)),
              ),
              SizedBox(height: 65.0),

              Center(
                child: Image.asset(
                  "assets/images/ikon.png",
                  width: 110.0,
                  height: 110.0,
                ),
              ),
              SizedBox(height: 20.0),
              Center(
                  child: Text(
                      'Go-Rent', style: TextStyle(fontSize: 20.0, fontFamily: 'Inter', fontWeight:FontWeight.w700, color: Colors.blue)
                  )
              ),
              Padding(
                padding: EdgeInsets.only(top: 55.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                  },
                  style: ElevatedButton.styleFrom(
                    primary: Colors.blue,
                    onPrimary: Colors.white,
                    minimumSize: Size(340.0, 48.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),

                  ),
                  child: Text('Sign In'),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 10.0, right: 230.0),
                child: TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => BuatAkun()));
                  },
                  style: TextButton.styleFrom(
                    primary: Colors.blue,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Buat Akun?',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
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
