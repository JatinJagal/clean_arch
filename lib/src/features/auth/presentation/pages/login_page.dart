import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/common/widgets/custom_button.dart';
import 'package:shoppy_app/core/common/widgets/custom_textfield.dart';
import 'package:shoppy_app/core/common/widgets/social_button.dart';
import 'package:shoppy_app/core/utils/global.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/auth_provider.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_state.dart';
import 'package:shoppy_app/src/features/home/presentation/pages/bottom_nav_page.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();

  static validateLogin(String username, String password) {}
}

class _LoginPageState extends ConsumerState<LoginPage>
    with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authStateNotifierProvider);
    /* ref.listen(
      authStateNotifierProvider.select((value) => value),
      ((previous, next) {
        if (next is Failure) {
          showCustomSnackBar(
            context,
            message: next.error.message,
            backgroundColor: Colors.red.shade600,
            icon: Icons.error_outline,
          );
        } else if (next is Success) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const BottomNavPage(),
            ),
            (route) => false,
          );
          showCustomSnackBar(
            context,
            message: 'Login Successful',
            backgroundColor: Colors.green.shade600,
            icon: Icons.check_circle_outline,
          );
        }
      }),
    );*/

    ref.listen(
      authStateNotifierProvider.select((value) => value),
      (previous, value) {
        if (value is Success) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const BottomNavPage(),
            ),
            (route) => false,
          );
          showCustomSnackBar(
            context,
            message: 'Login Successful',
            backgroundColor: Colors.green.shade600,
            icon: Icons.check_circle_outline,
          );
          ref.read(authLocalDataSourceProvider).saveToken(value.data.token!);
        } else if (value is Failure) {
          showCustomSnackBar(
            context,
            message: value.error.message,
            backgroundColor: Colors.red.shade600,
            icon: Icons.error_outline,
          );
        }
      },
    );

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  // ignore: deprecated_member_use
                  Theme.of(context).primaryColor.withOpacity(0.1),
                  Theme.of(context).scaffoldBackgroundColor,
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          // Logo/Icon Section
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  Theme.of(context).primaryColor,
                                  Theme.of(context)
                                      .primaryColor
                                      // ignore: deprecated_member_use
                                      .withOpacity(0.7),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Theme.of(context)
                                      .primaryColor
                                      // ignore: deprecated_member_use
                                      .withOpacity(0.3),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.shopping_bag_outlined,
                              size: 50,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Welcome Text
                          Text(
                            'Welcome Back',
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.color,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Sign in to continue shopping',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.color
                                          // ignore: deprecated_member_use
                                          ?.withOpacity(0.6),
                                    ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 48),

                          // Username Field
                          CustomTextField(
                            controller: _usernameController,
                            // labelText: 'Username',
                            hintText: "Enter your username",
                            prefixIcon: Icon(
                              Icons.person_outline,
                              color: Theme.of(context).primaryColor,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your username';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),

                          // Password Field
                          CustomTextField(
                            controller: _passwordController,
                            // labelText: 'Password',
                            hintText: "Enter your password",
                            obscureText: _obscurePassword,
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              color: Theme.of(context).primaryColor,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: Theme.of(context)
                                    .primaryColor
                                    // ignore: deprecated_member_use
                                    .withOpacity(0.7),
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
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
                          const SizedBox(height: 12),

                          // Forgot Password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                // Handle forgot password
                              },
                              child: Text(
                                'Forgot Password?',
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Login Button
                          SizedBox(
                            height: 56,
                            child: state is Loading
                                ? Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: LinearGradient(
                                        colors: [
                                          Theme.of(context)
                                              .primaryColor
                                              // ignore: deprecated_member_use
                                              .withOpacity(0.7),
                                          Theme.of(context)
                                              .primaryColor
                                              // ignore: deprecated_member_use
                                              .withOpacity(0.5),
                                        ],
                                      ),
                                    ),
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2.5,
                                      ),
                                    ),
                                  )
                                : CustomButton(
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        ref
                                            .read(authStateNotifierProvider
                                                .notifier)
                                            .loginUser(
                                              _usernameController.text,
                                              _passwordController.text,
                                            );
                                      }
                                    },
                                  ),
                          ),
                          const SizedBox(height: 24),

                          // Divider with OR
                          Row(
                            children: [
                              Expanded(
                                  child: Divider(
                                      // ignore: deprecated_member_use
                                      color: Colors.grey.withOpacity(0.3))),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'OR',
                                  style: TextStyle(
                                    // ignore: deprecated_member_use
                                    color: Colors.grey.withOpacity(0.6),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Divider(
                                      // ignore: deprecated_member_use
                                      color: Colors.grey.withOpacity(0.3))),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Social Login Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SocialButton(
                                icon: Icons.g_mobiledata,
                                onPressed: () {
                                  // Handle Google login
                                },
                              ),
                              SocialButton(
                                icon: Icons.facebook,
                                onPressed: () {
                                  // Handle Facebook login
                                },
                              ),
                              SocialButton(
                                icon: Icons.apple,
                                onPressed: () {
                                  // Handle Apple login
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),

                          // Sign Up Link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account? ",
                                style: TextStyle(
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.color
                                      // ignore: deprecated_member_use
                                      ?.withOpacity(0.6),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // Navigate to sign up
                                },
                                child: Text(
                                  'Sign Up',
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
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
            ),
          ),
        ),
      ),
    );
  }
}
