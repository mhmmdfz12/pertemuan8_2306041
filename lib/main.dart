import 'package:flutter/material.dart';
import 'models/post.model.dart';
import 'services/post_service.dart';
import 'pages/photo_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pertemuan 8',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// ================= HOME PAGE =================

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffeef3ff),
      appBar: AppBar(
        title: Text('Pertemuan 8'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 35),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Icon(Icons.phone_android, size: 80, color: Colors.white),
                  SizedBox(height: 15),
                  Text(
                    'Consume API Flutter',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Menampilkan data postingan dan foto dari API public',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            SizedBox(height: 35),

            MenuCard(
              icon: Icons.article,
              title: 'Daftar Postingan',
              subtitle: 'Data dari JSONPlaceholder API',
              color: Colors.blue,
              halaman: PostPage(),
            ),

            SizedBox(height: 15),

            MenuCard(
              icon: Icons.photo,
              title: 'Daftar Foto',
              subtitle: 'Data dari Picsum Photos API',
              color: Colors.green,
              halaman: PhotoPage(),
            ),
          ],
        ),
      ),
    );
  }
}

// WIDGET MENU CARD
class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Widget halaman;

  MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.halaman,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: EdgeInsets.all(18),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Icon(icon, color: Colors.white, size: 30),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        ),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => halaman),
          );
        },
      ),
    );
  }
}

// ================= POST PAGE =================

class PostPage extends StatefulWidget {
  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  late Future<List<PostModel>> futurePost;

  @override
  void initState() {
    super.initState();
    futurePost = PostService.getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffeef3ff),
      appBar: AppBar(
        title: Text('Daftar Postingan'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<PostModel>>(
        future: futurePost,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<PostModel> posts = snapshot.data!;

            return ListView.builder(
              itemCount: posts.length,
              padding: EdgeInsets.all(12),
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  margin: EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.indigo,
                          child: Text(
                            posts[index].id.toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                        ),

                        SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                posts[index].title,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 8),

                              Text(
                                posts[index].body,
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          if (snapshot.hasError) {
            return Center(child: Text('Data gagal dimuat'));
          }

          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
