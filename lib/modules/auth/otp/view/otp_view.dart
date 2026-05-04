import 'package:civic_voice/core/utils/app_color.dart';
import 'package:civic_voice/core/utils/otp_form.dart';
import 'package:civic_voice/modules/auth/otp/controller/otp_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class OtpView extends GetView<OtpController> {
  const OtpView({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => {FocusScope.of(context).unfocus()},
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Text.rich(
                    TextSpan(
                      text: "Verifier votre Téléphone",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text.rich(
                    TextSpan(
                      text: "Entrez le code de vérification envoyé à ",
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                      children: [
                        TextSpan(
                          text: "votre email",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (index) {
                      return Flexible(
                        child: OtpInputField(
                          controller: controller.otpControllers[index],
                          focusNode: controller.otpFocusNodes[index],
                          onChanged: (value) {
                            if (value.isNotEmpty && index < 4) {
                              // Index s'arrête à 4 pour 5 cases
                              controller.otpFocusNodes[index + 1]
                                  .requestFocus();
                            } else if (value.isEmpty && index > 0) {
                              controller.otpFocusNodes[index - 1]
                                  .requestFocus();
                            }
                            // Auto-validation si le dernier chiffre est saisi
                            if (index == 3 && value.isNotEmpty) {
                              controller.verifyOtp();
                            }
                          },
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 20),
                  Obx(
                    () => Text.rich(
                      TextSpan(
                        text: "Le code expire dans : ",
                        style: const TextStyle(fontSize: 16),
                        children: [
                          TextSpan(
                            // Accède à la variable du timer dans ton contrôleur
                            text: "${controller.start.value}s",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => controller.verifyOtp(),
                      child: Text(
                        "Verifier",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => controller.resendOtp(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyAppColors.TextBlack,
                      ),
                      child: Text(
                        "Renvoyer le code",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
