import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../../../app_router.dart';
import '../../../core/storage/secure_token_storage.dart';
import '../navigation_args.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: const Text('О приложении'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Учебное приложение про упражнения использует Cubit, GoRouter и DI через GetIt.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          const Text(
            '- Логика поиска, фильтров и избранного вынесена в ExercisesCubit.\n'
            '- В списке доступны фильтры по тексту, сложности, оборудованию и мышечным группам.\n'
            '- В main.dart регистрируются зависимости и строится дерево маршрутов.',
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.goNamed(
                ExercisesRoute.gallery.name,
                extra: const GalleryArgs(hideBack: true),
              );
            },
            icon: const Icon(Icons.open_in_new),
            label: const Text('Открыть галерею иллюстраций'),
          ),
          const SizedBox(height: 8),
          const Text(
            'Навигация использует goNamed(...) с передачей параметров через extra.',
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 24),
          const _SecureTokenCard(),
        ],
      ),
    );
  }
}

class _SecureTokenCard extends StatefulWidget {
  const _SecureTokenCard();

  @override
  State<_SecureTokenCard> createState() => _SecureTokenCardState();
}

class _SecureTokenCardState extends State<_SecureTokenCard> {
  final _controller = TextEditingController();
  final _storage = GetIt.I<SecureTokenStorage>();
  String? _storedToken;
  bool _busy = true;

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadToken() async {
    setState(() {
      _busy = true;
    });
    final token = await _storage.readToken();
    if (!mounted) return;
    setState(() {
      _storedToken = token;
      _busy = false;
    });
  }

  Future<void> _saveToken() async {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    setState(() => _busy = true);
    await _storage.saveToken(value);
    _controller.clear();
    await _loadToken();
  }

  Future<void> _clearToken() async {
    setState(() => _busy = true);
    await _storage.clearToken();
    await _loadToken();
  }

  String get _maskedToken {
    final value = _storedToken;
    if (value == null || value.isEmpty) return 'не сохранен';
    if (value.length <= 4) {
      return List.filled(value.length, '•').join();
    }
    final visible = value.substring(value.length - 4);
    return '••••••$visible';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Безопасное хранилище', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            const Text(
              'Токен сохраняется через Flutter Secure Storage, на Android данные шифруются в EncryptedSharedPreferences.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            if (_busy)
              const LinearProgressIndicator(minHeight: 6)
            else
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Текущий токен'),
                subtitle: Text(_maskedToken),
              ),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Новый токен',
                helperText: 'Будет сохранен в защищенном хранилище',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _busy ? null : _saveToken,
                  icon: const Icon(Icons.lock_outline),
                  label: const Text('Сохранить'),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _clearToken,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Очистить'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
