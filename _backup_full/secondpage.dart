import 'package:material_ui/material_ui.dart';
import 'thirdpage.dart';

// สไลด์หน้า 9: รับข้อมูลผ่าน constructor แบบ StatefulWidget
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
            SizedBox(height: 24),
            Text('Student: ${widget.studentid}'),
            SizedBox(height: 24),
            btntoMainPage(context),
            btntoThirdPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  // Exercise 2: กลับไปหน้าแรกสุด (ปิดทุกหน้าที่ซ้อนอยู่)
  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
    child: Text("Go to Main Page"),
  );

  // Exercise 2: ไปหน้า 3
  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            Thirdpage(num: 2, text: 'from second page', boolean: false),
      ),
    ),
    child: Text("Go to Third Page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text("Go Back"),
  );
}
