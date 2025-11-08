import 'package:flutter/material.dart';
import 'home_screen.dart'; // żeby mieć klasę Person

// 1. EKRAN DODAWANIA
class AddPersonScreen extends StatefulWidget {
  const AddPersonScreen({super.key});

  @override
  State<AddPersonScreen> createState() => _AddPersonScreenState();
}

class _AddPersonScreenState extends State<AddPersonScreen> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  DateTime? _birthDate;

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        _birthDate = picked;
      });
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final person = Person(
        firstName: _firstNameCtrl.text.trim(),
        lastName: _lastNameCtrl.text.trim(),
        birthDate: _birthDate,
        phone: _phoneCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        address: _addressCtrl.text.trim(),
      );
      Navigator.pop(context, person);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dodaj osobę'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _firstNameCtrl,
                decoration: const InputDecoration(labelText: 'Imię'),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Podaj imię' : null,
              ),
              TextFormField(
                controller: _lastNameCtrl,
                decoration: const InputDecoration(labelText: 'Nazwisko'),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Podaj nazwisko' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _birthDate == null
                          ? 'Data urodzenia: nie wybrano'
                          : 'Data urodzenia: ${_birthDate!.day}.${_birthDate!.month}.${_birthDate!.year}',
                    ),
                  ),
                  TextButton(
                    onPressed: _pickDate,
                    child: const Text('Wybierz'),
                  ),
                ],
              ),
              TextFormField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(labelText: 'Numer telefonu'),
              ),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'E-mail'),
                keyboardType: TextInputType.emailAddress,
              ),
              TextFormField(
                controller: _addressCtrl,
                decoration: const InputDecoration(labelText: 'Adres'),
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: const Text('Zapisz'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 2. EKRAN LISTY
class ListPersonsScreen extends StatelessWidget {
  final List<Person> persons;

  const ListPersonsScreen({super.key, required this.persons});

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.day}.${date.month}.${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista osób'),
      ),
      body: persons.isEmpty
          ? const Center(child: Text('Brak danych do wyświetlenia.'))
          : ListView.builder(
              itemCount: persons.length,
              itemBuilder: (context, index) {
                final p = persons[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.person),
                    title: Text('${p.firstName} ${p.lastName}'),
                    subtitle: Text(
                        'Urodzony: ${_formatDate(p.birthDate)}\nTel: ${p.phone}\nE-mail: ${p.email}\nAdres: ${p.address}'),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}

// 3. EKRAN USUWANIA
class DeletePersonScreen extends StatefulWidget {
  final List<Person> persons;

  const DeletePersonScreen({super.key, required this.persons});

  @override
  State<DeletePersonScreen> createState() => _DeletePersonScreenState();
}

class _DeletePersonScreenState extends State<DeletePersonScreen> {
  void _delete(int index) {
    setState(() {
      widget.persons.removeAt(index);
    });
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuń osobę'),
      ),
      body: widget.persons.isEmpty
          ? const Center(child: Text('Brak osób do usunięcia.'))
          : ListView.builder(
              itemCount: widget.persons.length,
              itemBuilder: (context, index) {
                final p = widget.persons[index];
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text('${p.firstName} ${p.lastName}'),
                  subtitle: Text(p.email),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _delete(index),
                  ),
                );
              },
            ),
    );
  }
}
