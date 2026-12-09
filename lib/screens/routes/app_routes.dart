import 'package:care_connect/screens/admins/admin_dashboard.dart';
import 'package:care_connect/screens/authentication/login.dart';
import 'package:care_connect/screens/authentication/register.dart';
import 'package:care_connect/screens/provider/providerdashboard.dart';
import 'package:get/get.dart';
import 'Package:care_connect/screens/routes/app_routes.dart';
import 'package:care_connect/screens/user/userdashboard.dart';

class AppRoutes {
  static const Login = '/Login';
  static const Register='/Register';
  static const providerDashboard='/ProviderDashboard';
 static const admindashboard='/AdminDashboard';
 static const userdashboard='/userdashboard';
   static final pages =[
    GetPage(
      name: Login,
     page: () => LoginScreen(),
     //middlewares:[AuthMiddleware()]
     ),
      GetPage( 
       name : Register,
       page: ()=>RegisterScreen(),
      ),
GetPage( 
       name : admindashboard,
       page: ()=>adminDashboard(),
      ),
     GetPage( 
       name : providerDashboard,
       page: ()=>ProviderDashboard(),
     ),
       GetPage( 
       name : userdashboard,
       page: ()=>UserDashboard(),
     ),
   ];

  
}