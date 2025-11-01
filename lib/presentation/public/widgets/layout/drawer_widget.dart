import 'package:cuenta/config/router/router_public.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final drawerRoutes = routerPublic.where((res) => res.inDrawer).toList();
    //    final currentLocation = GoRouter.of(context).location;
    final currentLocation = GoRouter.of(
      context,
    ).routerDelegate.currentConfiguration.last.matchedLocation;

    return Drawer(
      child: Column(
        children: [
          const DrawerHeader(child: Text("Header")),
          ...drawerRoutes.map((res) {
            final isSelected = currentLocation == res.patch;

            return ListTile(
              selected: isSelected,
              selectedTileColor: Colors.grey[300],
              title: Text(res.name),
              leading: Icon(res.icon),
              onTap: () {
                Navigator.pop(context);
                if (!isSelected) {
                  context.push(res.patch);
                }
              },
            );
          }),
        ],
      ),
    );
  }
}
