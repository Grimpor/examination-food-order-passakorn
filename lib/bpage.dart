import 'package:flutter/material.dart';

class Bpage extends StatelessWidget {
  const Bpage({super.key});

  @override
  Widget build(BuildContext context) {
    var arg = ModalRoute.of(context)!.settings.arguments;
    var user = arg ?? 'null';
    List<Widget> bulidListTile(BuildContext context) {
      var list = <Widget>[];
      var menu = ['ข้าวกะเพรา', 'ข้าวผัด', 'ก๋วยเตี๋ยว'];
      for (int i = 0; i < menu.length; i++) {
        list.add(
          ListTile(
            title: Text(menu[i]),
            trailing: InkWell(
              child: const Icon(
                Icons.arrow_forward_rounded,
                size: 30,
                color: Colors.black,
              ),
              onTap: () {
                Navigator.pushNamed(context, '/p2', arguments: menu[i]);
              },
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          ),
        );
        list.add(SizedBox(height: 10));
      } //for end

      return list;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('หน้า B: สวัสดี $user '),
        centerTitle: true,
        backgroundColor: Colors.red[600],
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        children: bulidListTile(context),
      ),
    );
  }
}
