import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/core/utils/input_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 60),
              Container(
                height: 150,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/registe.png'),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: const Text.rich(
                  TextSpan(
                    text: "Rejoignez-nous et faites entendre votre voix !",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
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
                      key: controller.registerFormKey,
                      child: Column(
                        children: [
                          SizedBox(height: 30),
                          Text(
                            "Créez votre compte pour continuer",
                            style: TextStyle(
                              fontSize: 16,
                              color: MyAppColors.TextBlack,
                            ),
                          ),
                          SizedBox(height: 30),
                          CustomInputField(
                            controller: controller.ninaController,
                            hintText: "N° Nina",
                            icon: Icons.ice_skating_outlined,
                            validator: controller.validateNINA,
                            onChanged: (p0) => controller.validateForm(),
                          ),
                          const SizedBox(height: 20),
                          CustomInputField(
                            controller: controller.emailController,
                            hintText: "Email ou Tel *",
                            icon: Icons.person_2_outlined,
                            validator: controller.validateEmailOrPhone,
                            onChanged: (p0) => controller.validateForm(),
                          ),
                          const SizedBox(height: 20),
                          CustomInputField(
                            controller: controller.passwordController,
                            hintText: "PassWord *",
                            icon: Icons.lock_clock_outlined,
                            isPassword: true,
                            validator: controller.validatePassword,
                            onChanged: (p0) => controller.validateForm(),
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
                                    ? () => controller.register()
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  // Optionnel : Forcer une couleur grise quand désactivé
                                  disabledBackgroundColor: Colors.grey.shade300,
                                ),
                                child: controller.isLoading.value
                                    ? const CircularProgressIndicator()
                                    : const Text("S'inscrire"),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Text.rich(
                            TextSpan(
                              text: "Vous avez déjà un compte ? ",
                              style: TextStyle(
                                color: MyAppColors.TextBlack,
                                fontSize: 15,
                              ),
                              children: [
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () => Get.offAllNamed("/login"),
                                    child: const Text(
                                      "Se connecter",
                                      style: TextStyle(
                                        color: MyAppColors.Primary,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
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
