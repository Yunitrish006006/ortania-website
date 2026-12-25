import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

void main() => runApp(ChangeNotifierProvider(create: (_) => Preferences(), child: const OrtaniaApp()));
class Preferences extends ChangeNotifier {
  bool dark = true;
  void toggle() { dark = !dark; notifyListeners(); }
}
final router = GoRouter(routes: [
  GoRoute(path: '/', builder: (_, __) => const Shell('Explore Ortania')),
  GoRoute(path: '/mods', builder: (_, __) => const Shell('Mods')),
  GoRoute(path: '/remnant', builder: (_, __) => const Shell('Remnant')),
  GoRoute(path: '/remnant/wiki', builder: (_, __) => const Shell('Remnant Wiki')),
], errorBuilder: (_, __) => const Shell('404'));
class OrtaniaApp extends StatelessWidget {
  const OrtaniaApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp.router(
    title: 'Ortania', routerConfig: router,
    theme: ThemeData.light(), darkTheme: ThemeData.dark(),
    themeMode: context.watch<Preferences>().dark ? ThemeMode.dark : ThemeMode.light);
}
class Shell extends StatelessWidget {
  final String title;
  const Shell(this.title, {super.key});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ORTANIA'), actions: [
      TextButton(onPressed: () => context.go('/'), child: const Text('Home')),
      TextButton(onPressed: () => context.go('/mods'), child: const Text('Mods')),
      IconButton(onPressed: context.read<Preferences>().toggle, icon: const Icon(Icons.brightness_6), tooltip: 'Toggle theme'),
    ]),
    body: ListView(padding: const EdgeInsets.all(24), children: [
      Text(title, style: Theme.of(context).textTheme.headlineLarge),
      const Text('Phase 0 prototype — illustrative data only'),
      TextButton(onPressed: () => context.go('/remnant'), child: const Text('Remnant')),
      TextButton(onPressed: () => context.go('/remnant/wiki'), child: const Text('Wiki')),
    ]));
}
