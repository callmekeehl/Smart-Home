import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:page_transition/page_transition.dart';
import 'package:smart_home/constants/colors.dart';
import 'package:smart_home/screens/bed_room_screen.dart';
import 'package:smart_home/screens/living_room_screen.dart';
import 'package:smart_home/utils/screen_size.dart';
import 'package:smart_home/widgets/gadget_card.dart';
import 'package:smart_home/widgets/percentage_indicator.dart';
import 'package:smart_home/widgets/scene_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Scene list
    List<SceneWidget> scList = [
      SceneWidget(icon: "assets/icons/sun.svg", label: "Awakening", index: 0),
      SceneWidget(icon: "assets/icons/moon.svg", label: "Good night", index: 1),
      SceneWidget(icon: "assets/icons/music.svg", label: "Music mood", index: 2),

    ];
    return Scaffold(
      backgroundColor: blackColor,
      appBar: AppBar(
        backgroundColor: blackColor,
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome text
                Text("Welcome home,", style: TextStyle(color: greyColor, fontSize: 17),),
                // Username
                Text("Angela!", style: TextStyle(color: whiteColor, fontSize: 25, fontWeight: FontWeight.bold),)
              ],
            )
          ],
        ),
        actions: [
          
          // Notification Icon
          Container(
            padding: EdgeInsets.all(10),
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: greyColor,
              shape: BoxShape.circle
            ),
            child: SvgPicture.asset("assets/icons/notif.svg", color: whiteColor,),
          ),
          SizedBox(width: 10,),
          // Profile pic
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: greyColor,
              shape: BoxShape.circle,
              image: DecorationImage(image: AssetImage("assets/images/profile.jpeg"), fit: BoxFit.cover)
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: AppMedia.width(context) * 0.02
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30,),
              Text("Scenes", style: TextStyle(color: whiteColor, fontSize: 19),),
              SizedBox(height: 10,),
              // Scene Scroll List
              SizedBox(
                height: AppMedia.height(context) * 0.07,
                width: AppMedia.width(context),
                child: ListView.builder(
                    itemCount: scList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index){
                      return scList[index];
                    }
                ),
              ),
              SizedBox(height: 40,),

              // Smart Lamp container
              GestureDetector(
                onTap: (){
                  Navigator.push(
                      context,
                      PageTransition(
                          type: PageTransitionType.fade,
                          alignment: Alignment.center,
                          duration: Duration(milliseconds: 300),
                          child: BedRoomScreen()
                      )
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppMedia.width(context) * 0.05,
                      vertical: AppMedia.width(context) * 0.05
                  ),
                  height: AppMedia.height(context) * 0.15,
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      color: lightColor,
                      borderRadius: BorderRadius.circular(40)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // 1st ROW
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text("Smart lamp", style: TextStyle(color: whiteColor, fontSize: 19, fontWeight: FontWeight.bold),),
                              Text("  Bedroom", style: TextStyle(color: greyColor, fontSize: 18),)
                            ],
                          ),
                          // turn Off Button
                          Container(
                            padding: EdgeInsets.all(5),
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: whiteColor,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset("assets/icons/power.svg"),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset("assets/icons/led.svg", color: whiteColor,),
                          Row(
                            children: [
                              Container(
                                height: 15,
                                width: AppMedia.width(context) * 0.6,
                                decoration: BoxDecoration(
                                  color: blackColor,
                                  borderRadius: BorderRadius.circular(20)
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 15,
                                      width: AppMedia.width(context) * 0.3,
                                      decoration: BoxDecoration(
                                          color: darkPurple,
                                          borderRadius: BorderRadius.circular(20)
                                      ),
                                    ),
                                    Expanded(child: Container())
                                  ],
                                )
                              )
                            ],
                          ),
                          Text("55%", style: TextStyle(color: whiteColor),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Recent used devices", style: TextStyle(color: whiteColor, fontSize: 19),),
                  TextButton(onPressed: (){}, child: Text("All", style: TextStyle(color: purpleColor, fontSize: 18),))
                ],
              ),
              SizedBox(height: 20,),
              // Card ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GadgetCard(cardColor: purpleColor, darkColor: darkPurple, icon: "assets/icons/tv.svg", objet: "Smart TV", model: "LG C3 OLED",),
                  GadgetCard(cardColor: glassColor, darkColor: lightColor, icon: "assets/icons/vacuum.svg", objet: "Vacuum Cleaner", model: "Mijia Robot Vacuum 3C",)

                ],
              ),
              SizedBox(height: 20,),
              // Card ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GadgetCard(cardColor: glassColor, darkColor: lightColor, icon: "assets/icons/vacuum.svg", objet: "Vacuum Cleaner", model: "Mijia Robot Vacuum 3C",),
                  GadgetCard(cardColor: purpleColor, darkColor: darkPurple, icon: "assets/icons/tv.svg", objet: "Smart TV", model: "LG C3 OLED",),

                ],
              ),
              SizedBox(height: 30,),
              // Smart Lamp container
              GestureDetector(
                onTap: (){
                  Navigator.push(
                      context,
                      PageTransition(
                          type: PageTransitionType.fade,
                        alignment: Alignment.center,
                        duration: Duration(milliseconds: 300),
                        child: LivingRoomScreen()
                      )
                  );
                },
                child: Container(

                  padding: EdgeInsets.symmetric(
                      horizontal: AppMedia.width(context) * 0.05,
                      vertical: AppMedia.width(context) * 0.05
                  ),
                  height: AppMedia.height(context) * 0.15,
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      color: lightColor,
                      borderRadius: BorderRadius.circular(40)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // 1st ROW
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text("Smart lamp", style: TextStyle(color: whiteColor, fontSize: 19, fontWeight: FontWeight.bold),),
                              Text("  Living Room", style: TextStyle(color: greyColor, fontSize: 18),)
                            ],
                          ),
                          // turn Off Button
                          Container(
                            padding: EdgeInsets.all(5),
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: whiteColor,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset("assets/icons/power.svg"),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset("assets/icons/led.svg", color: whiteColor,),
                          Row(
                            children: [
                              Container(
                                  height: 15,
                                  width: AppMedia.width(context) * 0.6,
                                  decoration: BoxDecoration(
                                      color: blackColor,
                                      borderRadius: BorderRadius.circular(20)
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 15,
                                        width: AppMedia.width(context) * 0.3,
                                        decoration: BoxDecoration(
                                            color: darkPurple,
                                            borderRadius: BorderRadius.circular(20)
                                        ),
                                      ),
                                      Expanded(child: Container())
                                    ],
                                  )
                              )
                            ],
                          ),
                          Text("55%", style: TextStyle(color: whiteColor),)
                        ],
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30,),
            ],
          ),
        ),
      ),
    );
  }
}
