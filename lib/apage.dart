import 'package:flutter/material.dart';

class Apage extends StatefulWidget {
  const Apage({super.key});

  @override
  State<Apage> createState() => _ApageState();
}

class _ApageState extends State<Apage> {
  @override
  Widget build(BuildContext context) {
    String user = 'คุณลูกค้า';
    String order = 'ยังไม่มีการสั่งอาหาร';

    var args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    var menu = args?['menu'] ?? 'null';
    var spicy = args?['spicy'] ?? 'null';

    void navigateToPage() async {
      final result = await Navigator.pushNamed(context, '/p1', arguments: user);
      if (result != null) {
        setState(() {
          order = 'คุณ $user สั่ง $menu ความเผ็ดระดับ $spicy';
        });
      }
    }

    String userOrder() {
      if (args != null) {
        setState(() {
          order = 'คุณ $user สั่ง $menu ความเผ็ดระดับ $spicy';
        });
      }
      return order;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('หน้า A สรุปการสั่งซื้อ'),
        centerTitle: true,
        backgroundColor: Colors.red[600],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(userOrder()),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: navigateToPage,
              child: Text('เริ่มสั่งอาหาร'),
            ),
          ],
        ),
      ),
    );
  }
}
