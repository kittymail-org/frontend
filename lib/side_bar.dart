import 'package:flutter/material.dart';

class DrawerTest extends StatelessWidget {
  const DrawerTest({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      destinations: const <NavigationRailDestination>[
        NavigationRailDestination(
          icon: Icon(Icons.favorite_border),
          selectedIcon: Icon(Icons.favorite),
          label: Text('First'),
        ),
        NavigationRailDestination(
          icon: Badge(child: Icon(Icons.bookmark_border)),
          selectedIcon: Badge(child: Icon(Icons.book)),
          label: Text('Second'),
        ),
        NavigationRailDestination(
          icon: Badge(label: Text('4'), child: Icon(Icons.star_border)),
          selectedIcon: Badge(
            label: Text('4'),
            child: Icon(Icons.star),
          ),
          label: Text('Third'),
        ),
      ],
      selectedIndex: 1
    );
  }
}

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 102,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 224, 196, 230),
        ),
        child: Column(
          spacing: 20,
          children: [
            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 192, 112, 208),
              ),
              child: Icon(
                Icons.inbox_outlined,
                color: Color.fromARGB(255, 255, 255, 255)
              )
            ),

            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Icon(
                Icons.send_outlined,
                color: Color.fromARGB(255, 114, 50, 114)
              )
            ),

            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Icon(
                Icons.warning_outlined,
                color: Color.fromARGB(255, 114, 50, 114)
              )
            ),

            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Icon(
                Icons.file_copy_outlined,
                color: Color.fromARGB(255, 114, 50, 114)
              )
            ),

            Spacer(),

            Container(
              height: 62,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Center(
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color.fromARGB(255, 192, 112, 208),
                  ),
                  child: Icon(
                    Icons.add,
                    color: Color.fromARGB(255, 255, 255, 255)
                  )
                )
              )
            )
          ],
      ),
    );
  }
}