import 'package:flutter/material.dart';
import '../models/visitor.dart'; // Import the new Visitor model
import './virtual_card_screen.dart'; // Import the new screen
import './scan_screen.dart'; // Import the scan screen

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Sample list of visitors
  final List<Visitor> _recentVisitors = [
    Visitor(id: '1', name: 'El Amrani', service: 'Direction IT', entryTime: '09H45', status: 'Accepté'),
    Visitor(id: '2', name: 'Fatima Zahra', service: 'Service RH', entryTime: '10H15', status: 'Accepté'),
    Visitor(id: '3', name: 'Youssef Ali', service: 'Direction Générale', entryTime: '11H00', status: 'Refusé'),
    Visitor(id: '4', name: 'Ahmed Bennani', service: 'Service Compta', entryTime: '11H30', status: 'Accepté'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5A1F40), // Deep purple/maroon background
      appBar: AppBar(
        backgroundColor: Colors.white, // White app bar
        title: Row(
          children: [
            // Placeholder for logo (replace with actual Image widget)
            Container(
              width: 40, 
              height: 40, 
              color: Colors.grey[300],
              margin: EdgeInsets.only(right: 8.0),
              // Example for adding an image asset:
              // Image.asset('assets/images/hcp_logo.png', height: 40),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('المندوبية السامية للتخطيط', style: TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.bold)), // Added bold for Arabic text
                Text('HAUT-COMMISSARIAT AU PLAN', style: TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () {}, child: Text('Accueil', style: TextStyle(color: Colors.black87))),
          TextButton(onPressed: () {}, child: Text('Visiteurs', style: TextStyle(color: Colors.black87))),
          TextButton(onPressed: () {}, child: Text('Employés', style: TextStyle(color: Colors.black87))),
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none, color: Colors.black87)),
          IconButton(onPressed: () {}, icon: Icon(Icons.person_outline, color: Colors.black87)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.home, color: Colors.white), // House icon for Tableau de bord
                  SizedBox(width: 8.0),
                  Text('Tableau de bord', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ),
            // Section for "Visiteurs du jour" and "Visites planifiées"
            Row(
              crossAxisAlignment: CrossAxisAlignment.start, // Align cards to the top
              children: [
                // Placeholder for Visiteurs du jour
                Expanded(
                  child: Card(
                    color: const Color(0xFF5A1F40), // Card background color
                    elevation: 4.0, // Add a subtle shadow
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)), // Added rounded corners
                    child: Padding(
                      padding: const EdgeInsets.all(20.0), // Increased padding
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
                        children: [
                          Icon(Icons.check_circle, color: Colors.green, size: 30), // Icon color and size
                          SizedBox(height: 12.0), // Increased spacing
                          Text('Visiteurs du jour', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 16)), // Text style and color, added center alignment
                          SizedBox(height: 8.0), // Increased spacing
                          Text('32', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)), // Increased font size
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.0), // Spacing between cards
                // Placeholder for Visites planifiées
                Expanded(
                  child: Card(
                    color: const Color(0xFF5A1F40), // Card background color
                    elevation: 4.0, // Add a subtle shadow
                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)), // Added rounded corners
                    child: Padding(
                      padding: const EdgeInsets.all(20.0), // Increased padding
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
                        children: [
                          Icon(Icons.calendar_today, color: Colors.white, size: 30), // Icon color and size
                          SizedBox(height: 12.0), // Increased spacing
                          Text('Visites planifiées', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 16)), // Text style and color, added center alignment
                          SizedBox(height: 8.0), // Increased spacing
                          Text('12', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)), // Increased font size
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 24.0), // Spacing between sections

            // Section for "Statistiques"
            Card(
              color: const Color(0xFF5A1F40), // Card background color
              elevation: 4.0, // Add a subtle shadow
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)), // Added rounded corners
              child: Padding(
                padding: const EdgeInsets.all(20.0), // Increased padding
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.bar_chart, color: Colors.white), // Icon color
                        SizedBox(width: 8.0),
                        Text('Statistiques', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)), // Text style and color
                      ],
                    ),
                    SizedBox(height: 8.0),
                    Text('- Visiteurs cette semaine : 103', style: TextStyle(color: Colors.white, fontSize: 16)), // Text style and color
                    Text('- Employés consultés : 18', style: TextStyle(color: Colors.white, fontSize: 16)), // Text style and color
                  ],
                ),
              ),
            ),

            SizedBox(height: 24.0), // Spacing between sections

            // Section for "Liste récente des visiteurs"
            Card(
              color: const Color(0xFF5A1F40), // Card background color
              elevation: 4.0, // Add a subtle shadow
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)), // Added rounded corners
              child: Padding(
                padding: const EdgeInsets.all(20.0), // Increased padding
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Row(
                      children: [
                         Icon(Icons.person, color: Colors.white), // Icon color
                         SizedBox(width: 8.0),
                        Text('Liste récente des visiteurs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)), // Text style and color
                      ],
                    ),
                    SizedBox(height: 8.0),
                    // Placeholder for the list/table of visitors
                    // Refactoring to use Column of Rows for better visual match
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Row
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0), // Add padding to header row
                          child: Row(
                            children: [
                              Expanded(child: Text('Nom', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                              Expanded(flex: 2, child: Text('Service visité', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                              Expanded(child: Text('Heure d\'entrée', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                              Expanded(child: Text('Statut', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                              Expanded(child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white), textAlign: TextAlign.center,)),
                            ],
                          ),
                        ),
                        Divider(color: Colors.white70, height: 1), // Divider between header and rows, adjusted height
                        // Generate visitor rows dynamically
                        ..._recentVisitors.map((visitor) => _buildVisitorRow(visitor)).toList(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVisitorRow(Visitor visitor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(child: Text(visitor.name, style: TextStyle(color: Colors.white))),
          Expanded(flex: 2, child: Text(visitor.service, style: TextStyle(color: Colors.white))),
          Expanded(child: Text(visitor.entryTime, style: TextStyle(color: Colors.white))),
          Expanded(child: Row(
            children: [
              Icon(
                visitor.status == 'Accepté' ? Icons.check_circle : Icons.cancel,
                color: visitor.status == 'Accepté' ? Colors.green : Colors.red,
                size: 18,
              ),
              SizedBox(width: 4.0),
              Text(visitor.status, style: TextStyle(color: Colors.white)),
            ],
          )),
          Expanded(
            child: IconButton(
              icon: Icon(Icons.qr_code, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VirtualCardScreen(visitor: visitor),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
} 