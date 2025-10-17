import 'package:flutter/material.dart';
import 'package:my_first_app/Components/appbar.dart';
import 'package:my_first_app/Components/custom_button.dart';
import 'package:my_first_app/Components/drawer_component.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});
  @override
  State<StatefulWidget> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final title = TextEditingController();
  final price = TextEditingController();
  final image = TextEditingController();
  final MultiSelectController<String> category = MultiSelectController();

  Future<void> addProduct() async {
    await FirebaseFirestore.instance.collection('Products').add({
      'title': title.text,
      'price': '\$${price.text.trim()}',
      'image': image.text.trim(),
      'category': category.selectedItems.first.label,
      'createdAt': FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ Product added successfully')),
    );

    title.clear();
    price.clear();
    image.clear();
    category.clearAll();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        appBar: AppBarComponent(name: 'Add Product', searchstate: false),
        drawer: DrawerComponent(),
        onDrawerChanged: (isOpened) => FocusScope.of(context).requestFocus(),
        body: Container(
          padding: EdgeInsets.all(40),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    'Enter Product Details',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: title,
                    decoration: InputDecoration(
                      labelText: 'Enter Product Title',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.black, width: 5),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    keyboardType: TextInputType.number,
                    controller: price,
                    decoration: InputDecoration(
                      suffixIcon: Icon(Icons.attach_money),
                      labelText: 'Enter Product Price \$',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.black, width: 5),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: image,
                    decoration: InputDecoration(
                      labelText: 'Enter Products Image URL',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.black, width: 5),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: MultiDropdown(
                    controller: category,
                    singleSelect: true,
                    fieldDecoration: FieldDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      labelText: 'Select Category',
                    ),
                    items: [
                      DropdownItem(label: 'Shop', value: 'Category'),
                      DropdownItem(label: 'Shoes', value: 'Category'),
                      DropdownItem(label: 'Purse', value: 'Category'),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomButtons(
                    text: 'Add Product',
                    onPressed: addProduct,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
