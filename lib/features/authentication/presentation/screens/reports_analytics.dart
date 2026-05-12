import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:sqflite/sqflite.dart';

import 'package:tpa/core/services/database_service.dart';

class ReportsAnalyticsScreen extends StatefulWidget {
  const ReportsAnalyticsScreen({super.key});

  @override
  State<ReportsAnalyticsScreen> createState() => _ReportsAnalyticsScreenState();
}

class _ReportsAnalyticsScreenState extends State<ReportsAnalyticsScreen> {
  bool isLoading = true;

  int users = 0;
  int tourists = 0;
  int admins = 0;
  int destinations = 0;

  int vrImages = 0;
  int vrVideos = 0;
  int audios = 0;

  Map<String, int> categories = {};

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final db = await DatabaseService.database;

    users =
        Sqflite.firstIntValue(
          await db.rawQuery("SELECT COUNT(*) FROM users"),
        ) ??
        0;

    tourists =
        Sqflite.firstIntValue(
          await db.rawQuery("SELECT COUNT(*) FROM users WHERE role='tourist'"),
        ) ??
        0;

    admins =
        Sqflite.firstIntValue(
          await db.rawQuery("SELECT COUNT(*) FROM users WHERE role='admin'"),
        ) ??
        0;

    destinations =
        Sqflite.firstIntValue(
          await db.rawQuery("SELECT COUNT(*) FROM destinations"),
        ) ??
        0;

    vrImages =
        Sqflite.firstIntValue(
          await db.rawQuery(
            "SELECT COUNT(*) FROM destinations WHERE vrImagePath != ''",
          ),
        ) ??
        0;

    vrVideos =
        Sqflite.firstIntValue(
          await db.rawQuery(
            "SELECT COUNT(*) FROM destinations WHERE vrVideoPath IS NOT NULL AND vrVideoPath != ''",
          ),
        ) ??
        0;

    audios =
        Sqflite.firstIntValue(
          await db.rawQuery(
            "SELECT COUNT(*) FROM destinations WHERE audioGuidePath IS NOT NULL AND audioGuidePath != ''",
          ),
        ) ??
        0;

    final result = await db.rawQuery('''
      SELECT category, COUNT(*) as total
      FROM destinations
      GROUP BY category
    ''');

    categories = {
      for (var e in result) e["category"].toString(): e["total"] as int,
    };

    setState(() => isLoading = false);
  }

  // ===================== PDF EXPORT =====================
  Future<void> exportPdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Text(
            "Tour Pearl of Africa",
            style: pw.TextStyle(fontSize: 26, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),
          pw.Text("Reports & Analytics Summary"),

          pw.Divider(),

          pw.Text("USERS"),
          pw.Bullet(text: "Total Users: $users"),
          pw.Bullet(text: "Tourists: $tourists"),
          pw.Bullet(text: "Admins: $admins"),

          pw.SizedBox(height: 10),

          pw.Text("DESTINATIONS"),
          pw.Bullet(text: "Total: $destinations"),
          pw.Bullet(text: "VR Images: $vrImages"),
          pw.Bullet(text: "VR Videos: $vrVideos"),
          pw.Bullet(text: "Audio Guides: $audios"),

          pw.SizedBox(height: 10),

          pw.Text("CATEGORIES"),
          ...categories.entries.map(
            (e) => pw.Bullet(text: "${e.key}: ${e.value}"),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  // ===================== UI CARD =====================
  Widget statCard(String title, String value, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: const Color(0xFF22C55E)),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(title, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget section(String title, Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFACC15),
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text("Reports & Analytics"),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: exportPdf,
          ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                /// HEADER BANNER (same style as admin dashboard)
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: AssetImage("assets/zebra.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.7),
                          Colors.black.withOpacity(0.2),
                        ],
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "Analytics Overview",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Live insights from your tourism platform",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// USERS
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    statCard("Users", "$users", Icons.group),
                    statCard("Tourists", "$tourists", Icons.people),
                    statCard("Admins", "$admins", Icons.admin_panel_settings),
                    statCard("Destinations", "$destinations", Icons.place),
                  ],
                ),

                const SizedBox(height: 20),

                /// MEDIA (FIXED OVERFLOW HERE)
                GridView.count(
                  crossAxisCount: 2, // FIX: no overflow
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.2,
                  children: [
                    statCard("VR Images", "$vrImages", Icons.panorama),
                    statCard("VR Videos", "$vrVideos", Icons.vrpano),
                    statCard("Audio", "$audios", Icons.audiotrack),
                  ],
                ),

                const SizedBox(height: 20),

                /// CATEGORIES
                section(
                  "Categories",
                  Column(
                    children: categories.entries.map((e) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [Text(e.key), Text("${e.value}")],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
    );
  }
}
