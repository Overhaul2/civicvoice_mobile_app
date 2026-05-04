import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/core/utils/input_widget.dart';
import 'package:civic_voice/modules/auth/login/controller/login_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 100),
              Container(
                height: 150,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/login1.png'),
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Bon retour parmis nous !',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Card(
                  elevation: 4,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                    child: Form(
                      key: controller.loginFormKey,
                      child: Column(
                        children: [
                          SizedBox(height: 30),
                          Text(
                            "Connectez-vous pour continuer",
                            style: TextStyle(
                              fontSize: 16,
                              color: MyAppColors.TextBlack,
                            ),
                          ),
                          SizedBox(height: 30),
                          CustomInputField(
                            controller: controller.emailOrPhoneController,
                            hintText: "Email ou Tel",
                            icon: Icons.person_2_outlined,
                            validator: controller.validateEmailOrPhone,
                            onChanged: (p0) => controller.validateForm(),
                          ),
                          const SizedBox(height: 20),
                          CustomInputField(
                            controller: controller.passwordController,
                            hintText: "PassWord",
                            icon: Icons.lock_clock_outlined,
                            isPassword: true,
                            validator: controller.validatePassword,
                            onChanged: (_) => controller.validateForm(),
                          ),
                          const SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            child: Obx(
                              () => ElevatedButton(
                                // Si le formulaire est invalide ou charge, onPressed est null (bouton grisé)
                                onPressed:
                                    (controller.isFormValid.value &&
                                        !controller.isLoading.value)
                                    ? () => controller.login()
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  // Optionnel : Forcer une couleur grise quand désactivé
                                  disabledBackgroundColor: MyAppColors.Primary.withValues(alpha: 0.5),
                                ),
                                child: controller.isLoading.value
                                    ? const CircularProgressIndicator()
                                    : const Text("Se connecter"),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Vous n’avez pas de compte ?",
                                style: TextStyle(
                                  color: MyAppColors.TextBlack,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(width: 10),
                              GestureDetector(
                                // onTap: () => Get.offAllNamed("/register"),
                                onTap: () => Get.offAllNamed("/register"),
                                child: const Text(
                                  "S\'inscrire",
                                  style: TextStyle(
                                    color: MyAppColors.Primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
