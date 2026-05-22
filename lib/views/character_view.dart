import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class CharacterView extends StatelessWidget {
  final AppController controller = Get.find<AppController>();

  CharacterView({Key? key}) : super(key: key) { 
    controller.fetchCharacters(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.logout(),
          )
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: controller.characters.length,
          itemBuilder: (context, index) {
            var char = controller.characters[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    char['image'] ?? '', 
                    width: 50, 
                    height: 50, 
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => const Icon(Icons.person, size: 40),
                  ),
                ),
                title: Text(char['fullName'] ?? 'Unknown', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(char['interpretedBy'] ?? 'Unknown Actor'),
                onTap: () => Get.to(() => CharacterDetailView(character: char)),
              ),
            );
          },
        );
      }),
    );
  }
}

class CharacterDetailView extends StatelessWidget {
  final Map character;
  const CharacterDetailView({super.key, required this.character});

  // Fungsi helper untuk merapikan list (seperti data children)
  String _formatList(dynamic data) {
    if (data == null) return '-';
    if (data is List) {
      return data.isEmpty ? '-' : data.join(', ');
    }
    return data.toString();
  }

  // Fungsi membuat baris biodata persis seperti referensi namun warna netral
  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon warna abu-abu netral
          Icon(icon, size: 20, color: Colors.black54),
          const SizedBox(width: 12),
          // Judul / Kategori
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ),
          // Titik dua dan Value
          Expanded(
            flex: 3,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(': ', style: TextStyle(color: Colors.black54)),
                Expanded(
                  child: Text(
                    value.isNotEmpty ? value : '-',
                    style: const TextStyle(color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Background abu-abu sangat muda agar Card putih menonjol
      appBar: AppBar(
        title: Text(character['fullName'] ?? 'Detail'),
        backgroundColor: Colors.white, // AppBar putih bersih
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            
            // 1. FOTO KARAKTER KOTAK DENGAN SUDUT MELENGKUNG
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  character['image'] ?? '', 
                  width: 200, 
                  height: 250, 
                  fit: BoxFit.cover, 
                  errorBuilder: (c, e, s) => Container(
                    width: 200,
                    height: 250,
                    color: Colors.grey[300],
                    child: const Icon(Icons.person, size: 100, color: Colors.grey),
                  )
                ),
              ),
            ),
            
            const SizedBox(height: 30),

            // 2. KOTAK BIODATA
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2)),
                ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header "Biodata" warna hitam/gelap
                  const Text(
                    'Biodata',
                    style: TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.black87
                    ),
                  ),
                  const Divider(height: 25, thickness: 1, color: Colors.black12),
                  
                  // Baris-baris data
                  _buildInfoRow(Icons.person, 'Full Name', character['fullName'] ?? '-'),
                  _buildInfoRow(Icons.face, 'Nickname', character['nickname'] ?? '-'),
                  _buildInfoRow(Icons.cake, 'Birthdate', character['birthdate'] ?? '-'),
                  _buildInfoRow(Icons.home, 'Hogwarts House', character['hogwartsHouse'] ?? '-'),
                  _buildInfoRow(Icons.movie, 'Interpreted By', character['interpretedBy'] ?? '-'),
                  _buildInfoRow(Icons.child_care, 'Children', _formatList(character['children'])),
                  _buildInfoRow(Icons.tag, 'Character Index', character['index']?.toString() ?? '-'),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}