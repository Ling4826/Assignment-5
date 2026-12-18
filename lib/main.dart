import 'package:material_ui/material_ui.dart';
import 'package:pageconnection/secondpage.dart';
import 'package:pageconnection/thirdpage.dart';
import 'package:pageconnection/forthpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page Connection Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Page Connection'),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: [
            Text("Main Page"),
            buttoSecondPage(context),
            buttoThirdPage(context),
            buttoForthPage(context),
          ],
        ),
      ),
    );
  }

  Widget buttoSecondPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SecondPage(studentid: 11111,)),
    ).then((value) {
      print("Back from Page 2 to Main Page");
    }),
    child: Text("to s2 p"),
  );

  Widget buttoThirdPage(BuildContext context) {
    return TextButton(
      onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Thirdpage(num: 0,text: 'from main page', boolean: true),
          ),
          );
      },
      child: Text("Go to ThirdPage"),
    );
  }

  Widget buttoForthPage(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ForthPage(telephonenumber: 444444),
          ),
        );
      },
      child: Text("Go to Forth Page"),
    );
  }
}
