import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forui/forui.dart';
import '../crypto/crypto_engine.dart';

class EncryptPage extends StatefulWidget {
  const EncryptPage({super.key});

  @override
  State<EncryptPage> createState() => _EncryptPageState();
}

class _EncryptPageState extends State<EncryptPage> {
  String _plaintext = '';
  String _key = '';
  String _ciphertext = '';
  String _decrypted = '';
  String? _error;

  void _encrypt() {
    if (_plaintext.isEmpty || _key.isEmpty) {
      setState(() => _error = 'Both plaintext and key are required');
      return;
    }
    setState(() {
      _error = null;
      _ciphertext = CryptoEngine.xorEncrypt(_plaintext, _key);
      _decrypted = '';
    });
  }

  void _decrypt() {
    if (_ciphertext.isEmpty || _key.isEmpty) {
      setState(() => _error = 'Both ciphertext and key are required');
      return;
    }
    setState(() {
      _error = null;
      _decrypted = CryptoEngine.xorDecrypt(_ciphertext, _key);
    });
  }

  void _generateKey() {
    setState(() {
      _key = CryptoEngine.generateHexKey(16);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = theme.colors;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FHeader(title: Text('Encrypt / Decrypt')),
          const SizedBox(height: 4),
          Text(
            'XOR symmetric encryption with custom key',
            style: theme.typography.sm.copyWith(color: colors.mutedForeground),
          ),
          const SizedBox(height: 24),

          // Error alert
          if (_error != null) ...[
            FAlert(
              variant: FAlertVariant.destructive,
              icon: Icon(Icons.error_outline_rounded),
              title: Text('Error'),
              subtitle: Text(_error!),
            ),
            const SizedBox(height: 16),
          ],

          // Key card
          FCard.raw(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.key_rounded, size: 18, color: colors.foreground),
                      const SizedBox(width: 8),
                      Text(
                        'Encryption Key',
                        style: theme.typography.sm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.foreground,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FTextField(
                          hint: 'Enter or generate a key...',
                          initialValue: _key,
                          onChange: (val) => _key = val,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FButton(
                        variant: FButtonVariant.secondary,
                        onPress: _generateKey,
                        prefix: Icon(Icons.auto_fix_high_rounded),
                        child: Text('Generate'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Encrypt / Decrypt side by side
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Plaintext side
              Expanded(
                child: FCard.raw(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Plaintext',
                              style: theme.typography.sm.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colors.foreground,
                              ),
                            ),
                            const Spacer(),
                            FBadge(label: Text('Input')),
                          ],
                        ),
                        const SizedBox(height: 12),
                        FTextField(
                          hint: 'Enter text to encrypt...',
                          maxLines: 5,
                          onChange: (val) => _plaintext = val,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FButton(
                            onPress: _encrypt,
                            prefix: Icon(Icons.lock_rounded),
                            child: Text('Encrypt'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),

              // Ciphertext side
              Expanded(
                child: FCard.raw(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Ciphertext',
                              style: theme.typography.sm.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colors.foreground,
                              ),
                            ),
                            const Spacer(),
                            FBadge(
                              label: Text('Base64'),
                              variant: FBadgeVariant.secondary,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          constraints: const BoxConstraints(minHeight: 120),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colors.secondary,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: colors.border),
                          ),
                          child: SelectableText(
                            _ciphertext.isEmpty
                                ? '(encrypted output appears here)'
                                : _ciphertext,
                            style: theme.typography.sm.copyWith(
                              fontFamily: 'monospace',
                              color: _ciphertext.isEmpty
                                  ? colors.mutedForeground
                                  : colors.foreground,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: FButton(
                                variant: FButtonVariant.secondary,
                                onPress: _ciphertext.isNotEmpty ? _decrypt : null,
                                prefix: Icon(Icons.lock_open_rounded),
                                child: Text('Decrypt'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            FButton.icon(
                              variant: FButtonVariant.outline,
                              onPress: _ciphertext.isNotEmpty
                                  ? () => Clipboard.setData(
                                      ClipboardData(text: _ciphertext))
                                  : null,
                              child: Icon(Icons.copy_rounded),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Decrypted result
          if (_decrypted.isNotEmpty) ...[
            const SizedBox(height: 20),
            FAlert(
              icon: Icon(Icons.check_circle_rounded),
              title: Text('Decrypted Result'),
              subtitle: Text(_decrypted),
            ),
          ],
        ],
      ),
    );
  }
}
