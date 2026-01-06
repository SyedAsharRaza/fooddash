import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../main.dart';
import '../../providers/food_app_provider.dart';
import '../admin/dashboard.dart';
import '../customer/dashboard.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  String selectedRole = "customer";
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  bool _obscurePassword = true;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    nameController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    addressController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FoodAppProvider>(context, listen: false);

    return MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(24),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Card(
                      elevation: 15,
                      shadowColor: Colors.black45,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                        constraints: BoxConstraints(maxWidth: 400),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.restaurant_menu,
                              size: 60,
                              color: Color(0xFFFF6B6B),
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Welcome!',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFF6B6B),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              provider.restaurantName,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            SizedBox(height: 32),

                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return ToggleButtons(
                                    borderRadius: BorderRadius.circular(12),
                                    selectedColor: Colors.white,
                                    fillColor: Color(0xFFFF6B6B),
                                    color: Color(0xFFFF6B6B),
                                    constraints: BoxConstraints(
                                      minHeight: 45,
                                      minWidth: (constraints.maxWidth / 2) - 8,
                                    ),
                                    isSelected: [
                                      selectedRole == "customer",
                                      selectedRole == "admin",
                                    ],
                                    onPressed: (index) {
                                      setState(() {
                                        selectedRole = index == 0 ? "customer" : "admin";
                                        nameController.clear();
                                        passwordController.clear();
                                        phoneController.clear();
                                        addressController.clear();
                                      });
                                    },
                                    children:[
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.person, size: 20),
                                          SizedBox(width: 8),
                                          Text('Customer'),
                                        ],
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.admin_panel_settings, size: 20),
                                          SizedBox(width: 8),
                                          Text('Admin'),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),

                            SizedBox(height: 32),

                            if (selectedRole == "customer") ...[
                              _buildTextField(
                                controller: nameController,
                                label: 'Your Name',
                                icon: Icons.person_outline,
                                hint: 'Enter your full name',
                              ),
                              SizedBox(height: 16),
                              _buildTextField(
                                controller: phoneController,
                                label: 'Phone Number (Optional)',
                                icon: Icons.phone_outlined,
                                hint: '+92 300 1234567',
                                keyboardType: TextInputType.phone,
                              ),
                              SizedBox(height: 16),
                              _buildTextField(
                                controller: addressController,
                                label: 'Delivery Address (Optional)',
                                icon: Icons.location_on_outlined,
                                hint: 'Enter your address',
                                maxLines: 2,
                              ),
                            ],

                            if (selectedRole == "admin") ...[
                              _buildTextField(
                                controller: passwordController,
                                label: 'Admin Password',
                                icon: Icons.lock_outline,
                                hint: 'Enter admin password',
                                obscureText: _obscurePassword,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                            ],

                            SizedBox(height: 32),

                            ElevatedButton(
                              onPressed: () => _handleLogin(provider),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFFF6B6B),
                                padding: EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                minimumSize: Size(double.infinity, 50),
                                elevation: 5,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Continue',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Icon(Icons.arrow_forward, color: Colors.white),
                                ],
                              ),
                            ),

                            if (selectedRole == "customer") ...[
                              SizedBox(height: 16),
                              Text(
                                'Guest checkout available',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        )
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: Color(0xFFFF6B6B)),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xFFFF6B6B), width: 2),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }

  void _handleLogin(FoodAppProvider provider) {
    if (selectedRole == "customer") {
      String name = nameController.text.trim();
      if (name.isEmpty) {
        _showSnackBar('Please enter your name', isError: true);
        return;
      }

      provider.currentCustomerName = name;
      provider.currentCustomerPhone = phoneController.text.trim().isEmpty
          ? null
          : phoneController.text.trim();
      provider.currentCustomerAddress = addressController.text.trim().isEmpty
          ? null
          : addressController.text.trim();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => CustomerDashboard()),
      );
    } else {
      String password = passwordController.text;
      if (password.isEmpty) {
        _showSnackBar('Please enter admin password', isError: true);
        return;
      }

      if (provider.verifyAdminPassword(password)) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AdminDashboard()),
        );
      } else {
        _showSnackBar('Invalid admin password', isError: true);
      }
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
            ),
            SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }
}
