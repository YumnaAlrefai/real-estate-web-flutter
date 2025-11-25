import 'package:flutter/material.dart';
import 'package:real_estate_app/constants.dart';
import 'package:real_estate_app/responsive.dart';
import 'package:real_estate_app/widgets/main_section.dart';
import 'package:real_estate_app/widgets/menu_side_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Responsive.isDesktop(context)
          ? null
          : AppBar(backgroundColor: kBgColor),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: 350, maxWidth: 1600),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (Responsive.isDesktop(context))
                  Expanded(flex: 2, child: MenuSideSection()),
                Expanded(flex: 7, child: MainSection()),
              ],
            ),
          ),
        ),
      ),
      drawer: MenuSideSection(),
    );
  }
}
