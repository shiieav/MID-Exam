import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {

  final List<String> imgList = [
    'lib/img/GRC1.png',
    'lib/img/GRC2.png',
    'lib/img/GRC3.png',
  ];

  final List<String> descriptionList = [
    'GLOBAL RECIPROCAL COLLEGES',
    'MISSION',
    'VISION',
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            title: Text(''),
            backgroundColor: Colors.red,
            centerTitle: true,
          ),



          // START DRAWER
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Image.network(
                    'lib/img/GRC.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Text(
                      'missing logo',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('HOME'),
                  onTap: () {
                    HomePage();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.people_alt_sharp),
                  title: const Text('About Us'),
                  onTap: () {
                    HomePage();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.contact_mail_sharp),
                  title: const Text('Contact'),
                  onTap: () {
                    HomePage();
                  },
                ),
              ],
            ),
          ),


          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                child: Text(''
                    'GLOBAL RECIPROCAL COLLEGES',

                  style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              Padding(padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Touching hearts, Renewing Minds, Transforming Lives',
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),

              Padding(padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: CarouselSlider(
                  options: CarouselOptions(
                    height: 500.0,
                    autoPlay: true,
                    enlargeCenterPage: true,
                  ),
                  items: imgList
                      .asMap()
                      .entries
                      .map((entry) {
                    final int index = entry.key;
                    final String imageUrl = entry.value;
                    final String description = descriptionList[index];
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          margin: const EdgeInsets.symmetric(horizontal: 5.0),
                          child: Column(
                            children: [
                              Expanded(child: Image.network(imageUrl,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorBuilder: (context, error,
                                    stackTrace) => const Icon(Icons.error),
                              ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 8.0, left: 8.0, right: 8.0),
                                child: Text(
                                  description,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black54,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),

                        );
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          )
      ),
    );
  }
}