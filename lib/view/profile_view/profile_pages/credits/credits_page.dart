import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:fitmotion/shared/components/page_title.dart';
import 'package:fitmotion/view/profile_view/profile_pages/credits/components/credits_item.dart';
import 'package:flutter/material.dart';

class CreditsPage extends StatelessWidget {
  const CreditsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitmotionAppBarWithBack(context),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageTitle("Special Thanks to Our Contributors!"),
              SizedBox(height: 20),
              CreditsItem(title: "Animations", subtitle: "Lottie Files"),
              CreditsItem(title: "Images & Graphics",
                  subtitle: "Vecteezy, Freepik, Story Set, Illust AC and SVG Repo"),
              CreditsItem(title: "Audio", subtitle: "PixaBay"),


            ],
          ),
        ),
      ),
    );
  }
}
