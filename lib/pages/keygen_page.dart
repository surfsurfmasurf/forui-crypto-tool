import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forui/forui.dart';
import '../crypto/crypto_engine.dart';

class KeygenPage extends StatefulWidget {
  const KeygenPage({super.key});

  @override
  State<KeygenPage> createState() => _KeygenPageState();
}

class _KeygenPageState extends State<KeygenPage> {
  int _byteSize = 32;
  String _format = 'Hex';
  final List<_GeneratedKey> _history = [];

  void _generate() {
    final key = _format == 'Hex'
        ? CryptoEngine.generateHexKey(_byteSize)
        : CryptoEngine.generateBase64Key(_byteSize);

    setState(() {
      _history.insert(0, _GeneratedKey(
        key: key,
        format: _format,
        bytes: _byteSize,
        time: DateTime.now(),
      ));
      if (_history.length > 10) _history.removeLast();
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
          FHeader(title: Text('Key Generator')),
          const SizedBox(height: 4),
          Text(
            'Generate cryptographically secure random keys',
            style: theme.typography.sm.copyWith(color: colors.mutedForeground),
          ),
          const SizedBox(height: 24),

          // Configuration card
          FCard.raw(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Configuration',
                    style: theme.typography.sm.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.foreground,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Byte size selector
                  Text(
                    'Key Size',
                    style: theme.typography.xs.copyWith(
                      color: colors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [16, 24, 32, 64].map((size) {
                      final isSelected = _byteSize == size;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FButton(
                          variant: isSelected
                              ? FButtonVariant.primary
                              : FButtonVariant.outline,
                          size: FButtonSize.sm,
                          onPress: () => setState(() => _byteSize = size),
                          child: Text('$size bytes (${size * 8} bits)'),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Format selector
                  Text(
                    'Output Format',
                    style: theme.typography.xs.copyWith(
                      color: colors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: ['Hex', 'Base64'].map((fmt) {
                      final isSelected = _format == fmt;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FButton(
                          variant: isSelected
                              ? FButtonVariant.primary
                              : FButtonVariant.outline,
                          size: FButtonSize.sm,
                          onPress: () => setState(() => _format = fmt),
                          child: Text(fmt),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  FButton(
                    onPress: _generate,
                    prefix: Icon(Icons.casino_rounded),
                    child: Text('Generate Key'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // History
          if (_history.isNotEmpty) ...[
            Text(
              'Generated Keys',
              style: theme.typography.sm.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.foreground,
              ),
            ),
            const SizedBox(height: 12),

            ..._history.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: FCard.raw(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          FBadge(label: Text(item.format)),
                          const SizedBox(width: 8),
                          FBadge(
                            label: Text('${item.bytes * 8} bits'),
                            variant: FBadgeVariant.secondary,
                          ),
                          const Spacer(),
                          Text(
                            '${item.time.hour}:${item.time.minute.toString().padLeft(2, '0')}:${item.time.second.toString().padLeft(2, '0')}',
                            style: theme.typography.xs.copyWith(
                              color: colors.mutedForeground,
                            ),
                          ),
                          const SizedBox(width: 12),
                          FButton.icon(
                            variant: FButtonVariant.ghost,
                            size: FButtonSize.sm,
                            onPress: () => Clipboard.setData(
                              ClipboardData(text: item.key),
                            ),
                            child: Icon(Icons.copy_rounded),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colors.secondary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: SelectableText(
                          item.key,
                          style: theme.typography.xs.copyWith(
                            fontFamily: 'monospace',
                            color: colors.foreground,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )),
          ],
        ],
      ),
    );
  }
}

class _GeneratedKey {
  final String key;
  final String format;
  final int bytes;
  final DateTime time;
  _GeneratedKey({
    required this.key,
    required this.format,
    required this.bytes,
    required this.time,
  });
}
