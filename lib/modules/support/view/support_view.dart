import 'package:civic_voice/modules/support/controller/support_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SupportView extends GetView<SupportController> {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contacter le support")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Comment pouvons-nous vous aider ?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Signalez un problème ou posez-nous vos questions sur les consultations en cours.",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // Champ Email
              TextFormField(
                controller: controller.emailController,
                decoration: const InputDecoration(
                  labelText: "Votre email",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) => GetUtils.isEmail(value!)
                    ? null
                    : "Veuillez entrer un email valide",
              ),
              const SizedBox(height: 20),

              // Champ Objet
              TextFormField(
                controller: controller.subjectController,
                decoration: const InputDecoration(
                  labelText: "Objet",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.subject),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Veuillez préciser l'objet" : null,
              ),
              const SizedBox(height: 20),

              // Champ Message
              TextFormField(
                controller: controller.messageController,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: "Votre message",
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) =>
                    value!.length < 10 ? "Message trop court" : null,
              ),
              const SizedBox(height: 30),

              // Bouton d'envoi
              SizedBox(
                width: double.infinity,
                height: 55,
                child: Obx(
                  () => ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A4789),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.sendMessage(),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "Envoyer le message",
                            style: TextStyle(color: Colors.white, fontSize: 16),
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
