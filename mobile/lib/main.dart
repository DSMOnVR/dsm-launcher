import 'package:material_ui/material_ui.dart';

void main() => runApp(const DsmRemoteApp());

class DsmRemoteApp extends StatelessWidget {
  const DsmRemoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DSM Remote',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C5CFF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const ConnectPage(),
    );
  }
}

class ConnectPage extends StatefulWidget {
  const ConnectPage({super.key});

  @override
  State<ConnectPage> createState() => _ConnectPageState();
}

class _ConnectPageState extends State<ConnectPage> {
  final _hostController = TextEditingController();
  String _message = 'Install Tailscale and sign in to the same tailnet on both devices.';
  bool _busy = false;

  @override
  void dispose() {
    _hostController.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    final host = _hostController.text.trim();
    if (host.isEmpty) {
      setState(() => _message = 'Enter the PC Tailscale IP or MagicDNS name.');
      return;
    }
    setState(() {
      _busy = true;
      _message = 'Connection protocol is being implemented.';
    });
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DSM Remote')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.devices_rounded, size: 64),
                  const SizedBox(height: 20),
                  Text('Connect to a PC',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  const Text('Use its Tailscale IP address or MagicDNS name.'),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _hostController,
                    decoration: const InputDecoration(
                      labelText: 'Tailscale IP or hostname',
                      hintText: '100.x.y.z or my-pc.tailnet.ts.net',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.go,
                    onSubmitted: (_) => _connect(),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _busy ? null : _connect,
                    icon: const Icon(Icons.link),
                    label: Text(_busy ? 'Please wait…' : 'Connect'),
                  ),
                  const SizedBox(height: 16),
                  Text(_message,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 28),
                  const Divider(),
                  const SizedBox(height: 12),
                  const Text('Planned controls',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _KeyChip('Ctrl'),
                      _KeyChip('Alt'),
                      _KeyChip('Shift'),
                      _KeyChip('Win'),
                      _KeyChip('Esc'),
                      _KeyChip('Tab'),
                      _KeyChip('Fn'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Remote control is not active in this preview. '
                    'iOS and Android features depend on operating-system permissions.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _KeyChip extends StatelessWidget {
  const _KeyChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Chip(label: Text(label));
}
