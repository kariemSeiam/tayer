import 'package:flutter/material.dart';
import 'package:tagxiuser/features/talabat/presentation/views/talabat_view.dart';
import 'package:tagxiuser/translations/translation.dart';
import 'package:tagxiuser/widgets/widgets.dart';

class MakeRequest extends StatelessWidget {
  const MakeRequest({
    super.key,
    required this.myChooseLanguage,
  });
  final String myChooseLanguage;
  @override
  Widget build(BuildContext context) {
    return Button(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TalabatView(),
          ),
        );
      },
      text: languages[myChooseLanguage]['makeRequest'],
    );
  }
}
