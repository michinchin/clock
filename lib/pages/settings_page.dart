import 'package:clock_app/models/blocs/time_cubit.dart';
import 'package:clock_app/models/blocs/time_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      body: BlocBuilder<TimeCubit, TimeState>(
        builder: (context, state) {
          return Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bg.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Clock Visibility Section
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Clock Display',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SwitchListTile(
                            title: const Text('Show Clock'),
                            subtitle: const Text('Toggle clock visibility'),
                            value: state.showClock,
                            onChanged: (value) {
                              context.read<TimeCubit>().toggleClockVisibility();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Clock Type Section
                  if (state.showClock)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Clock Type',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            RadioListTile<ClockType>(
                              title: const Text('Digital Clock'),
                              value: ClockType.digital,
                              groupValue: state.clockType,
                              onChanged: (ClockType? value) {
                                if (value != null) {
                                  context.read<TimeCubit>().setClockType(value);
                                }
                              },
                            ),
                            RadioListTile<ClockType>(
                              title: const Text('Analog Clock'),
                              value: ClockType.analog,
                              groupValue: state.clockType,
                              onChanged: (ClockType? value) {
                                if (value != null) {
                                  context.read<TimeCubit>().setClockType(value);
                                }
                              },
                            ),
                            RadioListTile<ClockType>(
                              title: const Text('Both'),
                              value: ClockType.both,
                              groupValue: state.clockType,
                              onChanged: (ClockType? value) {
                                if (value != null) {
                                  context.read<TimeCubit>().setClockType(value);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),

                  // Time Format Section
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Time Format',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SwitchListTile(
                            title: const Text('24-Hour Format'),
                            subtitle: Text(
                              state.is24Hour
                                  ? 'Currently showing 24-hour time'
                                  : 'Currently showing 12-hour time',
                            ),
                            value: state.is24Hour,
                            onChanged: (value) {
                              context.read<TimeCubit>().toggle24Hour();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Current Settings Summary
                  Card(
                    color: Colors.blue.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Current Settings',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text('Clock Visible: ${state.showClock ? 'Yes' : 'No'}'),
                          Text(
                            'Clock Type: ${state.clockType.toString().split('.').last}',
                          ),
                          Text(
                            'Time Format: ${state.is24Hour ? '24-Hour' : '12-Hour'}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
