import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forui/forui.dart';
import '../crypto/crypto_engine.dart';

class Base64Page extends StatefulWidget {
  const Base64Page({super.key});

  @override
  State<Base64Page> createState() => _Base64PageState();
}

class _Base64PageState extends State<Base64Page> {
  String _input = '';
  String _encoded = '';
  String _decoded = '';
  bool _urlSafe = false;

  void _encode() {
    if (_input.isEmpty) return;
    setState(() {
      _encoded = _urlSafe
          ? CryptoEngine.base64UrlEncode(_input)
          : CryptoEngine.base64Encode(_input);
      _decoded = '';
    });
  }

  void _decode() {
    if (_encoded.isEmpty) return;
    setState(() {
      _decoded = CryptoEngine.base64Decode(_encoded);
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
          FHeader(title: Text('Base64 Encode / Decode')),
          const SizedBox(height: 4),
          Text(
            'Convert text to Base64 and back',
            style: theme.typography.sm.copyWith(color: colors.mutedForeground),
          ),
          const SizedBox(height: 24),

          // Options
          Row(
            children: [
              FSwitch(
                value: _urlSafe,
                onChange: (val) => setState(() => _urlSafe = val),
              ),
              const SizedBox(width: 10),
              Text(
                'URL-safe Base64',
                style: theme.typography.sm.copyWith(color: colors.mutedForeground),
              ),
              const SizedBox(width: 8),
              FTooltip(
                tipBuilder: (context, style, _) => Text(
                  'Uses - and _ instead of + and /',
                  style: style,
                ),
                child: Icon(Icons.info_outline_rounded,
                    size: 16, color: colors.mutedForeground),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Input
              Expanded(
                child: FCard.raw(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Plain Text',
                              style: theme.typography.sm.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colors.foreground,
                              )),
                            const Spacer(),
                            FBadge(label: Text('UTF-8')),
                          ],
                        ),
                        const SizedBox(height: 12),
                        FTextField(
                          hint: 'Text to encode...',
                          maxLines: 6,
                          onChange: (val) => _input = val,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FButton(
                            onPress: _encode,
                            prefix: Icon(Icons.arrow_forward_rounded),
                            child: Text('Encode'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),

              // Output
              Expanded(
                child: FCard.raw(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Base64 Output',
                              style: theme.typography.sm.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colors.foreground,
                              )),
                            const Spacer(),
                            if (_encoded.isNotEmpty)
                              FBadge(
                                label: Text('${_encoded.length} chars'),
                                variant: FBadgeVariant.secondary,
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          constraints: const BoxConstraints(minHeight: 144),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colors.secondary,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: colors.border),
                          ),
                          child: SelectableText(
                            _encoded.isEmpty ? '(output appears here)' : _encoded,
                            style: theme.typography.sm.copyWith(
                              fontFamily: 'monospace',
                              color: _encoded.isEmpty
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
                                onPress: _encoded.isNotEmpty ? _decode : null,
                                prefix: Icon(Icons.arrow_back_rounded),
                                child: Text('Decode'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            FButton.icon(
                              variant: FButtonVariant.outline,
                              onPress: _encoded.isNotEmpty
                                  ? () => Clipboard.setData(
                                      ClipboardData(text: _encoded))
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

          if (_decoded.isNotEmpty) ...[
            const SizedBox(height: 20),
            FAlert(
              icon: Icon(Icons.check_circle_rounded),
              title: Text('Decoded Result'),
              subtitle: Text(_decoded),
            ),
          ],
        ],
      ),
    );
  }
}
