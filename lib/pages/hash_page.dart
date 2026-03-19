import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forui/forui.dart';
import '../crypto/crypto_engine.dart';

class HashPage extends StatefulWidget {
  const HashPage({super.key});

  @override
  State<HashPage> createState() => _HashPageState();
}

class _HashPageState extends State<HashPage> {
  String _algorithm = 'SHA-256';
  String _input = '';
  String _result = '';
  String _hmacKey = '';
  String _hmacResult = '';
  bool _showHMAC = false;

  static const _algorithms = ['MD5', 'SHA-1', 'SHA-256', 'SHA-384', 'SHA-512'];

  void _compute() {
    if (_input.isEmpty) return;
    setState(() {
      _result = CryptoEngine.computeHash(_algorithm, _input);
      if (_showHMAC && _hmacKey.isNotEmpty) {
        _hmacResult = CryptoEngine.computeHMAC(_algorithm, _input, _hmacKey);
      }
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
          FHeader(title: Text('Hash Functions')),
          const SizedBox(height: 4),
          Text(
            'Compute cryptographic hash digests from text input',
            style: theme.typography.sm.copyWith(color: colors.mutedForeground),
          ),
          const SizedBox(height: 24),

          // Algorithm selector as tabs
          FTabs(
            children: _algorithms.map((algo) {
              return FTabEntry(
                label: Text(algo),
                child: const SizedBox.shrink(),
              );
            }).toList(),
            onPress: (index) {
              setState(() => _algorithm = _algorithms[index]);
            },
          ),
          const SizedBox(height: 20),

          // Input card
          FCard.raw(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Input',
                    style: theme.typography.sm.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.foreground,
                    ),
                  ),
                  const SizedBox(height: 12),
                  FTextField(
                    hint: 'Enter text to hash...',
                    maxLines: 3,
                    onChange: (val) => _input = val,
                  ),
                  const SizedBox(height: 16),

                  // HMAC toggle
                  Row(
                    children: [
                      FSwitch(
                        value: _showHMAC,
                        onChange: (val) => setState(() => _showHMAC = val),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Enable HMAC',
                        style: theme.typography.sm.copyWith(
                          color: colors.mutedForeground,
                        ),
                      ),
                    ],
                  ),

                  if (_showHMAC) ...[
                    const SizedBox(height: 12),
                    FTextField(
                      hint: 'HMAC secret key...',
                      onChange: (val) => _hmacKey = val,
                    ),
                  ],

                  const SizedBox(height: 16),
                  FButton(
                    onPress: _compute,
                    prefix: Icon(Icons.calculate_rounded),
                    child: Text('Compute $_algorithm Hash'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Result card
          if (_result.isNotEmpty)
            FCard.raw(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Result',
                          style: theme.typography.sm.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.foreground,
                          ),
                        ),
                        const SizedBox(width: 8),
                        FBadge(label: Text('$_algorithm')),
                        const SizedBox(width: 8),
                        FBadge(
                          label: Text('${_result.length * 4} bits'),
                          variant: FBadgeVariant.secondary,
                        ),
                        const Spacer(),
                        FButton.icon(
                          variant: FButtonVariant.outline,
                          size: FButtonSize.sm,
                          onPress: () {
                            Clipboard.setData(ClipboardData(text: _result));
                          },
                          child: Icon(Icons.copy_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Hash output box
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: colors.secondary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SelectableText(
                        _result,
                        style: theme.typography.sm.copyWith(
                          fontFamily: 'monospace',
                          color: colors.foreground,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    if (_showHMAC && _hmacResult.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      FDivider(),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Text(
                            'HMAC Result',
                            style: theme.typography.sm.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colors.foreground,
                            ),
                          ),
                          const SizedBox(width: 8),
                          FBadge(
                            label: Text('HMAC-$_algorithm'),
                            variant: FBadgeVariant.destructive,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colors.secondary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SelectableText(
                          _hmacResult,
                          style: theme.typography.sm.copyWith(
                            fontFamily: 'monospace',
                            color: colors.foreground,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
