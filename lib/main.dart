import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Widget Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Custom Widget'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ProfileCard(
            name: 'Songporworn Mahpaiyanont',
            position: 'Programmer',
            email: 'mahapiyanont_s@su.ac.th',
            phoneNumber: '082-XXX-XXXX',
            imageUrl:
                'https://scontent.fbkk17-1.fna.fbcdn.net/v/t39.30808-6/532491575_2803772743157356_4494110077306200471_n.jpg?_nc_cat=106&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeHydrJlmPBMUWoe_BY9Jrt_-7Hovo6XGbL7sei-jpcZsietmCwCTT4Y1LLMJiD8uSk1coQqgWLeJSkVQf5-1ZIx&_nc_ohc=K6qW9on-wnwQ7kNvwG9_xEP&_nc_oc=AdlzqV-t8vFs3pnD1UzsL85y8R5SoqyzNKT9feGvuMx-5m0WGJ-2njxfcvTPx9xOS2Y&_nc_zt=23&_nc_ht=scontent.fbkk17-1.fna&_nc_gid=vlZD1wvE259xXdDY1lReEQ&oh=00_AfdajJVVjBCHx2pqrpNJ0mRlQzpM55BT_0oNtKm3USUW7g&oe=68F8FDE4',
          ),
        ),
      ),
    );
  }
}

// Custom Widget - Profile Card (Stateless)
class ProfileCard extends StatelessWidget {
  final String name;
  final String position;
  final String email;
  final String phoneNumber;
  final String imageUrl;

  const ProfileCard({
    super.key,
    required this.name,
    required this.position,
    required this.email,
    required this.phoneNumber,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // รูปโปรไฟล์
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300, width: 3),
            ),
            child: ClipOval(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade300,
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.grey.shade600,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ชื่อ
          Text(
            name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 4),

          // ตำแหน่ง
          Text(
            position,
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          // อีเมล
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.email, size: 18, color: Colors.blue),
              const SizedBox(width: 8),
              Text(
                email,
                style: const TextStyle(fontSize: 14, color: Colors.blue),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // เบอร์โทร
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.phone, size: 18, color: Colors.green),
              const SizedBox(width: 8),
              Text(
                phoneNumber,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
