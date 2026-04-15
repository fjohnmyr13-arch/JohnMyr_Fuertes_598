import 'package:modelhandling/model/studentmodel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class StudentController {
  final supabase = Supabase.instance.client;

  Future<List<Student>> getStudents() async {
    final data = await supabase.from('students').select();
    return data.map((item) => Student.fromMap(item)).toList();
  }

  Future<void> addStudent(Student student) async {
    await supabase.from('students').insert(student.toMap());
  }

  Future<void> deleteStudent(int id) async {
    await supabase.from('students').delete().eq('id', id);
  }

  // Filter students by name (case-insensitive search)
  // If query is empty, return all students
  List<Student> searchStudents(List<Student> students, String query) {
    if (query.isEmpty) {
      return students;
    }
    final lowerQuery = query.toLowerCase();
    return students
        .where((student) => student.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  // Calculate the class average
  // Sum all student averages and divide by total students
  // Return 0 if list is empty
  double getClassAverage(List<Student> students) {
    if (students.isEmpty) return 0.0;
    final total = students.fold<double>(0.0, (sum, student) => sum + student.gpa);
    return total / students.length;
  }

  // Count students who passed
  int countPassed(List<Student> students) {
    return students.where((student) => student.status == 'Passed').length;
  }

  // Count students who failed
  // Similar to countPassed but check for 'Failed' status
  int countFailed(List<Student> students) {
    return students.where((student) => student.status == 'Failed').length;
  }
}