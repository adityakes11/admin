import 'package:flutter/material.dart';

class AdvisoryForm extends StatelessWidget {
  const AdvisoryForm({super.key});

  @override
  Widget build(BuildContext context) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title("Advisory Details"),
          const SizedBox(height: 16),
          _input("Company Name"),
          _input("Logo URL"),
          _rowInputs(["Term", "Expected Return %"]),
          _rowInputs(["Buy Min", "Buy Max"]),
          _rowInputs(["Target Price", "Horizon Min Days"]),
          const SizedBox(height: 12),
          _title("Why This Trade?"),
          const SizedBox(height: 8),
          TextField(
            maxLines: 4,
            decoration: _decoration("Reason for recommendation"),
          ),
        ],
      ),
    );
  }

  Widget _rowInputs(List<String> labels) {
    return Row(
      children: labels
          .map(
            (e) => Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _input(e),
          ),
        ),
      )
          .toList(),
    );
  }

  Widget _input(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        decoration: _decoration(label),
      ),
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF9FAFB),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _title(String text) {
    return Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
          ),
        ],
      ),
      child: child,
    );
  }
}
