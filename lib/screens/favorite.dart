import 'package:flutter/material.dart';

class Favorite extends StatefulWidget {
  const Favorite({Key? key}) : super(key: key);

  @override
  State<Favorite> createState() => _FavoriteState();
}

class MyFav {
  final String fav;

  MyFav({required this.fav});
}

class _FavoriteState extends State<Favorite> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "My Favorite",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        leadingWidth: 60,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Number of columns in the grid
            crossAxisSpacing: 8.0, // Space between columns
            mainAxisSpacing: 8.0, // Space between rows
            childAspectRatio: 1.0, // Aspect ratio of each grid item
          ),
          itemCount: fav.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4.0,
              child: Image.asset(
                fav[index].fav,
                fit: BoxFit.fill,
              ),
            );
          },
        ),
      ),
    );
  }
}

// List of favorite products with image assets
final List<MyFav> fav = [
  MyFav(fav: "assets/2.png"),
  MyFav(fav: "assets/6.png"),
    MyFav(fav: "assets/16.png"),
      MyFav(fav: "assets/14.png"),
        MyFav(fav: "assets/12.png"),
          MyFav(fav: "assets/17.png"),
            MyFav(fav: "assets/18.png"),
              MyFav(fav: "assets/11.png"),
                MyFav(fav: "assets/5.png"),
                  MyFav(fav: "assets/19.png"),
                    MyFav(fav: "assets/13.png"),
];
