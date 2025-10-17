import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_first_app/Pages/add_product.dart';
import 'package:my_first_app/Pages/homepage.dart';
import 'package:my_first_app/Pages/login_page.dart';

class DrawerComponent extends StatelessWidget {
  const DrawerComponent({super.key});
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final isAdmin = user?.email == 'admin@myfirstapp.com';
    return Drawer(
      backgroundColor: Colors.white,
      elevation: 5,
      child: ListView(
        children: [
          Container(
            padding: EdgeInsets.only(top: 70, bottom: 17),
            color: Colors.black,
            child: Column(
              children: [
                Text(
                  'Welcome',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Text(
                    '${user?.email}',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(15),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text('Home'),
                  onTap: () {
                    Navigator.pop(context);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Homepage()),
                    );
                  },
                ),
                ExpansionTile(
                  leading: Icon(Icons.category),
                  title: Text('Categories'),
                  trailing: Icon(Icons.keyboard_arrow_down),
                  childrenPadding: EdgeInsets.only(left: 20, bottom: 10),
                  children: [
                    ListTile(
                      leading: Icon(Icons.keyboard_arrow_right),
                      title: Text('Shoes'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Homepage(selectedCategory: 'Shoes'),
                          ),
                        );
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.keyboard_arrow_right),
                      title: Text('Bag'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Homepage(selectedCategory: 'Bag'),
                          ),
                        );
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.keyboard_arrow_right),
                      title: Text('Jackets'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Homepage(selectedCategory: 'Jackets'),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                if (isAdmin)
                  ListTile(
                    leading: Icon(Icons.admin_panel_settings),
                    title: Text('Admin Panel'),
                    onTap: () {},
                  ),
                if (isAdmin)
                  ListTile(
                    leading: Icon(Icons.add),
                    title: Text('Add Product'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AddProduct()),
                      );
                    },
                  ),
                ListTile(
                  leading: Icon(Icons.shopping_cart),
                  title: Text('Cart'),
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.shopping_cart_checkout),
                  title: Text('Checkout'),
                  onTap: () {},
                ),
                Divider(color: Colors.black),
                ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Logout'),
                  onTap: () {
                    FirebaseAuth.instance.signOut();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
