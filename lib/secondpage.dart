import 'package:material_ui/material_ui.dart';

import 'thirdpage.dart';

class SecondPage extends StatefulWidget {
  final int studentid;
  const SecondPage({super.key, required this.studentid});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Second Page"),
            Text('Student: ${widget.studentid}'),
            btntoMainPage(context),
            btntoThirdPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
    child: Text("Go to Main Page"),
  );

  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            Thirdpage(num: 2, text: 'from second page',
            boolean: false),
      ),
    ),
      child: Text("Go to Third Page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text("Go Back"),
  );
}
