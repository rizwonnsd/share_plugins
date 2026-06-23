import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ContactListScreen(),
    );
  }
}

class ContactListScreen extends StatelessWidget {
  const ContactListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar for the screen title
      appBar: AppBar(
        title: const Text(
          'Contact List',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // First TextFormField for Name
            const TextFormField(
              decoration: InputDecoration(
                hintText: 'Hasan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12), // Spacing between fields

            // Second TextFormField for Number
            const TextFormField(
              decoration: InputDecoration(
                hintText: '01745-777777',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // ElevatedButton for Add button
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: () {}, // Empty function as no logic is needed
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero, // Rectangular shape like the image
                  ),
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 24), // Spacing before the list

            // ListView to display contact items using ListTile and Card
            Expanded(
              child: ListView(
                children: const [
                  // Contact item 1
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.person, color: Colors.grey),
                      title: Text(
                        'Jawad',
                        style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('01877-777777'),
                      trailing: Icon(Icons.phone, color: Colors.blue),
                    ),
                  ),

                  // Contact item 2
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.person, color: Colors.grey),
                      title: Text(
                        'Ferdous',
                        style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('01673-777777'),
                      trailing: Icon(Icons.phone, color: Colors.blue),
                    ),
                  ),

                  // Contact item 3
                  Card(
                    child: ListTile(
                      leading: Icon(Icons.person, color: Colors.grey),
                      title: Text(
                        'Hasan',
                        style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('01745-777777'),
                      trailing: Icon(Icons.phone, color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
