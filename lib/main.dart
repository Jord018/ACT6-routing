import 'package:material_ui/material_ui.dart';
import 'package:routing/secondpage.dart';
import 'package:routing/thirdpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: 'Main Page'),
        '/second': (context) => const MySecondPage(title: 'Second Page'),
        '/third': (context) => const MyThirdPage(title: 'Third Page'),
      },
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
            btntoSecondPage(context),
            btntoThirdPage(context),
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
  Widget btntoThirdPage (BuildContext context) => TextButton(
    onPressed: () => {
      Navigator.pushNamed(context, '/third')
    },
    child: const Text('Go to Third Page'),
  );
}