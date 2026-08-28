import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
    runApp(const SteplyApp());
  }

  class SteplyApp extends StatelessWidget {
    const SteplyApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: 'Steply',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFE35D3F),
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFF7F5F0),
        ),
        home: const StepDashboard(),
      );
    }
  }

  class StepDashboard extends StatefulWidget {
    const StepDashboard({super.key});

    @override
    State<StepDashboard> createState() => _StepDashboardState();
  }

  class _StepDashboardState extends State<StepDashboard> {
    int _steps = 6842;
    int _selectedTab = 0;
    static const int _goal = 10000;

    void _addSteps() {
      setState(() => _steps += 100);
    }

    String get _formattedSteps => _steps.toString().replaceAllMapped(
          RegExp(r'(?=(\d{3})+(?!\d))'),
          (match) => ',',
        );

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 28),
                _buildDateRow(),
                const SizedBox(height: 16),
                _buildProgressCard(),
                const SizedBox(height: 16),
                _buildMetricRow(),
                const SizedBox(height: 28),
                _buildActivitySection(),
                const SizedBox(height: 26),
                _buildAddButton(),
                const SizedBox(height: 22),
                _buildBottomNav(),
              ],
            ),
          ),
        ),
      );
    }

    Widget _buildHeader() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('GOOD MORNING', style: TextStyle(fontSize: 11, letterSpacing: 1.8, fontWeight: FontWeight.w700, color: Color(0xFF8A8882))),
              SizedBox(height: 5),
              Text('Keep moving.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800, color: Color(0xFF20201E))),
            ],
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: const Color(0xFFFFE6D5), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.person_outline_rounded, color: Color(0xFFE35D3F), size: 26),
          ),
        ],
      );
    }

    Widget _buildDateRow() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('TODAY, AUGUST 28', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.1, color: Color(0xFF6F6D67))),
          Row(children: [
            const Icon(Icons.local_fire_department_rounded, size: 18, color: Color(0xFFE35D3F)),
            const SizedBox(width: 4),
            Text('4 day streak', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade700)),
          ]),
        ],
      );
    }

    Widget _buildProgressCard() {
      final progress = (_steps / _goal).clamp(0.0, 1.0);
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: const Color(0xFF20201E), borderRadius: BorderRadius.circular(25)),
        child: Row(
          children: [
            SizedBox(
              width: 148,
              height: 148,
              child: Stack(alignment: Alignment.center, children: [
                SizedBox(width: 148, height: 148, child: CircularProgressIndicator(value: progress, strokeWidth: 11, backgroundColor: const Color(0xFF484641), color: const Color(0xFFFFB27D), strokeCap: StrokeCap.round)),
                Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(_formattedSteps, style: const TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w800)),
                  const Text('STEPS', style: TextStyle(color: Color(0xFFA8A49C), fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.4)),
                ]),
              ]),
            ),
            const SizedBox(width: 22),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Daily goal', style: TextStyle(color: Color(0xFFA8A49C), fontSize: 13)),
              SizedBox(height: 6),
              Text('68%', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800)),
              SizedBox(height: 4),
              Text('3,158 steps to go', style: TextStyle(color: Color(0xFFFFB27D), fontSize: 12, fontWeight: FontWeight.w700)),
            ])),
          ],
        ),
      );
    }

    Widget _buildMetricRow() {
      return Row(children: [
        _metricCard(Icons.route_rounded, '4.8 km', 'DISTANCE'),
        const SizedBox(width: 12),
        _metricCard(Icons.bolt_rounded, '312 kcal', 'CALORIES'),
      ]);
    }

    Widget _metricCard(IconData icon, String value, String label) {
      return Expanded(child: Container(padding: const EdgeInsets.fromLTRB(16, 17, 10, 16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: const Color(0xFFE35D3F), size: 22),
        const SizedBox(height: 13),
        Text(value, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Color(0xFF20201E))),
        const SizedBox(height: 3),
        Text(label, style: const TextStyle(fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.w700, color: Color(0xFF8A8882))),
      ])));
    }

    Widget _buildActivitySection() {
      const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
      const values = [0.62, 0.78, 0.52, 0.89, 0.68, 0.35, 0.0];
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('This week', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF20201E))),
          Text('7 day view', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade600)),
        ]),
        const SizedBox(height: 16),
        Container(padding: const EdgeInsets.fromLTRB(16, 19, 16, 15), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, crossAxisAlignment: CrossAxisAlignment.end, children: List.generate(days.length, (index) {
          final isToday = index == 6;
          return Column(children: [
            SizedBox(height: 104, child: Align(alignment: Alignment.bottomCenter, child: Container(width: 18, height: 92 * values[index] + 8, decoration: BoxDecoration(color: isToday ? const Color(0xFFE35D3F) : const Color(0xFFFFC9A8), borderRadius: BorderRadius.circular(9))))),
            const SizedBox(height: 10),
            Text(days[index], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: isToday ? const Color(0xFFE35D3F) : const Color(0xFF8A8882))),
          ]);
        }))),
      ]);
    }

    Widget _buildAddButton() {
      return SizedBox(width: double.infinity, height: 58, child: ElevatedButton.icon(onPressed: _addSteps, icon: const Icon(Icons.add_rounded), label: const Text('ADD 100 STEPS', style: TextStyle(fontSize: 13, letterSpacing: 1.1, fontWeight: FontWeight.w800)), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE35D3F), foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)))));
    }

    Widget _buildBottomNav() {
      return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _navItem(Icons.home_rounded, 'Today', 0),
        _navItem(Icons.bar_chart_rounded, 'Progress', 1),
        _navItem(Icons.settings_outlined, 'Settings', 2),
      ]);
    }

    Widget _navItem(IconData icon, String label, int index) {
      final selected = _selectedTab == index;
      return GestureDetector(onTap: () => setState(() => _selectedTab = index), child: Column(children: [
        Icon(icon, color: selected ? const Color(0xFFE35D3F) : const Color(0xFFAAA79F), size: 24),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: selected ? const Color(0xFFE35D3F) : const Color(0xFFAAA79F))),
      ]));
    }
  }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
void void void 