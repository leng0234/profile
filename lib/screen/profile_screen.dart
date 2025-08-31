import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final List<String> posts = const [
    'assets/images/picture1.jpg',
    'assets/images/picture2.jpg',
    'assets/images/picture3.jpg',
    'assets/images/picture4.jpg',
    'assets/images/picture5.jpg',
    'assets/images/picture6.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    final images = posts;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: Colors.grey[100],
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 20.0),
              // Avatar
              Center(
                child: CircleAvatar(
                  radius: 65.0,
                  backgroundColor: Colors.amber,
                  child: const CircleAvatar(
                    radius: 60.0,
                    backgroundImage: AssetImage('assets/images/avatar.jpg'),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),
              const Text(
                'Thanakorn Hantawornchaikit',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 15.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.location_on, size: 30, color: Colors.red),
                  SizedBox(width: 10),
                  Text('Bangkok, Thailand', style: TextStyle(fontSize: 20)),
                ],
              ),

              const SizedBox(height: 25.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Column(
                    children: [Text('36'), SizedBox(height: 5), Text('Posts')],
                  ),
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Text('120'),
                      SizedBox(height: 5),
                      Text('Following'),
                    ],
                  ),
                  SizedBox(width: 30),
                  Column(
                    children: [
                      Text('200'),
                      SizedBox(height: 5),
                      Text('Followers'),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25.0),
              const Text('Photos'),
              const SizedBox(height: 10.0),

              // Grid of posts
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: images.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8.0,
                  crossAxisSpacing: 8.0,
                  childAspectRatio: 5.0,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: Image.asset(
                      images[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 150.0, // ลดความสูงให้รูปเล็กลง
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
