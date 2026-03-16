import 'package:flutter/material.dart';
import 'student.dart';

class StudentCardScreen extends StatefulWidget {
  const StudentCardScreen({super.key});

  @override
  State<StudentCardScreen> createState() => _StudentCardScreenState();
}

class _StudentCardScreenState extends State<StudentCardScreen> {
  bool isLoading = false;
  Student? profile;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchStudentProfile();
  }

  Future<void> fetchStudentProfile() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final data = await loadStudentProfile();
      setState(() {
        profile = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Error al cargar el perfil del estudiante.';
        isLoading = false;
      });
    }
  }

  Future<Student> loadStudentProfile() async {
    await Future.delayed(const Duration(seconds: 2));
    return Student(
      name: 'Juan',
      lastname: 'Pablo',
      age: 20,
      major: 'Ingenieria de Sistemas',
      gender: 'Hombre',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil del Estudiante')),
      body: _buildHelper(),
    );
  }

  Widget _buildHelper() {
    if (isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Cargando perfil del estudiante...'),
          ],
        ),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Center(child: Text(errorMessage));
    }

    if (profile == null) {
      return const Center(child: Text('No hay datos del estudiante disponibles.'));
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: StudentProfileCard(student: profile!),
      ),
    );
  }
}

class StudentProfileCard extends StatelessWidget {
  const StudentProfileCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person,
                    size: 30,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    '${student.name} ${student.lastname}',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _StudentDetailRow(label: 'Nombre', value: student.name),
            _StudentDetailRow(label: 'Apellido', value: student.lastname),
            _StudentDetailRow(label: 'Edad', value: student.age.toString()),
            _StudentDetailRow(label: 'Carrera', value: student.major),
            _StudentDetailRow(label: 'Genero', value: student.gender),
          ],
        ),
      ),
    );
  }
}

class _StudentDetailRow extends StatelessWidget {
  const _StudentDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.bodyLarge,
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
