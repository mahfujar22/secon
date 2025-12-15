import 'package:flutter/material.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class HomeRoomWidget extends StatelessWidget {
  const HomeRoomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cFFFFFF,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Class Secret Code',
              style: TextFontStyle.font18c000000figtreeInterw500,
            ),

            ListTile(
              leading: Icon(Icons.person_outline_rounded),
              title: Text('Rachel Green',style: TextFontStyle.font16c3D3C36figtreeInterw500,),
              subtitle: Text('rachel.green@gmail.com',style: TextFontStyle.font16c595C53figtreeInterw400,),
            ),
          ],
        ),
      ),
    );
  }
}
