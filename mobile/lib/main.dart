import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

void main() => runApp(const DsmRemoteApp());

const _background = Color(0xFF0B0D14);
const _surface = Color(0xFF151927);
const _surfaceRaised = Color(0xFF1C2233);
const _accent = Color(0xFF8875FF);
const _muted = Color(0xFF9AA4BA);

class DsmRemoteApp extends StatelessWidget {
  const DsmRemoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DSM Remote',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _accent,
          brightness: Brightness.dark,
          surface: _surface,
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF101522),
          hintStyle: const TextStyle(color: Color(0xFF68738A)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 17,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF30384B)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF30384B)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _accent, width: 1.4),
          ),
        ),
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
  String _message =
      'Sign in to the same Tailscale network on your PC and iPhone.';
  bool _busy = false;

  @override
  void dispose() {
    _hostController.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    final host = _hostController.text.trim();
    if (host.isEmpty) {
      setState(() => _message = 'Enter your PC Tailscale IP or MagicDNS name.');
      return;
    }

    setState(() {
      _busy = true;
      _message = 'Checking your PC host…';
    });

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
    try {
      final hasScheme = host.contains('://');
      final parsed = Uri.parse(hasScheme ? host : 'http://$host');
      final uri = parsed.replace(
        port: parsed.hasPort ? parsed.port : 8787,
        path: '/v1/status',
        query: null,
        fragment: null,
      );
      final request = await client.getUrl(uri).timeout(const Duration(seconds: 6));
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final response = await request.close().timeout(const Duration(seconds: 6));
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != HttpStatus.ok) {
        throw HttpException('Host returned HTTP ${response.statusCode}.');
      }
      final data = jsonDecode(body) as Map<String, dynamic>;
      if (!mounted) return;
      setState(() {
        _message = data['stage'] == 'host-online'
            ? 'PC host is online. Screen streaming and remote input are not enabled yet.'
            : 'PC responded, but it is not a supported DSM Remote host.';
      });
    } on SocketException {
      if (mounted) {
        setState(() => _message = 'Could not reach that PC. Check Tailscale and the host app.');
      }
    } on FormatException {
      if (mounted) {
        setState(() => _message = 'Invalid host address or response. Check the address and try again.');
      }
    } on HttpException catch (error) {
      if (mounted) setState(() => _message = error.message);
    } on Exception {
      if (mounted) {
        setState(() => _message = 'Connection timed out. Make sure the PC host is running.');
      }
    } finally {
      client.close(force: true);
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_background, Color(0xFF11182A), _background],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
                children: [
                  _buildTopBar(),
                  const SizedBox(height: 34),
                  _buildHero(),
                  const SizedBox(height: 26),
                  _buildConnectionCard(),
                  const SizedBox(height: 16),
                  _buildFeatureCards(),
                  const SizedBox(height: 24),
                  _buildKeyboardCard(),
                  const SizedBox(height: 22),
                  const Center(
                    child: Text(
                      'DSM REMOTE  •  VERSION 0.1.0',
                      style: TextStyle(
                        color: Color(0xFF68738A),
                        fontSize: 10,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [_accent, Color(0xFF4C9BFF)],
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: _accent.withValues(alpha: 0.22),
                blurRadius: 20,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text(
            'D',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DSM Remote',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 3),
            Text(
              'PRIVATE CONNECTION',
              style: TextStyle(
                color: _muted,
                fontSize: 9,
                letterSpacing: 1.6,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: _surfaceRaised,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: const Color(0xFF343B51)),
          ),
          child: const Row(
            children: [
              Icon(Icons.shield_outlined, size: 14, color: Color(0xFF9D91FF)),
              SizedBox(width: 6),
              Text(
                'PRIVATE',
                style: TextStyle(
                  color: Color(0xFFC7C1FF),
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHero() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF25213E),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            'YOUR DEVICES, CONNECTED',
            style: TextStyle(
              color: Color(0xFFB8ACFF),
              fontSize: 9,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Remote access,\nmade simple.',
          style: TextStyle(
            fontSize: 36,
            height: 1.08,
            letterSpacing: -1.3,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Connect your iPhone to your computer over your private Tailscale network.',
          style: TextStyle(color: _muted, fontSize: 14, height: 1.55),
        ),
      ],
    );
  }

  Widget _buildConnectionCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFF2B3448)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 28,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Connect to your PC',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF3A2C1D),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'SETUP NEEDED',
                  style: TextStyle(
                    color: Color(0xFFE8BD7A),
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Enter the Tailscale IP address or MagicDNS name of your host computer.',
            style: TextStyle(color: _muted, fontSize: 12, height: 1.5),
          ),
          const SizedBox(height: 20),
          const Text(
            'HOST ADDRESS',
            style: TextStyle(
              color: _muted,
              fontSize: 9,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 9),
          TextField(
            controller: _hostController,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.go,
            onSubmitted: (_) => _connect(),
            decoration: const InputDecoration(
              hintText: '100.x.y.z or my-pc',
              prefixIcon: Icon(Icons.computer_rounded, color: _muted),
            ),
          ),
          const SizedBox(height: 13),
          SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: _busy ? null : _connect,
              style: FilledButton.styleFrom(
                backgroundColor: _accent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: Icon(_busy ? Icons.hourglass_top : Icons.link_rounded),
              label: Text(
                _busy ? 'Please wait…' : 'Connect to PC',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _muted, fontSize: 11, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCards() {
    return const Row(
      children: [
        Expanded(
          child: _FeatureCard(
            icon: Icons.lock_outline_rounded,
            title: 'Private by design',
            subtitle: 'Built around your tailnet.',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _FeatureCard(
            icon: Icons.desktop_windows_rounded,
            title: 'PC control',
            subtitle: 'In development.',
          ),
        ),
      ],
    );
  }

  Widget _buildKeyboardCard() {
    const keys = ['Ctrl', 'Alt', 'Shift', 'Win', 'Esc', 'Tab', 'Fn'];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2B3448)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick keys',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 5),
          const Text(
            'Mobile keyboard shortcuts planned for the remote session.',
            style: TextStyle(color: _muted, fontSize: 11, height: 1.4),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: keys
                .map(
                  (key) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 9,
                    ),
                    decoration: const BoxDecoration(
                      color: _surfaceRaised,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      border: Border.fromBorderSide(BorderSide(color: Color(0xFF343D53))),
                    ),
                    child: Text(
                      key,
                      style: const TextStyle(
                        color: Color(0xFFD7DDF0),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 112),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF2B3448)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFFAA9FFF), size: 20),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: _muted, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
