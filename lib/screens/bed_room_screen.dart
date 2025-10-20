import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smart_home/widgets/card_widget.dart';
import 'package:smart_home/widgets/percentage_indicator.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';
import '../widgets/circular_indicator.dart';
import '../widgets/gadget_card.dart';

class BedRoomScreen extends StatefulWidget {
  const BedRoomScreen({super.key});

  @override
  State<BedRoomScreen> createState() => _BedRoomScreenState();
}

class _BedRoomScreenState extends State<BedRoomScreen> {
  int selectedIndex = 0;

  void selectColor(int index){
    setState(() {
      selectedIndex = index;
    });
  }
  // Card list
  List<CardWidget> cdList = [
    CardWidget(
        icon: "assets/icons/sun.svg",
        label: "Awakening",
        date: "Mon, Tue, Fr",
        time: "08:00 AM - 10:00 AM",
        colorList: [
          Colors.white,
          Colors.white
          ]
    ),
    CardWidget(
        icon: "assets/icons/led.svg",
        label: "Studying Mood",
        date: "Mon, Tue, Fr",
        time: "08:00 AM - 10:00 AM",
        colorList: [
          yellowColor,
          orangeColor,
          pinkColor]
    ),
  ];

  List<Widget> pList = [
    TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 0.75),
      duration: Duration(seconds: 2),
      builder: (context, value, child) {
        return SemiCircularProgressIndicator(
          progress: value,
          progressColor: purpleColor,
          child: Text('${(value * 100).toInt()}%'),
        );
      },
    ),
    TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 0.75),
      duration: Duration(seconds: 2),
      builder: (context, value, child) {
        return SemiCircularProgressIndicator(
          progress: value,
          progressColor: greenColor,
          child: Text('${(value * 100).toInt()}%'),
        );
      },
    ),
    TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 0.75),
      duration: Duration(seconds: 2),
      builder: (context, value, child) {
        return SemiCircularProgressIndicator(
          progress: value,
          progressColor: yellowColor,
          child: Text('${(value * 100).toInt()}%'),
        );
      },
    ),
    ];

  Widget buildColorSelector(Color color, int index){
    return GestureDetector(
      onTap: ()=>selectColor(index),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: Border.all(
                color:selectedIndex==index? whiteColor : Colors.transparent,
                width: 3
            )
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/images/bed_room.png"), fit: BoxFit.cover)
        ),
        child: Stack(
          children: [

            SizedBox(
              height: AppMedia.height(context),
              width: AppMedia.width(context),
            ),
            // Appbar and Icons
            Positioned(
                top: AppMedia.height(context) * 0.07,
                left: AppMedia.width(context) * 0.03,
                right: AppMedia.width(context) * 0.03,

                child: SizedBox(
                  height: AppMedia.height(context) * 0.2,
                  width: AppMedia.width(context) * 0.95,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back Button
                      GestureDetector(
                        child: Container(
                          padding: EdgeInsets.all(12),
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: greyColor.withOpacity(0.8),
                          ),
                          child: SvgPicture.asset("assets/icons/back.svg", color: whiteColor,),
                        ),
                        onTap: ()=> Navigator.pop(context),
                      ),
                      Column(
                        children: [
                          Text("Smart Lamp", style: TextStyle(color: whiteColor, fontSize: 22, fontWeight: FontWeight.bold),),
                          Text("Bedroom", style: TextStyle(color: whiteColor.withOpacity(0.6), fontSize: 17),),

                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(10),
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: whiteColor,
                        ),
                        child: SvgPicture.asset("assets/icons/power.svg", color: blackColor,),
                      ),
                    ],
                  ),
                )
            ),

            // Indicator Container
            Positioned(
              left: AppMedia.width(context) * 0.23,
              top: AppMedia.height(context) * 0.2,
                child: Transform.scale(
                  scale: 1.5,
                  child: pList[selectedIndex]
                )
            ),

            // Color selection
            Positioned(
              left: AppMedia.width(context) * 0.3,
              top: AppMedia.height(context) * 0.44,
                child: Row(
                  children: [
                    buildColorSelector(purpleColor, 0),
                    SizedBox(width: 20,),
                    buildColorSelector(greenColor, 1),
                    SizedBox(width: 20,),
                    buildColorSelector(yellowColor, 2)

                  ],
                )
            ),
            // Bottom scroll container
            Positioned(
              bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(20),
                  height: AppMedia.height(context) * 0.4,
                  width: AppMedia.width(context),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Scenes", style: TextStyle(color: whiteColor, fontSize: 20),),
                      Expanded(
                          child: ListView.builder(
                            itemCount: cdList.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index){
                                return cdList[index];
                              }
                          )
                      )
                    ],
                  ),
                )
            )
          ],
        ),
      ),
    );
  }
}
