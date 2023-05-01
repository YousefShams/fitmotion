import 'package:flutter/material.dart';


class OtherUsers extends StatelessWidget {
  const  OtherUsers({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10,top: 18,),
      child: Row(
        children: [
          const Icon(Icons.arrow_drop_up_rounded,size: 65,color: Color(0xFF00FF92),),
          const Text('1',style: TextStyle(fontSize: 22,fontWeight: FontWeight.w900,),),
          const SizedBox(width: 10,),
          const CircleAvatar(radius: 30.0, backgroundColor: Colors.blue),
          const SizedBox(width: 20.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:const [

              Text(
                'John Doe',
                style: TextStyle(
                  fontSize: 21.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Divider(height: 4,),
              Text(
                '1000',
                style: TextStyle(
                  fontSize: 17.0,
                  fontWeight: FontWeight.w500,
                  color: Colors.blueGrey,
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}
