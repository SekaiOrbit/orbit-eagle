import 'package:flutter/material.dart';

import '../models/connection.dart';
import '../theme/eagle_theme.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';

class NewConnectionInput {
  const NewConnectionInput({
    required this.name,
    required this.baseUrl,
    required this.token,
  });

  final String name;
  final String baseUrl;
  final String token;
}

class AddConnectionScreen extends StatefulWidget {
  const AddConnectionScreen({super.key});

  @override
  State<AddConnectionScreen> createState() => _AddConnectionScreenState();
}

class _AddConnectionScreenState extends State<AddConnectionScreen> {
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  final _tokenController = TextEditingController();

  String? _nameError;
  String? _urlError;

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameController.text.trim();
    final url = _urlController.text.trim();
    final token = _tokenController.text.trim();

    String? nameErr;
    String? urlErr;

    if (name.isEmpty) {
      nameErr = 'Enter a connection name.';
    }
    final uri = Uri.tryParse(url);
    if (url.isEmpty ||
        uri == null ||
        !(uri.scheme == 'http' || uri.scheme == 'https') ||
        uri.host.isEmpty) {
      urlErr = 'Enter a valid http:// or https:// base URL.';
    }

    if (nameErr != null || urlErr != null) {
      setState(() {
        _nameError = nameErr;
        _urlError = urlErr;
      });
      return;
    }

    Navigator.of(context).pop(
      NewConnectionInput(
        name: name,
        baseUrl: url.replaceAll(RegExp(r'/+$'), ''),
        token: token,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: t.background,
        foregroundColor: t.textPrimary,
        elevation: 0,
        title: Text('Add connection', style: textTheme.titleMedium),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(t.space16),
          children: [
            Container(
              padding: EdgeInsets.all(t.space16),
              decoration: BoxDecoration(
                color: t.surface,
                borderRadius: BorderRadius.circular(t.cardRadius),
                boxShadow: t.cardShadow,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    controller: _nameController,
                    label: 'Name',
                    hintText: 'My service',
                    errorText: _nameError,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: t.space16),
                  AppTextField(
                    controller: _urlController,
                    label: 'Base URL',
                    hintText: 'https://...',
                    errorText: _urlError,
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: t.space16),
                  AppTextField(
                    controller: _tokenController,
                    label: 'Token (optional)',
                    hintText: 'Stored encrypted on device',
                    obscureWithToggle: true,
                    textInputAction: TextInputAction.done,
                  ),
                ],
              ),
            ),
            SizedBox(height: t.space24),
            PrimaryButton(
              label: 'Save',
              icon: Icons.check_rounded,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}

ServiceConnection createConnectionFromInput(NewConnectionInput input) {
  return ServiceConnection(
    id: DateTime.now().microsecondsSinceEpoch.toString(),
    name: input.name,
    baseUrl: input.baseUrl,
  );
}
