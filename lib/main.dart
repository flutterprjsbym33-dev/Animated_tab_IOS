import 'package:cupertino_native/components/tab_bar.dart';
import 'package:cupertino_native/cupertino_native.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main()
{
  runApp(CupertinoApp(
    home: TabBarAnimated(),
  ));
}

class TabBarAnimated extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _TabBarAnimationIOS();
  }
}


class TabData {

  String pageLabel;
  String icon;
  String image;
  TabData({required this.pageLabel,required this.icon,required this.image});
}

class _TabBarAnimationIOS extends State<TabBarAnimated> with SingleTickerProviderStateMixin{

  late TabController tabController;
  int selectedIndex = 0;

  final List<TabData> tabData = [
    TabData(pageLabel: "Home", icon: "assets/images/btn_1.png", image: 'assets/images/pg1.jpg'),
    TabData(pageLabel: "Home", icon: "assets/images/btn_2.png", image: 'assets/images/pg2.jpg'),
    TabData(pageLabel: "Home", icon: "assets/images/btn_3.png", image: 'assets/images/pg3.jpg'),
    TabData(pageLabel: "Home", icon: "assets/images/btn_4.png", image: 'assets/images/pg4.jpg'),

  ];
  
  @override
  void initState() {
   
    super.initState();
    tabController= TabController(length: tabData.length, vsync: this);
    tabController.addListener(tabListner);
  }
  
  void tabListner()
  {
    if(tabController.index!=selectedIndex)
      {
        setState(() {
          selectedIndex = tabController.index;
        });
      }
  }
  
  
  void onTabTap(int index)
  {
    setState(() {
      selectedIndex = index;
    });
    tabController.animateTo(index);
  }
  
  

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        child: Stack(
          children: [
            Positioned.fill(child: TabBarView(
              controller: tabController,
                children: tabData.map((tabItem)=>TabPage(label:  tabItem.pageLabel, image: tabItem.image,)).toList()
            )
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: CNTabBar(
                height: 85,
                  items: tabData.map((tab)=>CNTabBarItem(label: tab.pageLabel,icon: CNSymbol(tab.icon))).toList(),
                  currentIndex: selectedIndex,
                  onTap: onTabTap),
            )
            
          ],
        )
    );
  }
  
}

class TabPage extends StatelessWidget
{
  String label;
  String image;
  TabPage({required this.label,required this.image});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [

        Image.asset(image,fit: BoxFit.cover,),

        SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.only(top: 12),
              decoration: BoxDecoration(
                color: CupertinoColors.black.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(15)

              ),
              child: Text(label,
              style: TextStyle(fontSize: 18, color:  CupertinoColors.white),),
            )
          ),
        )

      ],
    );

  }
}
