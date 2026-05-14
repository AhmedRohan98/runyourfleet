import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Brand Colors
    const Color primaryBlue = Color(0xFF2a93aa);
    const Color successGreen = Color(0xFF91c959);
    const Color ryfPink = Color(0xFFef529e);
    const Color ryfRed = Color(0xFFe74c3c); // Approximate red
    const Color textColor = Color(0xFF6a6c6f);
    const Color borderColor = Color(0xFFeaeaea);

    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            children: [
              TextSpan(text: 'your fleet manager', style: TextStyle(color: primaryBlue)),
              TextSpan(text: ' dashboard', style: TextStyle(color: ryfPink)),
            ],
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: textColor),
        elevation: 1,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: borderColor,
            height: 1.0,
          ),
        ),
        actions: [
            IconButton(onPressed: (){}, icon: const Icon(Icons.logout, color: textColor,))
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
               decoration: BoxDecoration(
                 color: Colors.white,
                  border: Border(bottom: BorderSide(color: borderColor))
               ),
              child: Center(
                  child: Text("runyourfleet", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primaryBlue))
              ),
            ),
             _buildDrawerItem(Icons.dashboard, "Dashboard", onTap: (){}),
             _buildDrawerItem(Icons.directions_car, "Your Fleet", onTap: (){}),
             _buildDrawerItem(Icons.person, "Your Drivers", onTap: (){}),
             _buildDrawerItem(Icons.payment, "Accounts", onTap: (){}),
             _buildDrawerItem(Icons.local_shipping, "Rental", onTap: (){}),
             _buildDrawerItem(Icons.camera_alt, "Fines", onTap: (){}),
             _buildDrawerItem(Icons.description, "Your Documents", onTap: (){}),
             _buildDrawerItem(Icons.bar_chart, "Reports", onTap: (){}, isNew: true),
             _buildDrawerItem(Icons.settings, "Admin", onTap: (){}),
          ],
        ),
      ),
      backgroundColor: const Color(0xFFf1f3f6), // Light grey background like dashboard
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Stats Row
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                   return Row(
                     children: [
                       Expanded(child: _buildStatCard("Active Vehicles", "125", Icons.directions_car, successGreen)),
                       const SizedBox(width: 16),
                       Expanded(child: _buildStatCard("Breakdowns", "3", Icons.speed, primaryBlue)),
                       const SizedBox(width: 16),
                       Expanded(child: _buildStatCard("Active Drivers", "118", Icons.group, ryfPink)),
                     ],
                   );
                } else {
                  return Column(
                    children: [
                      _buildStatCard("Active Vehicles", "125", Icons.directions_car, successGreen),
                      const SizedBox(height: 16),
                      _buildStatCard("Breakdowns", "3", Icons.speed, primaryBlue),
                      const SizedBox(height: 16),
                      _buildStatCard("Active Drivers", "118", Icons.group, ryfPink),
                    ],
                  );
                }
              }
            ),

            const SizedBox(height: 24),

            // Reminders Section
             _buildSectionTitle("Reminders", ryfPink, Icons.calendar_today),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: borderColor),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _buildReminderRow("MOT Due:", "AB12 CDE", "12/12/2026", ryfPink),
                    const Divider(height: 30),
                    _buildReminderRow("TAX Due:", "XY34 ZAB", "01/01/2027", ryfPink),
                  ],
                ),
              ),
            ),


            const SizedBox(height: 24),

            // Subscriptions Section
            _buildSectionTitle("Subscriptions", successGreen, Icons.directions_car),
            const SizedBox(height: 12),
            Card(
               elevation: 0,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: borderColor),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _buildSubscriptionRow("runyourfleet Level 1", "10", "runyourfleet Level 2", "50", "runyourfleet Level 3", "5", successGreen),
                    const Divider(),
                    _buildSubscriptionRow("Connect", "20", "Connect Plus", "15", "Grey Fleet", "40", successGreen),
                    const Divider(),
                     _buildSubscriptionRow("Service Pack", "60", "Service Pack Connect", "12", "Service Pack Connect Plus", "8", successGreen),
                  ],
                ),
              ),
            ),


             const SizedBox(height: 24),

            // Breakdown Service Section
            _buildSectionTitle("Breakdown Service", primaryBlue, Icons.speed), // Using speed icon to mimic tachometer
            const SizedBox(height: 12),
            Card(
               elevation: 0,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: borderColor),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _buildSubscriptionRow("Pay On Use", "5", "Roadside Recovery At Home", "2", "Roadside Recovery + Onward", "1", primaryBlue),
                    const Divider(),
                    _buildSubscriptionRow("Roadside Recovery + EU", "0", "Minibus Assist", "0", "Heavy Minibus Assist", "0", primaryBlue),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Driver Summary Section
            _buildSectionTitle("Driver Summary", ryfPink, Icons.pie_chart),
             const SizedBox(height: 12),
            Card(
              elevation: 0,
               shape: RoundedRectangleBorder(
                side: const BorderSide(color: borderColor),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: LayoutBuilder(
                   builder: (context, constraints) {
                    bool isWide = constraints.maxWidth > 600;
                    return isWide 
                      ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  _buildDriverProgress("High Risk Drivers", "2", 10, ryfPink),
                                  const SizedBox(height: 20),
                                   _buildDriverProgress("Low Risk Drivers", "100", 90, Colors.green),
                                ],
                              ),
                            ),
                            const SizedBox(width: 40),
                            Expanded(
                              child: Column(
                                children: [
                                   _buildDriverProgress("Medium Risk Drivers", "5", 25, Colors.orange),
                                   const SizedBox(height: 20),
                                    _buildDriverProgress("Drivers with Pending Consent", "10", 15, Colors.lightBlue),
                                ],
                              ),
                            )
                          ],
                        )
                      : Column(
                          children: [
                             _buildDriverProgress("High Risk Drivers", "2", 10, ryfPink),
                              const SizedBox(height: 20),
                              _buildDriverProgress("Low Risk Drivers", "100", 90, Colors.green),
                              const SizedBox(height: 20),
                              _buildDriverProgress("Medium Risk Drivers", "5", 25, Colors.orange),
                              const SizedBox(height: 20),
                              _buildDriverProgress("Drivers with Pending Consent", "10", 15, Colors.lightBlue),
                          ],
                      );
                   }
                )
              ),
            )

          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.normal, color: Color(0xFF6a6c6f))),
        Icon(icon, color: color, size: 30),
      ],
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon, Color color) {
    return Card(
      elevation: 0,
       shape: RoundedRectangleBorder(
            side: const BorderSide(color: Color(0xFFeaeaea)),
            borderRadius: BorderRadius.circular(4),
          ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          children: [
             Text(count, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: color)),
             const SizedBox(height: 8),
             Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6a6c6f))),
             const SizedBox(height: 16),
             Icon(icon, size: 60, color: color.withOpacity(0.8)),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderRow(String label, String reg, String date, Color color) {
    return Row(
      children: [
         Expanded(
           flex: 2,
           child: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color), textAlign: TextAlign.right,)
         ),
         const SizedBox(width: 20),
         Expanded(
           flex: 2,
           child: Text(reg, style: const TextStyle(fontSize: 16, color: Color(0xFF6a6c6f)))
         ),
         Expanded(
           flex: 2,
           child: Text(date, style: const TextStyle(fontSize: 16, color: Color(0xFF6a6c6f)))
         ),
      ],
    );
  }

  Widget _buildSubscriptionRow(String t1, String v1, String t2, String v2, String t3, String v3, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(child: _buildSubItem(t1, v1, color)),
          Container(width: 1, height: 40, color: const Color(0xFFeaeaea)),
          Expanded(child: _buildSubItem(t2, v2, color)),
          Container(width: 1, height: 40, color: const Color(0xFFeaeaea)),
          Expanded(child: _buildSubItem(t3, v3, color)),
        ],
      ),
    );
  }
  
  Widget _buildSubItem(String title, String value, Color color) {
    return Column(
      children: [
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF6a6c6f))),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildDriverProgress(String label, String value, int percentage, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF6a6c6f))),
             Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: const Color(0xFFf1f3f6),
          color: color,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        )
      ],
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, {required VoidCallback onTap, bool isNew = false}) {
    return ListTile(
      leading: Icon(icon, size: 20, color: const Color(0xFF6a6c6f)),
      title: Row(
        children: [
          Text(title, style: const TextStyle(color: Color(0xFF6a6c6f), fontSize: 14, fontWeight: FontWeight.w600)),
          if (isNew) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(color: const Color(0xFF62cb31), borderRadius: BorderRadius.circular(2)),
              child: const Text("NEW", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            )
          ]
        ],
      ),
      onTap: onTap,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
    );
  }
}
