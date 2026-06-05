import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/counter_bloc.dart';
import 'bloc/counter_event.dart';
import 'bloc/counter_state.dart';

/// PARTIE 1B — Counter avec BLoC Pattern
/// ✅ L'UI ne contient AUCUNE logique — elle envoie des Events
/// et écoute les States produits par le BLoC
class CounterBlocPage extends StatelessWidget {
  const CounterBlocPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: const _CounterView(),
    );
  }
}

class _CounterView extends StatelessWidget {
  const _CounterView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter — BLoC Pattern'),
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Badge approche
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEEEDFE),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: const Color(0xFF6C63FF).withOpacity(0.3)),
              ),
              child: const Text(
                '✅ UI et Logique complètement séparées',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 40),
            // BlocBuilder : reconstruit UNIQUEMENT ce widget quand l'état change
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFEEEDFE),
                        border: Border.all(
                          color: const Color(0xFF6C63FF),
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6C63FF).withOpacity(0.20),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          '${state.counter}',
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF6C63FF),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Compteur',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
            // Boutons — envoient des Events au BLoC (pas de setState !)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _BlocButton(
                  icon: Icons.remove,
                  color: Colors.red.shade400,
                  onTap: () => context
                      .read<CounterBloc>()
                      .add(const CounterDecrementEvent()),
                ),
                const SizedBox(width: 16),
                _BlocButton(
                  icon: Icons.refresh,
                  color: Colors.grey.shade500,
                  onTap: () => context
                      .read<CounterBloc>()
                      .add(const CounterResetEvent()),
                  size: 48,
                ),
                const SizedBox(width: 16),
                _BlocButton(
                  icon: Icons.add,
                  color: Colors.green.shade500,
                  onTap: () => context
                      .read<CounterBloc>()
                      .add(const CounterIncrementEvent()),
                ),
              ],
            ),
            const SizedBox(height: 48),
            // Explication pédagogique
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Flux BLoC Pattern',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: Color(0xFF6C63FF),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _FlowRow('UI', 'Envoie un Event (ex: Increment)', Icons.touch_app),
                    _FlowRow('BLoC', 'Reçoit l\'Event, calcule le State', Icons.settings),
                    _FlowRow('UI', 'BlocBuilder reconstruit avec le nouveau State', Icons.refresh),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BlocButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final double size;

  const _BlocButton({
    required this.icon,
    required this.color,
    required this.onTap,
    this.size = 58,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: size * 0.45),
      ),
    );
  }
}

class _FlowRow extends StatelessWidget {
  final String actor;
  final String description;
  final IconData icon;

  const _FlowRow(this.actor, this.description, this.icon);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.grey),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFF6C63FF).withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              actor,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF6C63FF),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              description,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }
}
