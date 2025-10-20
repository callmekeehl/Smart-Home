import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:smart_home/constants/colors.dart';
import 'package:smart_home/screens/home_screen.dart';
import 'package:smart_home/utils/screen_size.dart';

class MyNavbar extends StatefulWidget {
  const MyNavbar({super.key});

  @override
  State<MyNavbar> createState() => _MyNavbarState();
}

class _MyNavbarState extends State<MyNavbar> {
  PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int _selectedIndex = 0;
  bool _isSelected = false;
  int _selectedItem = 0;


  // Page list
  List<Widget> pageList = [
    HomeScreen(),
    Center(child: Text("Picture in Picture", style: TextStyle(color: whiteColor),),),
    Center(child: Text("Pop to Play", style: TextStyle(color: whiteColor),),),
    Center(child: Text("Profile Page", style: TextStyle(color: whiteColor),),)

  ];

  void _onItemTapped(int index){
    setState(() {
      _selectedItem = index;
    });
  }

  void _onSelect(){
    setState(() {
      _isSelected = !_isSelected;
    });
  }



  @override
  Widget build(BuildContext context) {
    // NavItem
    GButton buildNavItem(String label, String icon, int index){
      return GButton(
        leading: Expanded(
            child: Container(
              height: 50,
              width: 50,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: _selectedIndex == index ? whiteColor : navItemColor
              ),
              child: SvgPicture.asset(
                icon,
                height: 15,
                width: 15,
                color: _selectedIndex == index ? Colors.black : Colors.white,
              ),
            )
        ),
        text: label, icon: Icons.home,
      );
    }
    return Scaffold(
      body: PageView(

        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: pageList,
      ),
      backgroundColor: blackColor,
      bottomNavigationBar: SafeArea(
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: AppMedia.width(context) * 0.1
            ),
            padding: EdgeInsets.symmetric(
              vertical: AppMedia.height(context) * 0.006,
              horizontal: AppMedia.width(context) * 0.01
            ),
            decoration: BoxDecoration(
              color: navbarColor,
              borderRadius: BorderRadius.circular(50)
            ),
            child: GNav(
                selectedIndex: _selectedIndex,
                onTabChange: (index) {
                  _pageController.jumpToPage(index); // move PageView
                },

                rippleColor: Colors.grey, // tab button ripple color when pressed
                haptic: true, //Haptic feedback
                duration: Duration(milliseconds: 500),
                gap: 2, //gap between the label and the icon
                tabBorderRadius: 50,
                curve: Curves.linearToEaseOut, // tab animation curves
                tabActiveBorder: Border.all(color: whiteColor, width: 1), // tab button border
                tabBackgroundColor: whiteColor, // selected tab background color
                activeColor: whiteColor, // selected icon and text color
                padding: EdgeInsets.symmetric(
                    horizontal: AppMedia.width(context) * 0.01,
                    vertical: AppMedia.height(context) * 0.005
                ),

                textStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,),

                tabs: [
                  buildNavItem('Home', 'assets/icons/home.svg', 0),
                  buildNavItem('PiP', 'assets/icons/pip.svg', 1),
                  buildNavItem('PoP', 'assets/icons/pop.svg', 2),
                  buildNavItem('Profile', 'assets/icons/profile.svg', 3),
                ]
            ),
          )
      ),
    );
  }
}
