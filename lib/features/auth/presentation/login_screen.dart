import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/login_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    
    return Scaffold(
      body: ResponsiveScreenWrapper(
        hasGradientBackground: true,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Top spacing
            SizedBox(height: isLandscape ? size.height * 0.05 : size.height * 0.08),
            
            // App Logo & Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/icon/app_icon.png',
                    width: isLandscape ? 48 : 72,
                    height: isLandscape ? 48 : 72,
                  ),
                  SizedBox(height: isLandscape ? 8 : 12),
                  Text(
                    'PSLS',
                    style: TextStyle(
                      fontSize: isLandscape ? 20 : 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Patient Safety & Learning System',
                    style: TextStyle(fontSize: isLandscape ? 12 : 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            // Spacer to center the card
            SizedBox(height: isLandscape ? size.height * 0.05 : size.height * 0.08),
            
            // Login Form Card
            GlassCard(
              width: isLandscape ? size.width * 0.6 : size.width * 0.85,
              padding: EdgeInsets.all(isLandscape ? 24 : 32),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: isLandscape ? 8 : 24),
                    
                    CustomTextField(
                      controller: _emailController,
                      labelText: 'Email / Username',
                      prefixIcon: Icons.person,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    
                    const SizedBox(height: 16),
                    
                    PasswordTextField(
                      controller: _passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    
                    SizedBox(height: isLandscape ? 16 : 28),
                    
                    CustomElevatedButton(
                      onPressed: _login,
                      text: 'Login',
                      isLoading: _isLoading,
                    ),
                    
                    TextButton(
                      onPressed: () {},
                      child: const Text('Forgot Password?'),
                    ),
                  ],
                ),
              ),
            ),
            
            // Bottom spacing
            SizedBox(height: isLandscape ? size.height * 0.05 : size.height * 0.08),
          ],
        ),
      ),
    );
  }

  void _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        final success = await LoginService().login(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );

        if (!mounted) return;

        setState(() => _isLoading = false);

        if (success) {
          context.go('/dashboard');
          CustomSnackbar.showSuccess(context, 'Successfully Logged In');
        } else {
          CustomSnackbar.showError(
            context,
            'Login Failed. Invalid Credentials.',
          );
        }
      } catch (e) {
        if (!mounted) return;
        
        setState(() => _isLoading = false);
        CustomSnackbar.showError(context, 'Error: ${e.toString()}');
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}