import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final emailCtl = TextEditingController(text: 'eve.holt@reqres.in');
    final passCtl  = TextEditingController(text: 'cityslicka');

    // ✅ Make sure AuthController has the default values too
    controller.email.value = emailCtl.text.trim();
    controller.password.value = passCtl.text.trim();

    return Scaffold(
      appBar: AppBar(title: Text('login'.tr,textAlign: TextAlign.center,)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailCtl,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.username, AutofillHints.email],
                decoration: InputDecoration(
                  labelText: 'email'.tr,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (v) => controller.email.value = v.trim(),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: passCtl,
                obscureText: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                onSubmitted: (_) => controller.login(),
                decoration: InputDecoration(
                  labelText: 'password'.tr,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (v) => controller.password.value = v,
              ),
              const SizedBox(height: 20),
              Obx(() => SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: controller.isLoading.value ? null : controller.login,
                      child: controller.isLoading.value
                          ? const SizedBox(
                              width: 20, height: 20, child: CircularProgressIndicator())
                          : Text('sign_in'.tr),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
