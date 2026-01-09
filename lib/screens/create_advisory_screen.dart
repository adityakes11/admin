import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import '../widgets/advisory_form.dart';
import '../widgets/pricing_preview.dart';

class CreateAdvisoryScreen extends StatelessWidget {
  const CreateAdvisoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Sidebar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Create Advisory",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Publish a new advisory tip for users to view and purchase.",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(flex: 3, child: AdvisoryForm()),
                        SizedBox(width: 20),
                        Expanded(flex: 2, child: PricingPreview()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
