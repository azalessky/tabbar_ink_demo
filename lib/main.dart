import 'package:material_ui/material_ui.dart';

void main() => runApp(const Demo());

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.indigo),
    home: const Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: SizedBox(width: 560, child: _Examples()),
          ),
        ),
      ),
    ),
  );
}

class _Examples extends StatelessWidget {
  const _Examples();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Tab ripple bounds', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 12),
      const Text(
        'The ripple extends beyond the date outline. Press and hold near its edge to compare both rows.',
      ),
      const _DateTabs(),
    ],
  );
}

class _DateTabs extends StatelessWidget {
  const _DateTabs();

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 3,
    initialIndex: 1,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final clip in [false, true]) ...[
          const SizedBox(height: 20),
          Text('clipInkToIndicator: $clip', style: const TextStyle(fontFamily: 'monospace')),
          const SizedBox(height: 12),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: TabBar(
                clipInkToIndicator: clip,
                indicatorSize: TabBarIndicatorSize.label,
                indicatorAnimation: TabIndicatorAnimation.linear,
                indicator: BoxDecoration(
                  color: const Color(0x143F51B5),
                  border: Border.all(color: Colors.indigo, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                splashBorderRadius: BorderRadius.circular(12),
                splashFactory: InkRipple.splashFactory,
                overlayColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.pressed)
                      ? const Color(0x553F51B5)
                      : const Color(0x243F51B5),
                ),
                dividerHeight: 0,
                labelPadding: EdgeInsets.zero,
                tabs: [
                  for (final day in const ['Mon\n14', 'Tue\n15', 'Wed\n16'])
                    Tab(
                      height: 58,
                      child: SizedBox(
                        width: 56,
                        child: Center(child: Text(day, textAlign: TextAlign.center)),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ],
    ),
  );
}
