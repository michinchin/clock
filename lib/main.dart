import 'package:clock_app/models/blocs/time_cubit.dart';
import 'package:clock_app/models/blocs/time_state.dart';
import 'package:clock_app/pages/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => TimeCubit(),
        child: Theme(
          data: ThemeData(
            textTheme: GoogleFonts.syneTextTheme(),
            appBarTheme: AppBarTheme(
              surfaceTintColor: Colors.transparent,
              foregroundColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              elevation: 0,
            ),
            cardTheme: CardThemeData(
              surfaceTintColor: Colors.white,
              color: Colors.white,
            ),
          ),
          child: const HomePage(),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => BlocProvider(
                    create: (context) => TimeCubit(),
                    child: const SettingsPage(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<TimeCubit, TimeState>(
            builder: (context, state) {
              if (!state.showClock) {
                return const Center(
                  child: Text(
                    'Clock is hidden\nGo to settings to show it',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }

              return Stack(
                children: [
                  // Digital Clock Display
                  if (state.clockType == ClockType.digital ||
                      state.clockType == ClockType.both)
                    Positioned(
                      top: 20,
                      left: 20,
                      child: Text(
                        '${state.hour}:${state.minute}:${state.second}',
                        style: const TextStyle(fontSize: 48),
                      ),
                    ),

                  // Analog Clock Display (placeholder)
                  if (state.clockType == ClockType.analog ||
                      state.clockType == ClockType.both)
                    Center(
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(width: 2),
                        ),
                        child: Center(
                          child: Text(
                            '${state.hour}:${state.minute}',
                            style: const TextStyle(fontSize: 32),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
