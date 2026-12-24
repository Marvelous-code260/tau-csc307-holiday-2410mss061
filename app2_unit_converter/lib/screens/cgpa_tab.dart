
import 'package:flutter/material.dart';

class Course {
  Course(this.units, this.grade);
  final int units;
  final String grade;
}

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _unitController = TextEditingController();
  final _points = {'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0};
  final List<Course> _courses = [];
  String _grade = 'A';

  // Keeps the course list when you switch tabs
  @override
  bool get wantKeepAlive => true;

  double get _gpa {
    var totalUnits = 0;
    var totalPoints = 0;
    for (final c in _courses) {
      totalUnits += c.units;
      totalPoints += c.units * _points[c.grade]!;
    }
    return totalUnits == 0 ? 0 : totalPoints / totalUnits;
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(Course(int.parse(_unitController.text.trim()), _grade));
      _unitController.clear();
    });
  }

  @override
  void dispose() {
    _unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'CGPA: ${_gpa.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Form(
            key: _formKey,
            child: TextFormField(
              controller: _unitController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Credit units',
                border: OutlineInputBorder(),
              ),
              validator: (text) {
                final units = int.tryParse(text?.trim() ?? '');
                if (units == null || units < 1 || units > 10) {
                  return 'Enter a whole number from 1 to 10';
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DropdownButton<String>(
                value: _grade,
                items: _points.keys
                    .map((g) => DropdownMenuItem(value: g, child: Text('Grade $g')))
                    .toList(),
                onChanged: (g) => setState(() => _grade = g!),
              ),
              FilledButton(
                onPressed: _addCourse,
                child: const Text('Add course'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < _courses.length; i++)
            Card(
              child: ListTile(
                title: Text('Course ${i + 1}: Grade ${_courses[i].grade}'),
                subtitle: Text('${_courses[i].units} units'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => setState(() => _courses.removeAt(i)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}