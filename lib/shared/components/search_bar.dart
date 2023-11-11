import 'package:flutter/material.dart';

import '../styles/app_styles.dart';

class DefaultSearchBar extends StatelessWidget {

  final Function searchEvent;
  final TextEditingController? controller;
  const DefaultSearchBar(this.searchEvent, {this.controller, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(
              color: AppStyles.primaryColor.withOpacity(0.39),
              offset: const Offset(0, 4),
              blurRadius: 10
          )]
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.text,
        onChanged: (text) {searchEvent(text);},
        decoration: InputDecoration(
          hintText: "Search",
          labelStyle: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
          ),
          prefixIcon: const Icon(Icons.search_rounded),
          border: const OutlineInputBorder(
              borderSide: BorderSide.none
          ),
        ),
        style: TextStyle(
            color: Colors.grey[500],
            fontSize: 14,
            fontWeight: FontWeight.w300
        ),
      ),
    );
  }
}