import 'package:clock_app/models/blocs/time_cubit.dart';
import 'package:clock_app/models/blocs/time_state.dart';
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
      home: BlocProvider(create: (_) => TimeCubit(), child: HomePage()),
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
        elevation: 0
      ),
      body: Theme(
        data: ThemeData(textTheme: GoogleFonts.syneTextTheme()),
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/bg.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                // Large time display in top-left
                Positioned(
                  top: 20,
                  left: 20,
                  child: BlocBuilder<TimeCubit, TimeState>(
                    builder: (context, state) {
                      return Text(
                        '${state.hour}:${state.minute}:${state.second}',
                        style: const TextStyle(fontSize: 48),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
