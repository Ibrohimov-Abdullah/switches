import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


void main() {
  // cupertino = bu IOS tizimiga tegishli bo'lgan kutibxona(package)
  // material - bu Android tizimiga tegishli bo'lgan kutibxona(package)
  runApp(App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  bool ozgaruvchi = false;

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // switch widget
                CupertinoSwitch(
                  activeColor: Colors.purple,
                    thumbColor: Colors.orangeAccent,
                    inactiveThumbColor: Colors.green,
                    value: ozgaruvchi,
                    onChanged: (yangiQiymat){

                      setState(() {
                        ozgaruvchi = yangiQiymat;
                      });
                    }
                ),

                // android
                Switch(

                  value: ozgaruvchi, onChanged: (yangiQiymat) {
                  setState(() {
                    ozgaruvchi = yangiQiymat;
                  });
                },)
              ],
            ),
          ),
        ),
    );
  }
}
