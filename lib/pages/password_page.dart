import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forui/forui.dart';
import '../crypto/crypto_engine.dart';

class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  int _length = 16;
  bool _uppercase = true;
  bool _lowercase = true;
  bool _digits = true;
  bool _symbols = true;
  String _password = '';
  double _strength = 0;

  void _generate() {
    final pw = CryptoEngine.generatePassword(
      length: _length,
      uppercase: _uppercase,
      lowercase: _lowercase,
      digits: _digits,
      symbols: _symbols,
    );
    setState(() {
      _password = pw;
      _strength = CryptoEngine.passwordStrength(pw);
    });
  }

  Color _strengthColor() {
    if (_strength < 0.3) return Colors.red;
    if (_strength < 0.6) return Colors.orange;
    if (_strength < 0.8) return Colors.yellow.shade700;
    return Colors.green;
  }

  String _strengthLabel() {
    if (_strength < 0.3) return 'Weak';
    if (_strength < 0.6) return 'Fair';
    if (_strength < 0.8) return 'Good';
    return 'Strong';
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
          FHeader(title: Text('Password Generator')),
          const SizedBox(height: 4),
          Text(
            'Create strong, random passwords with custom rules',
            style: theme.typography.sm.copyWith(color: colors.mutedForeground),
          ),
          const SizedBox(height: 24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Settings
              Expanded(
                child: FCard.raw(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Settings',
                          style: theme.typography.sm.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.foreground,
                          )),
                        const SizedBox(height: 20),

                        // Length
                        Row(
                          children: [
                            Text('Length: ',
                              style: theme.typography.sm.copyWith(
                                color: colors.mutedForeground,
                              )),
                            Text('$_length',
                              style: theme.typography.base.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.foreground,
                              )),
                          ],
                        ),
                        const SizedBox(height: 8),
                        FSlider(
                          value: _length.toDouble(),
                          min: 4,
                          max: 64,
                          onChange: (val) =>
                              setState(() => _length = val.round()),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('4', style: theme.typography.xs.copyWith(
                                color: colors.mutedForeground)),
                            Text('64', style: theme.typography.xs.copyWith(
                                color: colors.mutedForeground)),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Character toggles
                        Text('Character Types',
                          style: theme.typography.xs.copyWith(
                            color: colors.mutedForeground,
                          )),
                        const SizedBox(height: 12),

                        _ToggleRow(
                          theme: theme,
                          colors: colors,
                          label: 'Uppercase (A-Z)',
                          value: _uppercase,
                          onChanged: (v) => setState(() => _uppercase = v),
                        ),
                        _ToggleRow(
                          theme: theme,
                          colors: colors,
                          label: 'Lowercase (a-z)',
                          value: _lowercase,
                          onChanged: (v) => setState(() => _lowercase = v),
                        ),
                        _ToggleRow(
                          theme: theme,
                          colors: colors,
                          label: 'Digits (0-9)',
                          value: _digits,
                          onChanged: (v) => setState(() => _digits = v),
                        ),
                        _ToggleRow(
                          theme: theme,
                          colors: colors,
                          label: 'Symbols (!@#\$%)',
                          value: _symbols,
                          onChanged: (v) => setState(() => _symbols = v),
                        ),

                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FButton(
                            onPress: _generate,
                            prefix: Icon(Icons.refresh_rounded),
                            child: Text('Generate Password'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),

              // Result
              Expanded(
                child: Column(
                  children: [
                    FCard.raw(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('Generated Password',
                                  style: theme.typography.sm.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: colors.foreground,
                                  )),
                                const Spacer(),
                                if (_password.isNotEmpty)
                                  FButton.icon(
                                    variant: FButtonVariant.ghost,
                                    size: FButtonSize.sm,
                                    onPress: () => Clipboard.setData(
                                      ClipboardData(text: _password),
                                    ),
                                    child: Icon(Icons.copy_rounded),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: colors.secondary,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: colors.border),
                              ),
                              child: SelectableText(
                                _password.isEmpty
                                    ? 'Click generate to create a password'
                                    : _password,
                                style: TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: _password.length > 40 ? 14 : 18,
                                  fontWeight: FontWeight.w600,
                                  color: _password.isEmpty
                                      ? colors.mutedForeground
                                      : colors.foreground,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),

                            if (_password.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              FDivider(),
                              const SizedBox(height: 16),

                              // Strength meter
                              Row(
                                children: [
                                  Text('Strength',
                                    style: theme.typography.xs.copyWith(
                                      color: colors.mutedForeground,
                                    )),
                                  const Spacer(),
                                  FBadge(label: Text(_strengthLabel())),
                                ],
                              ),
                              const SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: _strength,
                                  minHeight: 8,
                                  backgroundColor: colors.secondary,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    _strengthColor(),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Stats
                              Row(
                                children: [
                                  _StatChip(
                                    theme: theme,
                                    colors: colors,
                                    label: 'Length',
                                    value: '${_password.length}',
                                  ),
                                  const SizedBox(width: 8),
                                  _StatChip(
                                    theme: theme,
                                    colors: colors,
                                    label: 'Entropy',
                                    value: '~${(_password.length * 6.5).round()} bits',
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final FThemeData theme;
  final FColors colors;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.theme,
    required this.colors,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          FCheckbox(
            value: value,
            onChange: onChanged,
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: theme.typography.sm.copyWith(
              color: colors.foreground,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final FThemeData theme;
  final FColors colors;
  final String label;
  final String value;

  const _StatChip({
    required this.theme,
    required this.colors,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.secondary,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
            style: theme.typography.xs.copyWith(
              color: colors.mutedForeground,
            )),
          const SizedBox(width: 6),
          Text(value,
            style: theme.typography.xs.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.foreground,
            )),
        ],
      ),
    );
  }
}
