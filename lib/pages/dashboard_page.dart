import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome to BookSwift"),
      ),
      body: Column(
        children: [
          Text("Welcome to the BookSwift"),
        ],
      ),
    );
  }
}