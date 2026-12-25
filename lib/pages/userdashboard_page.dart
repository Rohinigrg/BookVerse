import 'package:material_ui/material_ui.dart';

class UserdashboardPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 237, 233),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SafeArea(
          child:Column(
            children: [
              Center(child: Text('Dashboard',
              style: TextStyle(
                fontSize: 20,
              ),),
              
              ),
            ],
          ) ),
      ),
    );
  }
}