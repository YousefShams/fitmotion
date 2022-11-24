import 'package:flutter/material.dart';

import '../styles/AppStyles.dart';

class SearchBar extends StatelessWidget {

  final Function searchEvent;

  const SearchBar(this.searchEvent, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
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
      ),
    );
  }
}