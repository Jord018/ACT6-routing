import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MySecondPage(title: 'Second Page'));
}


class MySecondPage extends StatefulWidget {
  const MySecondPage({super.key, required this.title});

  final String title;

  @override
  State<MySecondPage> createState() => _MySecondPageState();
}

class _MySecondPageState extends State<MySecondPage> {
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
            btntoThirdPage(context),
            btntoMainPage(context),
          ],
        ),
      ),
    );
  }
  Widget btntoMainPage (BuildContext context) => TextButton(
    onPressed: () => {
      Navigator.pushNamed(context, '/')
    },
    child: const Text('Go to Main Page'),
  );

  Widget btntoThirdPage (BuildContext context) => TextButton(
    onPressed: () => {
      Navigator.pushNamed(context, '/third')
    },
    child: const Text('Go to Third Page'),
  );
}