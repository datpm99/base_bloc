import 'package:base_bloc/core/injections.dart';
import 'package:base_bloc/presentation/login/bloc/login_bloc.dart';
import 'package:flutter/material.dart';

import '/core/constants/app_constant.dart';
import '/widgets/buttons/button_widget.dart';
import '/widgets/buttons/outline_button_widget.dart';

class LanguageDialog extends StatefulWidget {
  const LanguageDialog({super.key});

  @override
  State<LanguageDialog> createState() => _LanguageDialogState();
}

class _LanguageDialogState extends State<LanguageDialog> {
  String language = 'en_US';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      language = context.locale.toString();
      setState(() {});
    });
  }

  void saveChangedLanguage() {
    if (language == 'vi_VN') {
      context.setLocale(Locale('vi', 'VN'));
    } else {
      context.setLocale(Locale('en', 'US'));
    }
    getIt<LoginBloc>().add(ChangeLanguageEvent(language: language));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: Styles.borderDialog(radius: 16),
      insetPadding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //Title.
          Text(context.tr('login.language'), style: Styles.bigTextW700()).p(15),
          const Divider(height: 1, thickness: 0.5, color: Styles.grey6),

          //
          const SizedBox(height: 15),
          RadioGroup(
            groupValue: language,
            onChanged: (value) {
              language = value ?? 'vi_VN';
              setState(() {});
            },
            child: Column(
              children: [
                RadioListTile<String>(
                  title: Row(
                    children: [
                      Image.asset(
                        'assets/icons/ic_flag_vn.png',
                        width: 28,
                        height: 28,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        context.tr('login.lang_vi'),
                        style: Styles.normalTextW500(),
                      ),
                    ],
                  ),
                  value: 'vi_VN',
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
                RadioListTile<String>(
                  title: Row(
                    children: [
                      Image.asset(
                        'assets/icons/ic_flag_us.png',
                        width: 28,
                        height: 28,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        context.tr('login.lang_us'),
                        style: Styles.normalTextW500(),
                      ),
                    ],
                  ),
                  value: 'en_US',
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
              ],
            ),
          ),

          //
          const SizedBox(height: 15),
          const Divider(height: 1, thickness: 0.5, color: Styles.grey6),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlineButtonWidget(
                text: context.tr('login.cancel'),
                elevation: 0,
                styles: Styles.mediumTextW700(),
                colorText: Styles.grey6,
                onTap: () {
                  Navigator.of(context).pop();
                },
              ).expand(),
              const SizedBox(width: 20),
              ButtonWidget(
                text: context.tr('login.save'),
                elevation: 0,
                onTap: saveChangedLanguage,
              ).expand(),
            ],
          ).pSymmetric(h: 12),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
