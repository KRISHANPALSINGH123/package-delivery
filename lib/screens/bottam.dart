
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_delivery/screens/account.dart';
import 'package:package_delivery/screens/add%20package.dart';
import 'package:package_delivery/screens/home.dart';
import 'package:package_delivery/screens/order.dart';

class bottam extends StatefulWidget {
  const bottam({super.key});

  @override
  State<bottam> createState() => _bottamState();
}

class _bottamState extends State<bottam> {

  int currentIndex = 0;

 late List<Widget> pages;
 late Widget Currentpages;
 late home homepages;
 late add_package addpackagepages;
 late order orderpages;
 late account accountpages;

  @override
  void initState() {
    homepages = home();
    addpackagepages=add_package();
    orderpages=order();
    accountpages=account();
    pages=[home(),add_package(),order(),account(),];
    super.initState();
  }

  @override


  Widget build(BuildContext context) {



    return Scaffold(

      bottomNavigationBar:CurvedNavigationBar(height: 70,
          backgroundColor: Colors.white,
          color: Colors.blue,
          animationDuration: Duration(milliseconds: 500),
          onTap: (int index){
            setState(() {
              currentIndex=index;
            });
          },
          items: [
          Icon(Icons.home_outlined,color: Colors.white,size: 25,),


     Icon(Icons.shopping_bag,color: Colors.white,size: 25,),


     Icon(Icons.shopping_bag,color: Colors.white,size: 25,),

     Icon(Icons.person,color: Colors.white,size: 25,),


          ]
    ),
      body: pages[
        currentIndex
      ],
    );
  }
}
