import 'package:base_bloc/core/constants/styles.dart';
import 'package:base_bloc/core/extensions/widget_ext.dart';
import 'package:flutter/material.dart';

class ListEmptyWidget extends StatelessWidget {
  const ListEmptyWidget({
    super.key,
    this.showDivider = true,
    this.text = 'list_empty',
  });

  final bool showDivider;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Visibility(
          visible: showDivider,
          child: const Divider(color: Styles.white1, height: 1),
        ),
        Text(text, style: Styles.bigTextW700()).pSymmetric(v: 35),
        Image.asset('assets/images/no_data.png').expand(),
      ],
    );
  }
}
