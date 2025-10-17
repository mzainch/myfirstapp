import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_first_app/Components/appbar.dart';
import 'package:my_first_app/Components/drawer_component.dart';
import 'package:my_first_app/Components/product_card.dart';

class Homepage extends StatefulWidget {
  final String? selectedCategory;
  const Homepage({super.key, this.selectedCategory});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBarComponent(
          name: widget.selectedCategory ?? 'All Products',
          searchstate: true,
        ),
        drawer: DrawerComponent(),

        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: FutureBuilder(
            future: widget.selectedCategory == null
                ? FirebaseFirestore.instance.collection("Products").get()
                : FirebaseFirestore.instance
                      .collection("Products")
                      .where('category', isEqualTo: widget.selectedCategory)
                      .get(),
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    backgroundColor: Colors.white,
                  ),
                );
              }
              if (asyncSnapshot.data!.docs.isEmpty) {
                return Center(
                  child: Text(
                    'No data found',
                    style: TextStyle(color: Colors.black),
                  ),
                );
              }
              return GridView.builder(
                itemCount: asyncSnapshot.data!.docs.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(
                    image: asyncSnapshot.data!.docs[index].data()['image'],
                    title: asyncSnapshot.data!.docs[index].data()['title'],
                    price: asyncSnapshot.data!.docs[index].data()['price'],
                    onTap: () {},
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
