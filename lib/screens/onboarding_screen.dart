import 'package:flutter/material.dart';
import '../data/profile_repository.dart';
import '../logic/format.dart';
import '../main.dart';
import '../models/profile.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onDone;   
  const OnboardingScreen({super.key, required this.onDone});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final formKey = GlobalKey<FormState>();   
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final cityController = TextEditingController();
  final countryController = TextEditingController();

  Gender? gender;         
  DateTimeRange? dates;   
  bool saving = false;
  String? error;

  @override
  void initState() {
    super.initState();

    final googleName = supabase.auth.currentUser?.userMetadata?['full_name'];
    if (googleName is String) nameController.text = googleName;
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    cityController.dispose();
    countryController.dispose();
    super.dispose();
  }


  Future<void> pickDates() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now,                                
      lastDate: DateTime(now.year + 2),               
    );
    if (picked != null) setState(() => dates = picked);
  }

  Future<void> save() async {

    final formOk = formKey.currentState!.validate();

    if (!formOk || gender == null || dates == null) {
      setState(() => error = 'Please fill in everything above.');
      return;
    }

    setState(() {
      saving = true;
      error = null;
    });
    try {
      await ProfileRepository().createMyProfile(
        name: nameController.text.trim(),
        age: int.parse(ageController.text.trim()),
        gender: gender!,
        tripCity: cityController.text.trim(),
        tripCountry: countryController.text.trim(),
        tripStart: dates!.start,
        tripEnd: dates!.end,
      );
      widget.onDone();   
    } catch (e) {
      debugPrint('Onboarding error: $e');
      setState(() => error = 'Could not save your profile. Please try again.');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Text('🦕', style: TextStyle(fontSize: 48)),
              const Text('Welcome to SoloMate',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('Tell us a little about you and your next trip.'),
              const SizedBox(height: 24),

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 12),

       
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,  
                decoration: const InputDecoration(labelText: 'Age', border: OutlineInputBorder()),
                validator: (v) {
                  final age = int.tryParse(v ?? '');
                  if (age == null) return 'Please enter your age';
                  if (age < 18) return 'You must be 18 or older';
                  return null;   
                },
              ),
              const SizedBox(height: 20),

              const Text('I am', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final g in Gender.values)
                    ChoiceChip(
                      label: Text(switch (g) {
                        Gender.woman => 'Woman',
                        Gender.man => 'Man',
                        Gender.nonbinary => 'Non-binary',
                      }),
                      selected: gender == g,
                      onSelected: (_) => setState(() => gender = g),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              const Text('This keeps women-only spaces safe and cannot be changed later.',
                  style: TextStyle(fontSize: 12)),
              const SizedBox(height: 24),

              const Text('Where are you going next?', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              TextFormField(
                controller: cityController,
                decoration: const InputDecoration(labelText: 'City', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter a city' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: countryController,
                decoration: const InputDecoration(labelText: 'Country', border: OutlineInputBorder()),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter a country' : null,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: pickDates,
                icon: const Icon(Icons.calendar_today),
                label: Text(dates == null ? 'Pick your dates' : formatDateRange(dates!.start, dates!.end)),
              ),

              if (error != null) ...[
                const SizedBox(height: 16),
                Text(error!, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 24),

            
              FilledButton(
                onPressed: saving ? null : save,
                child: saving
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Start exploring'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}