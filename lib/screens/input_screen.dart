import 'package:assignment/services/ai_logic_service.dart';
import 'package:flutter/material.dart';
import '../services/image_generation_service.dart';
import 'result_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key, required this.title});
  final String title;

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  // Controllers for the required parameters [cite: 14]
  final TextEditingController durationController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();
  final TextEditingController participantController = TextEditingController();
  final TextEditingController destinationController = TextEditingController();
  
  String selectedTravelType = 'Mid-Range'; // Default for Task 1 [cite: 19]
  final List<String> travelTypes = ['Budget', 'Mid-Range', 'Luxury'];

// inside input_screen.dart
void processTravelPlan() async {
  FocusScope.of(context).unfocus();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(
      child: CircularProgressIndicator(color: Colors.blueAccent),
    ),
  );

  try {
    // 👉 先转换 input
    final days = double.parse(durationController.text);
    final budget = double.parse(budgetController.text);
    final people = int.parse(participantController.text);
    final destination = destinationController.text;
    final type = selectedTravelType;

    // ✅ 正确调用 API
    final imageBytes = await ApiService.generateImage(
      destination,
      days,
      budget,
      people,
      type,
    );

    // ✅ 创建 AIService instance（不是 static）
    final aiService = AIService();

    final aiResponse = await aiService.generateTravelPlan(
      destination,
      days,
      budget,
      people,
      type,
    );

    // 👉 拼 suggestion（因为你原本没有 suggestion key）
    String suggestion = """
📍 Itinerary:
${aiResponse['itinerary']}

🍜 Food:
${aiResponse['food']}

💰 Budget:
${aiResponse['budget']}
""";

    if (mounted) {
      Navigator.pop(context);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            image: imageBytes,
            suggestion: suggestion,
          ),
        ),
      );
    }
  } catch (e) {
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.blueAccent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildTextField(durationController, 'Trip Duration (days)', Icons.calendar_today, true),
            const SizedBox(height: 16),
            _buildTextField(budgetController, 'Travel Budget (RM)', Icons.money, true),
            const SizedBox(height: 16),
            _buildTextField(participantController, 'Number of Participants', Icons.group, true),
            const SizedBox(height: 16),
            _buildTextField(destinationController, 'Destination of Choice', Icons.map, false),
            const SizedBox(height: 16),
            DropdownButtonFormField(
              initialValue: selectedTravelType,
              decoration: const InputDecoration(labelText: 'Type of Travel', border: OutlineInputBorder()),
              items: travelTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
              onChanged: (value) => setState(() => selectedTravelType = value as String),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: processTravelPlan,
                child: const Text('GENERATE TRAVEL PLAN'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, bool isNumber) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), border: const OutlineInputBorder()),
    );
  }
}