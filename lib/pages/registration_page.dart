import 'package:material_ui/material_ui.dart';
import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  // controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;
  bool agreed = false;
  String message = '';

  final _gap = const SizedBox(height: 20);

  // key
  final _globalKey = GlobalKey<FormState>();

  void register() {
    if (!_globalKey.currentState!.validate()) return;

    if (!agreed) {
      setState(() {
        message = 'Please agree to the terms';
      });
      return;
    }

    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // green top part
            Container(
              color: colors.primary,
              padding: const EdgeInsets.fromLTRB(20, 12, 14, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.maybePop(context),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white10,
                        ),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const Expanded(
                        child: Text(
                          'Evently',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'JOIN EVENTLY',
                              style: TextStyle(
                                fontSize: 12,
                                color: colors.secondary,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Create your\naccount',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Save designs, plan with AI and book your event in minutes.',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // arch shaped photo
                      Container(
                        width: 100,
                        height: 140,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(50),
                          ),
                          border: Border.all(color: colors.secondary),
                          image: DecorationImage(
                            image: AssetImage('assets/images/onboard1.jpeg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // green behind the top of the card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [colors.primary, colors.surface],
                  stops: const [0.07, 0.07],
                ),
              ),
              // white card
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Form(
                  key: _globalKey,
                  child: Column(
                    children: [
                      MyTextFormFieldWidget(
                        controller: nameController,
                        labelText: 'Full name',
                        hintText: 'Sita Sharma',
                        errorText: 'Please enter your name',
                      ),
                      _gap,
                      MyTextFormFieldWidget(
                        controller: phoneController,
                        labelText: 'Phone number',
                        hintText: '98XXXXXXXX',
                        errorText: 'Please enter phone number',
                        keyboardType: TextInputType.phone,
                        prefixIcon: const SizedBox(
                          width: 76,
                          child: Center(
                            child: Text(
                              '+977  |',
                              style: TextStyle(color: Colors.black54),
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || !RegExp(r'^9\d{9}$').hasMatch(value)) {
                            return 'Enter a 10 digit mobile number';
                          }
                          return null;
                        },
                      ),
                      _gap,
                      MyTextFormFieldWidget(
                        controller: emailController,
                        labelText: 'Email',
                        hintText: 'you@example.com',
                        errorText: 'Please enter email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || !value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      _gap,
                      MyTextFormFieldWidget(
                        controller: passwordController,
                        labelText: 'Password',
                        errorText: 'Please enter password',
                        isObscure: hidePassword,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Use at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),

                      // terms
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                agreed = !agreed;
                                message = '';
                              });
                            },
                            icon: Icon(
                              agreed ? Icons.check_circle : Icons.circle_outlined,
                              color: colors.primary,
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              "I agree to Evently's terms and to be contacted about my bookings.",
                              style: TextStyle(fontSize: 12, color: Colors.black54),
                            ),
                          ),
                        ],
                      ),
                      if (message.isNotEmpty)
                        Text(message, style: const TextStyle(color: Colors.red)),
                      const SizedBox(height: 12),

                      // gold button
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFDAB06A), Color(0xFFC5833D)],
                          ),
                        ),
                        child: MyButtonWidget(
                          text: 'Create account',
                          color: Colors.transparent,
                          textColor: colors.primary,
                          onPressed: register,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // bottom link
            TextButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
              child: Text.rich(
                TextSpan(
                  text: 'Already have an account? ',
                  style: const TextStyle(color: Colors.black54),
                  children: [
                    TextSpan(
                      text: 'Log in',
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}