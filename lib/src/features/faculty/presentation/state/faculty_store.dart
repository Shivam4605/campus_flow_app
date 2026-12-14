import 'package:flutter/material.dart';

class FacultyRecord {
  FacultyRecord(
    this.title,
    this.description,
    this.group,
    this.status, {
    this.note = '',
    this.mine = true,
  });
  String title, description, group, status, note;
  final bool mine;
}

class FacultyStore extends ChangeNotifier {
  static final instance = FacultyStore();
  final complaints = [
    FacultyRecord(
      'Lab projector failure',
      'Projector unavailable during practicals',
      'Infrastructure',
      'Open',
    ),
    FacultyRecord(
      'Timetable overlap',
      'Two lectures allocated to the same slot',
      'Academic scheduling',
      'In progress',
    ),
    FacultyRecord(
      'Lab computer not starting',
      'Assigned department issue; check with lab assistant',
      'Infrastructure',
      'Assigned',
      mine: false,
    ),
  ];
  final notices = [
    FacultyRecord(
      'Practical batch schedule',
      'Revised lab batches for next week',
      'SE AIML',
      'Published',
    ),
    FacultyRecord(
      'Project review instructions',
      'Bring progress report and demonstration',
      'TE AIML',
      'Draft',
    ),
    FacultyRecord(
      'Exam duty briefing',
      'Attend the exam cell briefing',
      'All faculty',
      'Received',
      mine: false,
    ),
  ];
  final events = [
    FacultyRecord(
      'AI project exhibition',
      'Seminar hall • 22 Dec 2026',
      'AIML department',
      'Planning',
    ),
    FacultyRecord(
      'Faculty development workshop',
      'Lab 2 • 24 Dec 2026',
      'Academic committee',
      'Confirmed',
    ),
  ];
  final duties = [
    FacultyRecord(
      'Machine Learning lecture',
      '10:00 AM • Room 204',
      'TE AIML',
      'Pending',
    ),
    FacultyRecord('Python practical', '11:30 AM • Lab 2', 'SE AIML', 'Pending'),
    FacultyRecord(
      'Project review',
      '2:00 PM • Seminar hall',
      'BE AIML',
      'Pending',
    ),
  ];
  final reviews = [
    FacultyRecord(
      'Assignment 4 evaluation',
      'Review submitted work and record feedback',
      'SE AIML',
      'Pending',
    ),
    FacultyRecord(
      'Project progress review',
      'Review team milestones',
      'BE AIML',
      'Pending',
    ),
  ];
  void refresh() => notifyListeners();
}
