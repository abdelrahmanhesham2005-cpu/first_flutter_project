import 'package:flutter/material.dart';
import 'ProductSection.dart';
import 'navbarpage/Profile.dart';
import 'navbarpage/Setting.dart';
import 'App_lang.dart';
import 'Loginscreen.dart';


class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});
  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
    int selectedIndex = 0;
    String searchQuery = '';
    int ordersCount = 0;
    //product catalog
   final List<dynamic> allProducts =  [
    {
      'title': 'iPhone 17 Pro Max',
      'price': '\$1100',
      'image': 'assets/product1.jpg',
      'details':[
       {'key': 'specStorage', 'value': '512 GB'},
       {'key': 'specColor', 'value': 'Cosmic Orange'},
       {'key': 'specSecurity', 'value': 'Face ID'},
       {'key': 'specTax', 'value': 'Tax Paid'},
       {'key': 'specWarranty', 'value': '2 Years Official Warranty'},
       {'key': 'wirelessProvider', 'value': 'unlocked'}
      ]
    },
    {
      'title': 'Smart Watch Series 11',
      'price': '\$200',
      'image': 'assets/smart-watch.jpg',
      'details':[
        {'key': 'specStorage', 'value': '32 GB'},
        {'key': 'specColor', 'value': 'Black'},
        {'key': 'specSecurity', 'value': 'Sleep Score, Fitness Tracker, Health Monitoring, Always-On Display, Water Resistant'},
        {'key': 'specWarranty', 'value': '2 Years Official Warranty'},
      ]
    },
    {
      'title': 'Air Pods 4',
      'price': '\$100',
      'image': 'assets/air-pods.jpg',
      'details': [
        {'key': 'WirelessCommunication', 'value': 'Bluetooth'},
        {'key': 'specColor', 'value': 'White'},
        {'key': 'specSecurity', 'value': 'Active Noise Cancellation, Adaptive Audio, Transparency Mode, Personalized Spatial Audio, USB-C Charging Case, Wireless Charging, H2 Chip'},
      ]
    },
    {
      'title': 'Laptop  MacBook Air',
      'price': '\$1500',
      'image': 'assets/Apple_16-inch-MacBook-Pro.jpg',
       'details': [
         {'key': 'specStorage', 'value': '16GB RAM and 512GB SSD Storage'},
         {'key': 'specColor', 'value': 'Grey'},
         {'key': 'specSecurity', 'value': 'M5 chip: AI and Apple Intelligence , CPU Speed:4.4 , 12MP Center Stage Camera Midnight'},
         {'key': 'screenSize', 'value': '	13.6 Inches'},
       ]
    },
    {
      'title': 'Apple Accessories',
      'price': '\$100',
      'image': 'assets/homecollection-small.jpg',
    },
    {
      'title': 'iphone 18 pro max',
      'price': '\$1200',
      'image': 'assets/iphone18.jpg',
      'details':[
       {'key': 'specStorage', 'value': '256 GB'},
       {'key': 'specColor', 'value': 'Burgundy'},
       {'key': 'specSecurity', 'value': 'All-Day Battery Life, 48MP Fusion Main Camera with Variable Aperture'},
       {'key': 'specTax', 'value': 'Tax Paid'},
       {'key': 'specWarranty', 'value': '2 Years Official Warranty'},
       {'key': 'wirelessProvider', 'value': 'unlocked'},
       {'key': 'screenSize', 'value': '	6.9 Inches'},
      ]
    },
    {
      'title': 'iphone 13 pacakege',
      'price': '\$300',
      'image': 'assets/images.jpg',
    }, 
  ];

 //offers list 
  final List<dynamic> hotOffers = const [
    {'title': 'Offer 1: 20% off phones', 'image': 'assets/product1.jpg'},
    {'title': 'Offer 2: Buy 1 get 1 free', 'image': 'assets/air-pods.jpg'},
    {'title': 'Offer 3: Weekend flash sale', 'image': 'assets/Apple_16-inch-MacBook-Pro.jpg'},
    {'title': 'Offer 4: Free delivery', 'image': 'assets/iphone18.jpg'},
    {'title': 'Offer 5: Bundle discount', 'image': 'assets/images.jpg'},
  ];
  
  
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    //filtered product based on variable search qery
    final filteredProducts = allProducts
        .where(
          (item) => item['title']!.toLowerCase().contains(
                searchQuery.toLowerCase(),
              ),
        )
        .toList();

    List<Widget> pages = [
      home(context, screenWidth, filteredProducts),
      Profile(ordersCount: ordersCount),
      Setting(),
    ];

    return Directionality( textDirection:
             currentLang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
    child:Scaffold(
      drawer: Container(
          color: Colors.white,
          width: screenWidth * 0.8,
          child: ListView(
            children: [
               ListTile(
                title: Text(tr("ContactUs")),
                subtitle: Text(tr("ContactInfo")),
                trailing: Icon(Icons.contact_mail),
              ),
              ListTile(
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                 // Navigator.of(context).pop();
                },
                title:  Text(tr("logOut")),
                subtitle:  Text(tr("Returnlogin")),
                trailing: const Icon(Icons.logout),
              ),
            ],
          )),
      appBar: AppBar(
        title:  Text(currentPageTitle()),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
        AppLang(
            onChanged: () {
            setState(() {});
      },
    ),
  ],
      ),
      body:IndexedStack(
         index: selectedIndex,
         children: pages,
         ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items:  [
          BottomNavigationBarItem(
            icon:const Icon(Icons.home),
            label: tr("Home"),
          ),
          BottomNavigationBarItem(
            icon:const Icon(Icons.person),
            label: tr("Profile"),
          ),
          BottomNavigationBarItem(
            icon:const Icon(Icons.settings),
            label: tr("Setting"),
          ),
        ],
      ),
     ),
    );
  }

 // Builds the (Home) main store tab containing search, product catalog, and hot offers.
  Widget home(
    BuildContext context,
    double screenWidth,
    List<dynamic> filteredProducts,
  ) {
    return SingleChildScrollView(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          TextField(
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            decoration: InputDecoration(
              hintText: tr( 'searchHint'),
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 15),
          ProductSection(
            products: filteredProducts,
            onAddToCart: (productTitle) =>
                showAddedToCartSnackBar(context, productTitle),
          ),
          const SizedBox(height: 20),
           Text(
           tr('hotOffers'),
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: hotOffers.length,
              itemBuilder: (context, index) {
                final offer = hotOffers[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      offer['image'],
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    offer['title'],
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  onTap: () => openOfferDetails(context, offer),
                 ),
               );
             },
           ),
         ],
        )
      );
  }
  //localize button navigator bar
  String currentPageTitle() {
  if (selectedIndex == 0) return tr('homeTitle');
  if (selectedIndex == 1) return tr('profileTitle');
  return tr('settingsTitle');
    }

//navigate to details view for selected offer
 void openOfferDetails(BuildContext context, Map<String,dynamic> offer) {
    Navigator.push(context,
      MaterialPageRoute(
        builder: (context) => Directionality(textDirection:
              currentLang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(title: Text(offer['title']), backgroundColor: Colors.blue),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(offer['image'], height: 220, width: double.infinity, fit: BoxFit.cover),
                  const SizedBox(height: 15),
                  Text(offer['title'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(offer['description'] ?? tr('availableNow'), style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

//when product is added to cart
  void showAddedToCartSnackBar(BuildContext context, String productTitle) {
    setState(() {
    ordersCount++;
  });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$productTitle - ${tr('AddedToCart')}'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }
}
