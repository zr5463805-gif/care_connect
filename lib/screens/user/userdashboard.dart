import 'package:material_ui/material_ui.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F6),

      appBar: AppBar(
        title: const Text('Medical Care Dashboard'),
        backgroundColor: const Color(0xFF16A58C),
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  'Medical Care Services',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // Book Ambulance

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.teal),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Book Ambulance',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Icon(
                        Icons.local_hospital,
                        size: 50,
                        color: Colors.teal,
                      ),

                      const SizedBox(height: 15),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const BookAmbulancePage(),
                            ),
                          );
                        },
                        child: const Text('Book Now'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Available Ambulances

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.teal),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Available Ambulances',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Icon(
                        Icons.airport_shuttle,
                        size: 50,
                        color: Colors.teal,
                      ),

                      const SizedBox(height: 15),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                   AvailableAmbulancesPage(),
                            ),
                          );
                        },
                        child: const Text('View Ambulances'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Book Home Nurse

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.teal),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Book Home Nurse',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Icon(
                        Icons.medical_services,
                        size: 50,
                        color: Colors.teal,
                      ),

                      const SizedBox(height: 15),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HomeNursePage(),
                            ),
                          );
                        },
                        child: const Text('Book Nurse'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BookAmbulancePage extends StatelessWidget {
  const BookAmbulancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Ambulance')),
      body: const Center(child: Text('Ambulance booking')),
    );
  }
}

class AvailableAmbulancesPage extends StatelessWidget {
  const AvailableAmbulancesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Available Ambulances')),
      body: const Center(child: Text('Available ambulances')),
    );
  }
}

class HomeNursePage extends StatelessWidget {
  const HomeNursePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Home Nurse')),
      body: const Center(child: Text('Home nurse booking')),
    );
  }
}