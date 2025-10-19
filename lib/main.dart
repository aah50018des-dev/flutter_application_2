import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مسبحة الكترونية',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 58, 183, 91)),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'المسبحة الالكترونية'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String message ='ابداء';
  int _counter = 0;
  int _counter1 = 0;
  int _counter2 = 0;
  int _counter3 = 0;
  int _counter4 = 0;

  void _incrementCounter1() {
    setState(() {
      message ='سبحان الله';
      _counter=++_counter1;
    });
  }
  void _incrementCounter2() {
    setState(() {
      message ='الحمد الله';
      _counter=++_counter2;
    });
  }
  void _incrementCounter3() {
    setState(() {
      message ='لا اله الا الله';
      _counter=++_counter3;
    });
  }
  void _incrementCounter4() {
    setState(() {
      message =' الله اكبر';
      _counter=++_counter4;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
      
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(message ,style: TextStyle(fontSize: 20),),
            Text('$_counter' ,style: TextStyle(fontSize: 20),),
            SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              textDirection: TextDirection.rtl,
              children: [
                SizedBox(width: 40,),
                ElevatedButton(onPressed: _incrementCounter1, child: Text('سبحان الله'),),
                SizedBox(width: 40,),
                ElevatedButton(onPressed: _incrementCounter2, child: Text('الحمد الله'),),
                SizedBox(width: 40,),
                ElevatedButton(onPressed: _incrementCounter3, child: Text('لا اله الا الله'),),
                SizedBox(width: 40,),
                ElevatedButton(onPressed: _incrementCounter4, child: Text(' الله اكبر'),)
              ],
            )
          ],
        ),
      ),
 // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
