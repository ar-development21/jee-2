import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:notesmedia/common/widgets_login_signup/loaders/loaders.dart';
import 'package:notesmedia/common/widgets_login_signup/network_manager/network_manager.dart';
import 'package:notesmedia/features/jee/models/question_model.dart';
import 'package:notesmedia/features/jee/models/subject_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CreateTestProvider extends ChangeNotifier {
  /// API & DATA STATE
  late Future<List<Subject>> syllabusFuture;
  List<Subject> allSubjects = [];
  final Map<String, bool> subjectExpansionState = {};

  /// UI & TEST CONFIGURATION STATE
  final List<String> selectedSubjects = [];
  int? _selectedQuestionCount;
  int _durationMinutes = 0;
  bool excludeOutOfSyllabus = false;
  final Map<String, Map<String, List<String>>> selectedChapters = {};

  int? get selectedQuestionCount => _selectedQuestionCount;
  int get durationMinutes => _durationMinutes;
  int get totalQuestions => selectedSubjects.isEmpty || _selectedQuestionCount == null
      ? 0
      : _selectedQuestionCount! * selectedSubjects.length;

  CreateTestProvider() {
    syllabusFuture = fetchAndSetData();
  }

  List<String> getSubjectsWithoutChapters() {
    List<String> subjectsWithoutChapters = [];

    for (String subject in selectedSubjects) {
      if (!selectedChapters.containsKey(subject) ||
          selectedChapters[subject]!.values.every((chapters) => chapters.isEmpty)) {
        subjectsWithoutChapters.add(subject);
      }
    }
    return subjectsWithoutChapters;
  }

  Future<List<Subject>> fetchSyllabusData() async {
    try {
      // Check network connectivity
      final networkManager = NetworkManager.instance;
      if (!await networkManager.isConnected()) {
        TLoaders.warningSnackBar(title: 'No Internet Connection');
        throw SocketException('No internet connection. Please try again.');
      }
      final response = await http.get(
        Uri.parse('https://notesmedia.in/api/create_mock_test'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final responseBody = response.body;
        if (responseBody.isEmpty) {
          throw Exception('Server returned empty response');
        }

        List<dynamic> data = jsonDecode(responseBody);
        if (data.isNotEmpty && data[0]['subjects'] != null) {
          var subjectsList = data[0]['subjects'] as List;

          // START FIX: Manually add a dummy chapter_id to make the data parsable.
          // This patches the missing chapter_id from the API response.
          int chapterIdCounter = 1;
          for (var subject in subjectsList) {
            if (subject['units'] is List) {
              for (var unit in subject['units']) {
                if (unit['chapters'] is List) {
                  for (var chapter in unit['chapters']) {
                    if (chapter is Map<String, dynamic>) {
                      chapter['chapter_id'] = chapterIdCounter++;
                    }
                  }
                }
              }
            }
          }
          // END FIX

          if (subjectsList.isEmpty) {
            throw Exception('No subjects found in syllabus data');
          }
          return subjectsList.map((s) => Subject.fromJson(s)).toList();
        } else {
          throw Exception('Invalid syllabus data format');
        }
      } else if (response.statusCode == 0) {
        throw SocketException('Could not connect to the server. Please check your internet connection.');
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw SocketException('Could not connect to the server. Please check your internet connection.');
    } on FormatException {
      throw Exception('Invalid data format from server');
    } catch (e) {
      throw Exception('Failed to load syllabus: ${e.toString()}');
    }
  }

  Future<List<Subject>> fetchAndSetData() async {
    final subjects = await fetchSyllabusData();
    allSubjects = subjects;
    for (var subject in allSubjects) {
      selectedChapters.putIfAbsent(subject.name, () => {});
      subjectExpansionState[subject.name] = false;
    }
    _updateDuration();
    notifyListeners();
    return subjects;
  }

  void _updateDuration() {
    final calculatedDuration = totalQuestions * 2;
    _durationMinutes = calculatedDuration;
    notifyListeners();
  }

  void selectQuestionCount(int num) {
    if (_selectedQuestionCount == num) {
      _selectedQuestionCount = null;
    } else {
      _selectedQuestionCount = num;
    }
    _updateDuration();
    notifyListeners();
  }

  bool isQuestionCountSelected(int num) {
    return _selectedQuestionCount == num;
  }

  void selectSubject(String subject) {
    if (selectedSubjects.contains(subject)) {
      selectedSubjects.remove(subject);
      selectedChapters.remove(subject);
    } else {
      selectedSubjects.add(subject);
      selectedChapters.putIfAbsent(subject, () => {});
    }
    _updateDuration();
    notifyListeners();
  }

  void retryFetch() {
    syllabusFuture = fetchAndSetData();
    notifyListeners();
  }

  void adjustTime(int minutes) {
    _durationMinutes = (_durationMinutes + minutes).clamp(10, 999);
    notifyListeners();
  }

  void toggleUnit(String subjectName, String unitName, bool isChecked) {
    final subject = allSubjects.firstWhere((s) => s.name == subjectName);
    final unit = subject.units.firstWhere((u) => u.name == unitName);
    if (isChecked) {
      selectedChapters[subjectName]![unitName] = unit.chapters.map((c) => c.name).toList();
    } else {
      selectedChapters[subjectName]![unitName] = [];
    }
    notifyListeners();
  }

  void toggleChapter(String subject, String unit, String chapter, bool isChecked) {
    selectedChapters[subject]!.putIfAbsent(unit, () => []);
    if (isChecked) {
      if (!selectedChapters[subject]![unit]!.contains(chapter)) {
        selectedChapters[subject]![unit]!.add(chapter);
      }
    } else {
      selectedChapters[subject]![unit]!.remove(chapter);
    }
    notifyListeners();
  }

  bool isUnitFullySelected(String subjectName, Unit unit) {
    final selectedChaptersInUnit = selectedChapters[subjectName]?[unit.name] ?? [];
    if (unit.chapters.isEmpty) return false;
    return selectedChaptersInUnit.length == unit.chapters.length;
  }

  bool get hasChaptersForAllSelectedSubjects {
    if (selectedSubjects.isEmpty) return false;
    return selectedSubjects.every((subject) {
      final subjectChapters = selectedChapters[subject];
      if (subjectChapters == null) return false;
      return subjectChapters.values.any((unitChapters) => unitChapters.isNotEmpty);
    });
  }

  int get totalSelectedChapters {
    return selectedSubjects.fold(0, (total, subject) {
      final subjectChapters = selectedChapters[subject];
      if (subjectChapters == null) return total;
      return total + subjectChapters.values.fold(0, (sum, unitChapters) => sum + unitChapters.length);
    });
  }

  List<int> getSelectedChapterIds() {
    final List<int> chapterIds = [];
    if (allSubjects.isEmpty) return chapterIds;

    selectedSubjects.forEach((subjectName) {
      final subjectData = allSubjects.firstWhere((s) => s.name == subjectName, orElse: () => allSubjects.first);
      final selectedUnitsAndChapters = selectedChapters[subjectName];

      if (selectedUnitsAndChapters != null) {
        selectedUnitsAndChapters.forEach((unitName, chapterNames) {
          final unitData = subjectData.units.firstWhere((u) => u.name == unitName, orElse: () => subjectData.units.first);
          chapterNames.forEach((chapterName) {
            try {
              final chapterData = unitData.chapters.firstWhere((c) => c.name == chapterName);
              chapterIds.add(chapterData.id);
            } catch (e) {
              // Chapter not found, might happen with inconsistent data
            }
          });
        });
      }
    });
    return chapterIds;
  }

  Future<Map<String, dynamic>?> createTestAndGetQuestions() async {
    final url = Uri.parse('https://notesmedia.in/api/create_mock_test_get_questions');
    const token = 'oQtB7vmaH0W8mEuxbx3bWElxIK8jzqDfZvj7md5yXzjz12wwz18baUCgXIkR2RoG';

    final List<int> chapterIds = getSelectedChapterIds();

    if (chapterIds.isEmpty) {
      debugPrint('No chapters selected.');
      return {'error': 'Please select at least one chapter.'};
    }

    final prefs = await SharedPreferences.getInstance();
    dynamic userIdDynamic = prefs.get('user_id');
    int userId;
    if (userIdDynamic is int) {
      userId = userIdDynamic;
    } else if (userIdDynamic is String) {
      userId = int.tryParse(userIdDynamic) ?? 1;
    } else {
      userId = 1; // Default fallback
    }

    final body = jsonEncode({
      "user_id": userId,
      "test_name": "My Custom ${selectedSubjects.join(' & ')} Test",
      "exam_id": 1,
      "chapters": [24, 26],
      "questions_per_subject": selectedQuestionCount,
      "duration_minutes": durationMinutes,
    });

    try {
      // Check network connectivity
      final networkManager = NetworkManager.instance;
      if (!await networkManager.isConnected()) {
        TLoaders.warningSnackBar(title: 'No Internet Connection');
        throw SocketException('No internet connection. Please try again.');
      }

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: body,
      );

      if (response.statusCode == 200) {
        final dynamic decodedJson = jsonDecode(response.body);
        List<dynamic> questionsList;

        // START FIX: Handle the nested API response structure
        if (decodedJson is Map<String, dynamic> &&
            decodedJson['data'] is Map<String, dynamic> &&
            decodedJson['data']['questions'] is List) {
          questionsList = decodedJson['data']['questions'];
          // END FIX
        } else if (decodedJson is List) {
          questionsList = decodedJson;
        } else if (decodedJson is Map<String, dynamic> && decodedJson.containsKey('questions') && decodedJson['questions'] is List) {
          questionsList = decodedJson['questions'];
        } else {
          debugPrint('Unexpected response format: ${response.body}');
          return {'error': 'Received invalid data from the server.'};
        }

        final List<Question> questions = questionsList.map((q) => Question.fromJson(q)).toList();
        return {
          'questions': questions,
          'duration': durationMinutes,
        };
      } else {
        debugPrint('Failed to create test. Status code: ${response.statusCode}');
        debugPrint('Response body: ${response.body}');
        try {
          final errorData = jsonDecode(response.body);
          if (errorData is Map && errorData.containsKey('message')) {
            return {'error': errorData['message']};
          }
        } catch (e) {
          return {'error': 'An unknown server error occurred.'};
        }
        return {'error': 'Failed to create test. Status: ${response.statusCode}'};
      }
    } catch (e) {
      debugPrint('Error creating test: $e');
      return {'error': 'Could not connect to the server. Please check your connection.'};
    }
  }

  void toggleSyllabus() {
    excludeOutOfSyllabus = !excludeOutOfSyllabus;
    notifyListeners();
  }

  void toggleSubjectExpansion(String subjectName) {
    subjectExpansionState[subjectName] = !subjectExpansionState[subjectName]!;
    notifyListeners();
  }
}

