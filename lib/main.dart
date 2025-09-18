import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  // Baris ini penting untuk memastikan Flutter siap sebelum kita menyembunyikan status bar
  WidgetsFlutterBinding.ensureInitialized();
  // Menyembunyikan status bar asli milik sistem operasi
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Beranda(),
    );
  } //in mendeklarasikan kalau home yang akan kita edit adalah beranda
}

class Beranda extends StatelessWidget {
  const Beranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 219, 207, 231),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            const SizedBox(height: 12.0), //apa itu zidebox?
            _buildFakeIosStatusBar(), //kenapa bisa fakeios?
            const SizedBox(height: 18.0), 
        
            
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 30),
                    _buildImportantAnnouncement(),
                    const SizedBox(height: 30),
                    _buildQuickAccess(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET BARU: Untuk membuat status bar palsu
  Widget _buildFakeIosStatusBar() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Bagian Kiri: Jam
        Text(
          "10:00", // Jam ini statis (tidak berubah)
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        // Bagian Kanan: Ikon-ikon
        Row(
          children: [
            Icon(Icons.signal_cellular_alt, size: 18),
            SizedBox(width: 5),
            Icon(Icons.battery_full_rounded, size: 18),
          ],
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hallo,', style: TextStyle(fontSize: 18, color: Colors.black54)),
            Text('Jashinta Sari', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
            SizedBox(height: 10),
            Text('Pengumuman Penting!!', style: TextStyle(fontSize: 14, color: Colors.black54)),
          ],
        ),
        const CircleAvatar(
          radius: 28,
          backgroundColor: Colors.blueAccent,
          child: Icon(Icons.person, size: 50, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildImportantAnnouncement() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 166, 205, 233),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              Icon(Icons.campaign, color: Color.fromARGB(137, 12, 4, 4)),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Webinar Teknologi dan Vokasional TWEAK FTK! Ayo datang dan raih pengalaman baru bersama FTK pada 30 September 2025!",
                  style: TextStyle(fontSize: 14, color: Color.fromARGB(221, 12, 8, 8)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAccess() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLongAccessCard(
          icon: Icons.smart_toy_outlined,
          title: 'Chat AI',
          subtitle: 'Mulai percakapan',
          color: const Color(0xFFE3F2FD),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            _buildSquareAccessCard(
              icon: Icons.flag_outlined,
              title: 'Laporan',
              subtitle: 'Laporkan insiden',
              color: const Color(0xFFFEEAE6),
            ),
            const SizedBox(width: 15),
            _buildSquareAccessCard(
              icon: Icons.menu_book_outlined,
              title: 'Edukasi',
              subtitle: 'Baca artikel & tips',
              color: const Color(0xFFE8F5E9),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildLongAccessCard({required IconData icon, required String title, required String subtitle, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.grey, spreadRadius: 1, blurRadius: 5),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 35, color: Colors.black87),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSquareAccessCard({required IconData icon, required String title, required String subtitle, required Color color}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 150,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.grey, spreadRadius: 1, blurRadius: 5),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, size: 30, color: Colors.black87),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            )
          ],
        ),
      ),
    );
  }
}