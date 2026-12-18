import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyThirdPage(title: 'Third Page'));
}


class MyThirdPage extends StatefulWidget {
  const MyThirdPage({super.key, required this.title});

  final String title;

  @override
  State<MyThirdPage> createState() => _MyThirdPageState();
}

class _MyThirdPageState extends State<MyThirdPage> {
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
            btntoSecondPage(context),
            btntoMainPage(context),
          ],
        ),
      ),
    );
  }
  Widget btntoSecondPage (BuildContext context) => TextButton(
    onPressed: () => {
      Navigator.pushNamed(context, '/second')
    },
    child: const Text('Go to Second Page'),
  );
  Widget btntoMainPage (BuildContext context) => TextButton(
    onPressed: () => {
      Navigator.pushNamed(context, '/')
    },
    child: const Text('Go to Main Page'),
  );
}