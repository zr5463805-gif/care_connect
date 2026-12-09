import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';
import '../../core/utilies/theme.dart';
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final String userEmail = 'user@gmail.com';
  final String adminEmail = 'admin@gmail.com';
  final String providerEmail = 'provider@gmail.com';

  final String myPassword = '12345678';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),

              decoration: AppTheme.cardDecoration,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Logo
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Icon(
                      Icons.health_and_safety,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),

                  const SizedBox(height: 35),

                  // Heading
                  const Text(
                    'Welcome back',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Log in to continue',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Email Field
                  TextField(
                    controller: email,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person_outline),
                      hintText: 'Phone or email',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Password Field
                  TextField(
                    controller: password,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline),
                      hintText: 'Password',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Forgot password?',
                        style: TextStyle(
                          color: AppTheme.secondaryColor,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {
                        if (email.text == adminEmail &&
                            password.text == myPassword) {

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Login succesfull'),
                              backgroundColor: Colors.redAccent,
                            ),
                          );

                          Get.toNamed(AppRoutes.admindashboard);

                        }

                         else if (email.text == providerEmail &&
                            password.text == myPassword) {
                        
                          ScaffoldMessenger.of(context).showSnackBar(
                           const SnackBar(
                              content: Text('Login succesfull'),
                               backgroundColor: Colors.redAccent,
                             ),
                          );
                        Get.toNamed(AppRoutes.providerDashboard);
                         }
                         else if (email.text == userEmail &&
                            password.text == myPassword) {
                        
                          ScaffoldMessenger.of(context).showSnackBar(
                           const SnackBar(
                              content: Text('Login succesfull'),
                               backgroundColor: Colors.redAccent,
                             ),
                          );
                        Get.toNamed(AppRoutes.userdashboard);
                         }


                        else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('invalid email and password'),
                            ),
                          );
                          
                        }
                      },
                      style:AppTheme.buttonStyle,
                       

                      

                      child: const Text(
                        'Log in',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Register Text
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'New here? ',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.Register);
                        },
                        child: const Text(
                          'Register',
                          style: TextStyle(
                            color: AppTheme.secondaryColor,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}