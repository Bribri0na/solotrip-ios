import 'package:flutter/material.dart';

import '../data/profile_repository.dart';
import '../logic/format.dart';
import '../main.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onDone;
  const OnboardingScreen({super.key, required this.onDone});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final cityController = TextEditingController();
  final countryController = TextEditingController();

  Gender? gender;
  DateTimeRange? dates;
  bool isAdult = false; // 是否勾选了"我已满 18 岁"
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
    if (!formOk || gender == null || dates == null || !isAdult) {
      setState(
        () => error = !isAdult
            ? 'You need to be 18 or older to use Hippocamp.'
            : 'Please fill in everything above.',
      );
      return;
    }

    setState(() {
      saving = true;
      error = null;
    });
    try {
      await ProfileRepository().createMyProfile(
        name: nameController.text.trim(),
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
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Image.asset('assets/brand/logo.png', height: 56),
              ),

              const SizedBox(height: AppSpacing.sm),
              const Text('Welcome to Hippocamp', style: AppText.pageTitle),
              const SizedBox(height: AppSpacing.xs),
              const Text(
                'Tell us a little about you and your next trip.',
                style: AppText.bodySmall,
              ),
              const SizedBox(height: AppSpacing.xl),

              // 名字
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter your name'
                    : null,
              ),
              const SizedBox(height: AppSpacing.xl),

              // 性别
              const Text('I am', style: AppText.title),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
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
              const SizedBox(height: AppSpacing.xs),
              const Text(
                'This keeps women-only spaces safe and cannot be changed later.',
                style: AppText.bodySmall,
              ),
              const SizedBox(height: AppSpacing.xl),

              // 行程
              const Text('Where are you going next?', style: AppText.title),
              const SizedBox(height: AppSpacing.sm),
              TextFormField(
                controller: cityController,
                decoration: const InputDecoration(labelText: 'City'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter a city'
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: countryController,
                decoration: const InputDecoration(labelText: 'Country'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter a country'
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton.icon(
                onPressed: pickDates,
                icon: const Icon(Icons.calendar_today, size: 18),
                label: Text(
                  dates == null
                      ? 'Pick your dates'
                      : formatDateRange(dates!.start, dates!.end),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // 满 18 岁
              CheckboxListTile(
                value: isAdult,
                onChanged: (v) => setState(() => isAdult = v ?? false),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading, // 勾选框在左边
                title: const Text(
                  'I confirm that I am 18 or older',
                  style: AppText.body,
                ),
              ),

              if (error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  error!,
                  style: AppText.bodySmall.copyWith(color: Colors.red),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),

              FilledButton(
                onPressed: saving ? null : save,
                child: saving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Start exploring'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
