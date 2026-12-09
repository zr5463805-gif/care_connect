import 'package:material_ui/material_ui.dart';

class adminDashboard extends StatelessWidget {
  const adminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF0F9F6),

      // Drawer
      drawer: Drawer(
        backgroundColor: const Color(0xffF0F9F6),
        child: Column(
          children: [

            // Drawer Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 60,
                bottom: 25,
                left: 20,
              ),
              color: const Color(0xff16A085),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Color(0xff16A085),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Admin",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "admin@gmail.com",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            ListTile(
              leading: const Icon(Icons.home, color: Color(0xff16A085)),
              title: const Text("Home"),
              onTap: () => Navigator.pop(context),
            ),

            ListTile(
              leading: const Icon(Icons.person, color: Color(0xff16A085)),
              title: const Text("My Profile"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.calendar_month,
                  color: Color(0xff16A085)),
              title: const Text("My Bookings"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.settings,
                  color: Color(0xff16A085)),
              title: const Text("Settings"),
              onTap: () {},
            ),

            const Spacer(),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {},
            ),
         ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Provider Documents"),
              onTap: () {},
            ),
         ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Manage Accounts"),
              onTap: () {},
            ),
         ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Manage bookings"),
              onTap: () {},
            ),
         ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Complaints"),
              onTap: () {},
            ),
        
          ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Block providers"),
              onTap: () {},
            ),
         ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("System Management"),
              onTap: () {},
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [

            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xff16A085),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Gujranwala",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Hello, Admin",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Drawer Open Button
                  Builder(
                    builder: (context) {
                      return IconButton(
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                        icon: const Icon(
                          Icons.menu,
                          color: Colors.white,
                          size: 30,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Dashboard Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    // Service Cards
                    Row(
                      children: [

                        Expanded(
                          child: Container(
                            height: 160,
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xffD5E8E2),
                              ),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.local_hospital,
                                  size: 40,
                                  color: Color(0xff16A085),
                                ),
                                SizedBox(height: 15),
                                Text(
                                  "Private Ambulance",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Container(
                            height: 160,
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xffD5E8E2),
                              ),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.medical_services,
                                  size: 40,
                                  color: Color(0xff16A085),
                                ),
                                SizedBox(height: 15),
                                Text(
                                  "Home Nursing",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "Upcoming Booking",
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff183B35),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Booking Container
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xffD5E8E2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Nurse Visit",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xffD8F5EC),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  "Accepted",
                                  style: TextStyle(
                                    color: Color(0xff167A65),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            "Tomorrow, 10:00 AM",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Emergency Message
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xffFFF0F0),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text(
                        "For critical emergencies, call Rescue 1122 directly.",
                        style: TextStyle(
                          color: Color(0xff984848),
                          fontSize: 16,
                        ),
                      ),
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
}