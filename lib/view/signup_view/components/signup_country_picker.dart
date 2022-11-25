import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import '../../../shared/styles/AppStyles.dart';

class SignupCountryPicker extends StatelessWidget {

  final BuildContext context;
  final String placeholder;
  final Function updateCountry;


  const SignupCountryPicker(this.context, this.placeholder, this.updateCountry, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(
                color: AppStyles.primaryColor.withOpacity(0.39),
                offset: const Offset(0, 4),
                blurRadius: 10
            )]
        ),
        child: TextFormField(
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: TextStyle(color: Colors.grey[600]),
              labelStyle: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13
              ),
              prefixIcon: const Icon(Icons.flag),
              border: const OutlineInputBorder(
                  borderSide: BorderSide.none
              ),
            ),
            style: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            readOnly: true,
            onTap: (){
              showCountryPicker(
                context: context,
                showPhoneCode: true, // optional. Shows phone code before the country name.
                onSelect: (Country country) {
                  updateCountry(country.name);
                },
              );
            }
        ),
      ),
    );
  }
}