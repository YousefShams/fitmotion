// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/components/page_title.dart';

class NotificationsPage  extends StatelessWidget {
  const NotificationsPage ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: const Center(
        child: PageTitle("No notification for now."),
      ),
    );
  }
}
