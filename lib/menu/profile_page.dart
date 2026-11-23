import 'package:flutter/material.dart';
import 'package:pas_kelas_11/reusable-components/body_text.dart';
import 'package:pas_kelas_11/reusable-components/text_heading.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            FlutterLogo(size: 100),
            TextHeading(text: "Feby Rizky Firmansyah"),
            BodyText(text: "11 PPLG 2"),
          ],
        ),
      ),
    );
  }
}
