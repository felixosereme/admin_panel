import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:accuse_express_admin/core/widgets/app_button_widget.dart';
import 'package:accuse_express_admin/core/widgets/input_widget.dart';
import 'package:accuse_express_admin/service/auth.dart';
import 'package:accuse_express_admin/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AdminLoginPage extends StatefulWidget {
const AdminLoginPage({
    Key? key,
  }) : super(key: key);

  @override
  State<AdminLoginPage> createState() => AdminLoginState();
}

class AdminLoginState extends State<AdminLoginPage> {

  ValueNotifier<bool> isBusy = ValueNotifier(false);

  late TextEditingController _emailTextController;
  late TextEditingController _passWordTextController;

  final _formKey = GlobalKey<FormState>();

   @override
  void initState() {
    _emailTextController = TextEditingController();
    _passWordTextController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailTextController.dispose();
    _passWordTextController.dispose();
    super.dispose();
  }

  Widget _buildLoginCard(BuildContext context, AppState state) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.35,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 18,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/logo/icon1.png", height: 150),
              const SizedBox(height: 30),
              Text(
                "Admin",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color.fromARGB(255, 239, 239, 243),
                ),
              ),
              const SizedBox(height: 32),
              InputWidget(
                    keyboardType: TextInputType.emailAddress,
                    kController: _emailTextController,
                    validator: (String? value) {
                      return (value != null && value.contains('@'))
                          ? 'Do not use the @ char.'
                          : null;
                    },
                    topLabel: "Email",
                    hintText: "Enter E-mail",
                  ),
              const SizedBox(height: 20),
              InputWidget(
                topLabel: "Password",
                obscureText: true,
                hintText: "Enter Password",
                kController: _passWordTextController,
                validator: (String? value) {
                      return (value != null && value.isEmpty)
                          ? 'Password cannot be empty'
                          : null;
                    }
              ),
              const SizedBox(height: 24),
              state.isBusy?CircularProgressIndicator():AppButton(
                    type: ButtonType.PRIMARY,
                    text: "Sign In",
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        state.setBusy = true;
                        final auth = context.read<AuthService>();
                        final ok = await auth.login(
                          email: _emailTextController.text,
                          password: _passWordTextController.text,
                        );
                        if (!ok) {
                          // Show toast/snackbar/dialog
                        }
                      }
                    },
                  ),

              const SizedBox(height: 24),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final state = context.watch<AppState>();
    
    return Scaffold(
      backgroundColor: bgColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(child: _buildLoginCard(context, state)),
            ),
          );
        },
      ),
    );
  }
}
