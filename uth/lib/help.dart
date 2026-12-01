import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class HelpText extends StatefulWidget {
  const HelpText({super.key});

  @override
  State<HelpText> createState() => _HelpTextState();
}

class _HelpTextState extends State<HelpText> {
  late final Future<String> _helpText = rootBundle.loadString(
    'assets/help.md',
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Help')),
    body: FutureBuilder<String>(
      future: _helpText,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: Text('Loading Help content...'));
        }
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('Unable to load Help content: ${snapshot.error}'),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: Text('About content is unavailable.'));
        }
        return Markdown(
          data: snapshot.data!,
          padding: const EdgeInsets.all(24),
        );
      },
    ),
  );
}