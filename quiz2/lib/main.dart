import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProfileApp',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.indigo,
      ),
      home: const ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController =
  TextEditingController(text: 'Abdullah Ahmed');
  final _formKey = GlobalKey<FormState>();
  String _email = 'abdullahahmed@gmail.com';
  String? _validationMessage;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveName() {
    final currentName = _nameController.text.trim();
    if (currentName.isEmpty) {
      setState(() {
        _validationMessage = 'Username cannot be empty';
      });
      return;
    }
    setState(() {
      _validationMessage = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Name saved as "$currentName"')),
    );
  }

  void _clearName() {
    setState(() {
      _nameController.text = '';
      _validationMessage = 'Username cannot be empty';
    });
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final isPortrait = orientation == Orientation.portrait;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Screen'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    // Profile Image from assets
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage:
                      AssetImage('assets/images/profileimage.jpg'),
                    ),
                    const SizedBox(height: 12),

                    // RichText showing name + email
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyLarge,
                        children: [
                          TextSpan(
                            text: _nameController.text,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                          const TextSpan(text: '\n'),
                          TextSpan(
                            text: _email,
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Row with Save and Clear buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: _saveName,
                          child: const Text('Save'),
                        ),
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: _clearName,
                          child: const Text('Clear'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Container with description
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Hello! I am a Flutter developer learning basic widgets and layouts. '
                            'This profile demonstrates using Image.asset, RichText, buttons, Container, TextField, and detecting screen orientation.',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // TextField with validation
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'Username',
                        hintText: 'Enter your name',
                        border: const OutlineInputBorder(),
                        errorText: _validationMessage,
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.check),
                          onPressed: _saveName,
                        ),
                      ),
                      onChanged: (val) {
                        setState(() {
                          if (val.trim().isEmpty) {
                            _validationMessage = 'Username cannot be empty';
                          } else {
                            _validationMessage = null;
                          }
                        });
                      },
                    ),
                  ],
                ),

                // Bottom section showing orientation
                Column(
                  children: [
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        'Orientation: ${isPortrait ? "Portrait" : "Landscape"}',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
