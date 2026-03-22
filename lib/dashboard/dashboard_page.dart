import 'package:flutter/material.dart';
import 'tips_page.dart';
import 'complaint_box.dart';
import 'awareness_page.dart';
import 'real_time_alerts.dart';
import 'waste_segregation.dart';
import 'quiz_info_page.dart';

// Newly added imports
import 'survey_upload_page.dart';
import 'gallery_page.dart';

// ✅ Placeholder pages so no red lines
class ReportPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reports")),
      body: Center(child: Text("Reports Page - coming soon")),
    );
  }
}

class MapPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Village Map")),
      body: Center(child: Text("Village Map Page - coming soon")),
    );
  }
}

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                "https://images.unsplash.com/photo-1690874577066-90629529b7bf?ixlib=rb-4.0.3&auto=format&fit=crop&w=60&q=60",
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("EcoVillage",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                Text("Waste Management",
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            )
          ],
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, color: Colors.deepPurple)),
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications, color: Colors.deepPurple)),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting Section
            Text("Good Morning!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Let’s make our village cleaner today",
                style: TextStyle(color: Colors.grey)),

            SizedBox(height: 20),

            // Progress Card
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Weekly Progress",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _progressItem("Waste Collected", "2.4 tons"),
                      _progressItem("Points Earned", "1,250"),
                      _progressItem("Reports Filed", "8"),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Quick Actions Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Quick Actions",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: Text("View All")),
              ],
            ),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _dashboardTile(context, "Tips", Icons.lightbulb, TipsPage()),
                _dashboardTile(
                    context, "Complaints", Icons.report, ComplaintBoxPage()),
                _dashboardTile(context, "Awareness", Icons.campaign,
                    AwarenessPage()),
                _dashboardTile(context, "Real-Time Alerts",
                    Icons.notifications, RealTimeAlertsPage()),
                _dashboardTile(context, "Waste Segregation", Icons.delete,
                    WasteSegregationPage()),
                _dashboardTile(
                    context, "Quizzes & Info", Icons.quiz, QuizInfoPage()),

                // Newly added tiles
                _dashboardTile(context, "Survey Upload", Icons.upload_file,
                    SurveyUploadPage()),
                _dashboardTile(context, "Village Gallery", Icons.photo_library,
                    GalleryPage()),
                _dashboardTile(context, "Reports", Icons.picture_as_pdf,
                    ReportPage()), // ✅ No red line now
                _dashboardTile(
                    context, "Village Map", Icons.map, MapPage()), // ✅ No red line now
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _progressItem(String title, String value) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        Text(title, style: TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _dashboardTile(
      BuildContext context, String title, IconData icon, Widget page) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(2, 2)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.pink),
            SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}





