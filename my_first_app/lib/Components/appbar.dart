import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_first_app/Pages/login_page.dart';

class AppBarComponent extends StatefulWidget implements PreferredSizeWidget {
  final String name;
  final bool searchstate; // use final
  const AppBarComponent({
    super.key,
    required this.name,
    required this.searchstate,
  });

  @override
  State<StatefulWidget> createState() => _AppBarComponentState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarComponentState extends State<AppBarComponent> {
  bool textfieldVisible = false; // local state instead of widget.textfiled
  final FocusNode focusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    focusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      textfieldVisible = !textfieldVisible;
    });

    if (textfieldVisible) {
      Future.delayed(const Duration(milliseconds: 100), () {
        FocusScope.of(context).requestFocus(focusNode);
      });
    } else {
      focusNode.unfocus();
      _searchController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: const IconThemeData(
        color: Colors.white, //
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(15),
          bottomRight: Radius.circular(15),
        ),
      ),
      backgroundColor: Colors.black,
      title: textfieldVisible
          ? TextField(
              focusNode: focusNode,
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Search Products',
                hintStyle: TextStyle(color: Colors.white54),
                border: InputBorder.none,
              ),
            )
          : Text(widget.name),
      titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20),
      centerTitle: true,
      actions: [
        Visibility(
          visible: widget.searchstate,
          child: IconButton(
            onPressed: _toggleSearch,
            icon: const Icon(Icons.search),
          ),
        ),
        IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_cart)),
        IconButton(
          onPressed: () {
            FirebaseAuth.instance.signOut();
          },
          icon: const Icon(Icons.logout_outlined),
        ),
      ],
    );
  }
}
