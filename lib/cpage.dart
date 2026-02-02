import 'package:flutter/material.dart';

class Cpage extends StatelessWidget {
  const Cpage({super.key});

  @override
  Widget build(BuildContext context) {
    var arg = ModalRoute.of(context)!.settings.arguments;
    var menu = arg ?? 'null';

    List<Widget> bulidListTile(BuildContext context) {
      var list = <Widget>[];
      var spicy = ['ไม่เผ็ด', 'เผ็ดน้อย', 'เผ็ดกลาง', 'เผ็ดมาก'];
      for (int i = 0; i < spicy.length; i++) {
        list.add(
          Center(
            child: ListTile(
              title: Text(
                spicy[i],
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.purple[400]),
              ),
              onTap: () {
                Navigator.popAndPushNamed(
                  context,
                  '/',
                  arguments: {'menu': menu, 'spicy': spicy[i]},
                );
              },
              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            ),
          ),
        );
        list.add(SizedBox(height: 10));
      } //for end

      return list;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('ปรับแต่ง: $menu'),
        centerTitle: true,
        backgroundColor: Colors.red[600],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text('เลือกระดับความเผ็ด', style: TextStyle(fontSize: 25)),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: 25, horizontal: 20),
                children: bulidListTile(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
