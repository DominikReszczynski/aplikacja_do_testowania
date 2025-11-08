import 'package:aplikacja_do_testowania/person_screen.dart';
import 'package:flutter/material.dart';

class Person {
  final String firstName;
  final String lastName;
  final DateTime? birthDate;
  final String phone;
  final String email;
  final String address;

  Person({
    required this.firstName,
    required this.lastName,
    this.birthDate,
    required this.phone,
    required this.email,
    required this.address,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Person> _persons = [];
  int _currentIndex = 0;

  void _goToAdd() async {
    final newPerson = await Navigator.push<Person>(
      context,
      MaterialPageRoute(
        builder: (_) => AddPersonScreen(),
      ),
    );
    if (newPerson != null) {
      setState(() {
        _persons.add(newPerson);
      });
    }
  }

  void _goToList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ListPersonsScreen(persons: _persons),
      ),
    );
  }

  void _goToDelete() async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DeletePersonScreen(persons: _persons),
      ),
    );
    if (deleted == true) {
      setState(() {});
    }
  }

  void _onBottomTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    if (index == 0) {
      _goToAdd();
    } else if (index == 1) {
      _goToList();
    } else if (index == 2) {
      _goToDelete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikacja – dane osobowe'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Wybierz akcję:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _goToAdd,
              icon: const Icon(Icons.person_add),
              label: const Text('Dodaj osobę'),
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50)),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _goToList,
              icon: const Icon(Icons.list),
              label: const Text('Wyświetl listę danych'),
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50)),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _goToDelete,
              icon: const Icon(Icons.delete),
              label: const Text('Usuń osobę'),
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50)),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: _persons.isEmpty
                  ? const Center(child: Text('Brak zapisanych osób.'))
                  : ListView.builder(
                      itemCount: _persons.length,
                      itemBuilder: (context, index) {
                        final p = _persons[index];
                        return ListTile(
                          leading: const Icon(Icons.person),
                          title: Text('${p.firstName} ${p.lastName}'),
                          subtitle: Text(p.email),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onBottomTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_add),
            label: 'Dodaj',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Lista',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.delete),
            label: 'Usuń',
          ),
        ],
      ),
    );
  }
}
