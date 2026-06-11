import 'package:flutter/material.dart';
import '../models/item.dart';
import 'detail_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final buses = Bus.mockBuses;

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Bus')),
      body: ListView.builder(
        itemCount: buses.length,
        itemBuilder: (context, index) {
          final bus = buses[index];
          return ListTile(
            leading: ClipOval(
              child: Image.network(
                bus.imageUrl,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.directions_bus, size: 40);
                },
              ),
            ),
            title: Text(bus.name),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetailPage(bus: bus)),
              );
            },
          );
        },
      ),
    );
  }
}
