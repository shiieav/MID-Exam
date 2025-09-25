import 'package:flutter/material.dart';
import 'pages/it_page.dart';
import 'pages/entrep_page.dart';
import 'pages/home_page.dart';
import 'pages/acc_page.dart';
import 'pages/educ_page.dart';



class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State {
  int _selectedIndex = 2;
  PageController _pageController = PageController(initialPage: 2);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          ItPage(),
          EntrepPage(),
          HomePage(),
          AccPage(),
          EducPage(),
        ],
        onPageChanged: (index){
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        elevation: 8.0,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.computer_sharp), label: 'IT'),
          BottomNavigationBarItem(icon: Icon(Icons.business_center_sharp), label: 'ENTREP'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'ACC'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'EDUC'),
        ],
      ),

    );
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}



















