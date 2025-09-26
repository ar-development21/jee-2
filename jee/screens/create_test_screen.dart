import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/models/subject_model.dart';
import 'package:notesmedia/features/jee/providers/create_test_provider.dart';
import 'package:notesmedia/features/jee/screens/jee_test_screen.dart';
import 'package:notesmedia/features/jee/widgets/bottom_nav_bar.dart';
import 'package:notesmedia/features/jee/widgets/chapters_stage.dart';
import 'package:notesmedia/features/jee/widgets/duration_stage.dart';
import 'package:notesmedia/features/jee/widgets/questions_stage.dart';
import 'package:notesmedia/features/jee/widgets/subjects_stage.dart';
import 'package:notesmedia/utils/constants/colors.dart';
import 'package:notesmedia/utils/helpers/helper_functions.dart';
import 'package:provider/provider.dart';

class CreateTestScreen extends StatefulWidget {
  const CreateTestScreen({super.key});

  @override
  State<CreateTestScreen> createState() => _CreateTestScreenState();
}

class _CreateTestScreenState extends State<CreateTestScreen> {
  late final PageController _pageController;
  int _currentStage = 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStage(BuildContext context, CreateTestProvider provider) async {
    if (_currentStage == 1 && provider.selectedSubjects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select at least one subject',
            style: GoogleFonts.inter(color: TColors.textPrimary),
          ),
          backgroundColor: TColors.buttonPrimary,
        ),
      );
      return;
    }
    if (_currentStage == 2 && provider.selectedQuestionCount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select number of questions',
            style: GoogleFonts.inter(color: TColors.textPrimary),
          ),
          backgroundColor: TColors.buttonPrimary,
        ),
      );
      return;
    }
    if (_currentStage == 4 && !provider.hasChaptersForAllSelectedSubjects) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select at least one chapter for each selected subject',
            style: GoogleFonts.inter(color: TColors.textPrimary),
          ),
          backgroundColor: TColors.buttonPrimary,
          action: SnackBarAction(
            label: 'Got it',
            textColor: TColors.textPrimary,
            onPressed: () {},
          ),
        ),
      );
      return;
    }

    if (_currentStage < 4) {
      _pageController.animateToPage(
        _currentStage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final testData = await provider.createTestAndGetQuestions();

      if (mounted) {
        Navigator.of(context).pop();
      }

      if (testData != null &&
          testData['questions'] != null &&
          (testData['questions']).isNotEmpty) {
        if (mounted) {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => JeeTestScreen(
              questions: testData['questions'],
              durationMinutes: testData['duration'],
            ),
          ));
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Failed to create the test. Please try again.',
                style: GoogleFonts.inter(color: TColors.textPrimary),
              ),
              backgroundColor: TColors.error,
            ),
          );
        }
      }
    }
  }

  void _jumpToStage(int stage, BuildContext context, CreateTestProvider provider) {
    if (stage == _currentStage) return;

    if (stage > 1 && provider.selectedSubjects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select at least one subject first',
            style: GoogleFonts.inter(color: TColors.textPrimary),
          ),
          backgroundColor: TColors.buttonPrimary,
        ),
      );
      return;
    }
    if (stage > 2 && provider.selectedQuestionCount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select number of questions first',
            style: GoogleFonts.inter(color: TColors.textPrimary),
          ),
          backgroundColor: TColors.buttonPrimary,
        ),
      );
      return;
    }
    if (stage == 4 && !provider.hasChaptersForAllSelectedSubjects) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select chapters for all subjects first',
            style: GoogleFonts.inter(color: TColors.textPrimary),
          ),
          backgroundColor: TColors.buttonPrimary,
        ),
      );
      return;
    }

    _pageController.animateToPage(
      stage - 1,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  void _prevStage() {
    if (_currentStage > 1) {
      _pageController.animateToPage(
        _currentStage - 2,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = screenWidth > 600 ? 32.0 : 16.0;

    return ChangeNotifierProvider(
      create: (_) => CreateTestProvider(),
      child: Consumer<CreateTestProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            backgroundColor: isDarkMode ? TColors.primaryBackground : TColors.white,
            appBar: AppBar(
              backgroundColor: TColors.primary,
              elevation: 0,
              title: Text(
                'Create a Test',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: TColors.textPrimary,
                ),
              ),
            ),
            body: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(padding),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: isDarkMode ? TColors.borderPrimary : TColors.greyLight,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOutCubic,
                            height: 8,
                            width: (screenWidth - 2 * padding) * (_currentStage / 4),
                            decoration: BoxDecoration(
                              gradient: TColors.progressGradient,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ).animate().fadeIn(duration: 500.ms),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: ['Subjects', 'Questions', 'Duration', 'Chapters']
                            .asMap()
                            .entries
                            .map((entry) {
                          final index = entry.key;
                          final label = entry.value;
                          final isCurrent = index + 1 == _currentStage;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () => _jumpToStage(index + 1, context, provider),
                              child: Column(
                                children: [
                                  Text(
                                    label,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
                                      color: isCurrent
                                          ? TColors.primary
                                          : (isDarkMode ? TColors.textSecondary : TColors.textSubtle),
                                    ),
                                  ),
                                  if (isCurrent)
                                    Container(
                                      height: 2,
                                      margin: const EdgeInsets.only(top: 4),
                                      color: TColors.primary,
                                    ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FutureBuilder<List<Subject>>(
                    future: provider.syllabusFuture,
                    builder: (context, snapshot) {
                      // Handle offline/network error specifically
                      if (snapshot.hasError) {
                        String errorMessage = 'Something went wrong';

                        // Check for network-related errors
                        if (snapshot.error.toString().contains('SocketException') ||
                            snapshot.error.toString().contains('Failed host lookup') ||
                            snapshot.error.toString().contains('Connection failed') ||
                            snapshot.error.toString().contains('timeout') ||
                            snapshot.error.toString().toLowerCase().contains('internet') ||
                            snapshot.error.toString().toLowerCase().contains('network')) {
                          errorMessage = 'Could not connect to the server. Please check your internet connection.';
                        } else if (snapshot.error.toString().contains('API returned empty data')) {
                          errorMessage = 'Server returned empty data. Please try again.';
                        } else {
                          errorMessage = snapshot.error.toString();
                        }

                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Network error icon
                                  Icon(
                                    snapshot.error.toString().contains('SocketException') ||
                                        snapshot.error.toString().contains('Failed host lookup') ||
                                        snapshot.error.toString().contains('Connection failed') ||
                                        snapshot.error.toString().contains('timeout')
                                        ? Icons.wifi_off_outlined
                                        : Icons.error_outline,
                                    color: TColors.error,
                                    size: 64,
                                  ),
                                  const SizedBox(height: 24),
                                  // Main error title
                                  Text(
                                    'Failed to Load Syllabus',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: isDarkMode ? TColors.textPrimary : TColors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  // Error message
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: TColors.error.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: TColors.error.withOpacity(0.2),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      errorMessage,
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode ? TColors.textSecondary : TColors.grey,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  // Retry button
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        provider.retryFetch();
                                      },
                                      icon: Icon(
                                        Icons.refresh,
                                        color: TColors.textPrimary,
                                      ),
                                      label: Text(
                                        'Retry Connection',
                                        style: GoogleFonts.inter(
                                          color: TColors.textPrimary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: TColors.primary,
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  // Secondary option
                                  TextButton.icon(
                                    onPressed: () {
                                      // Navigate back or to home
                                      Navigator.of(context).pop();
                                    },
                                    icon: const Icon(
                                      Icons.arrow_back,
                                      size: 18,
                                    ),
                                    label: Text(
                                      'Go Back',
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: TColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }

                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(
                                color: TColors.primary,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Loading syllabus...',
                                style: GoogleFonts.inter(
                                  color: TColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      if (snapshot.hasData) {
                        final subjects = snapshot.data!;
                        return PageView(
                          controller: _pageController,
                          physics: const NeverScrollableScrollPhysics(),
                          onPageChanged: (page) {
                            if (mounted) {
                              setState(() => _currentStage = page + 1);
                            }
                          },
                          children: [
                            SubjectsStage(
                              subjects: subjects,
                              provider: provider,
                              padding: padding,
                              isDarkMode: isDarkMode,
                            ),
                            QuestionsStage(
                              provider: provider,
                              padding: padding,
                              isDarkMode: isDarkMode,
                            ),
                            DurationStage(
                              provider: provider,
                              padding: padding,
                              isDarkMode: isDarkMode,
                            ),
                            ChaptersStage(
                              allSubjects: subjects,
                              provider: provider,
                              padding: padding,
                              isDarkMode: isDarkMode,
                            ),
                          ],
                        );
                      }

                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: TColors.error,
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "Something went wrong.",
                              style: GoogleFonts.inter(
                                color: TColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Please try again later.",
                              style: GoogleFonts.inter(
                                color: TColors.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            bottomNavigationBar: BottomNavBar(
              padding: padding,
              isDarkMode: isDarkMode,
              provider: provider,
              context: context,
              onPrevious: _prevStage,
              onNext: _nextStage,
              currentStage: _currentStage,
            ),
          );
        },
      ),
    );
  }
}
