import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/models/question_model.dart';
import 'package:notesmedia/features/jee/providers/test_provider.dart';
import 'package:notesmedia/utils/constants/colors.dart';
import 'package:notesmedia/utils/helpers/helper_functions.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_markdown_latex/flutter_markdown_latex.dart';
import 'package:markdown/markdown.dart' as md;

class JeeTestScreen extends StatelessWidget {
  final List<Question> questions;
  final int durationMinutes;

  const JeeTestScreen({
    super.key,
    required this.questions,
    required this.durationMinutes,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) => TestProvider(
            questions: questions,
            durationMinutes: durationMinutes,
          ),
      child: const _JeeTestScreenContent(),
    );
  }
}

class _JeeTestScreenContent extends StatelessWidget {
  const _JeeTestScreenContent();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TestProvider>();
    final isDarkMode = THelperFunctions.isDarkMode(context);

    if (provider.isTestSubmitted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showResultsDialog(context, provider);
      });
    }

    return WillPopScope(
      onWillPop: () => _onWillPop(context),
      child: Scaffold(
        backgroundColor: isDarkMode ? TColors.primaryBackground : TColors.white,
        appBar: _buildAppBar(context, provider),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _QuestionPalette(),
              const SizedBox(height: 16),
              Expanded(child: _QuestionArea()),
              const SizedBox(height: 16),
              _Legend(),
            ],
          ),
        ),
        bottomNavigationBar: _BottomNavBar(),
      ),
    );
  }

  Future<bool> _onWillPop(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor:
                THelperFunctions.isDarkMode(context)
                    ? TColors.darkGrey
                    : TColors.white,
            title: Text(
              'Exit Test?',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color:
                    THelperFunctions.isDarkMode(context)
                        ? TColors.textPrimary
                        : TColors.textSubtle,
              ),
            ),
            content: Text(
              'Are you sure you want to leave? Your progress will not be saved.',
              style: GoogleFonts.inter(
                fontSize: 14,
                color:
                    THelperFunctions.isDarkMode(context)
                        ? TColors.textSecondary
                        : TColors.textSubtle,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.inter(
                    color: TColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(
                  'Exit',
                  style: GoogleFonts.inter(
                    color: TColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
    );
    return result ?? false;
  }

  AppBar _buildAppBar(BuildContext context, TestProvider provider) {
    final minutes = provider.timeLeft ~/ 60;
    final seconds = provider.timeLeft % 60;
    final timerText =
        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return AppBar(
      title: Text(
        'JEE Mock Test',
        style: GoogleFonts.inter(
          fontSize: 18, // Reduced font size
          fontWeight: FontWeight.bold,
          color: TColors.textPrimary,
        ),
      ),
      backgroundColor: TColors.accent,
      actions: [
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ), // Reduced padding
            decoration: BoxDecoration(
              color: TColors.transparentCardBackground,
              borderRadius: BorderRadius.circular(16), // Smaller radius
            ),
            child: Row(
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 18,
                  color: TColors.textPrimary,
                ), // Reduced icon size
                const SizedBox(width: 6), // Reduced spacing
                Text(
                  timerText,
                  style: GoogleFonts.inter(
                    fontSize: 12, // Reduced font size
                    fontWeight: FontWeight.w600,
                    color: TColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
            horizontal: 8.0,
          ), // Added vertical padding
          child: SizedBox(
            width: 80, // Reduced width
            child: ElevatedButton(
              onPressed: () => _showConfirmDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: TColors.white,
                foregroundColor: TColors.textPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ), // Smaller radius
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                ), // Adjusted padding
              ),
              child: Text(
                'Submit',
                style: GoogleFonts.inter(
                  fontSize: 12, // Reduced font size
                  fontWeight: FontWeight.w600,
                  color: TColors.black,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuestionPalette extends StatelessWidget {
  Color _getStatusColor(
    QuestionStatus status,
    bool isCurrent,
    BuildContext context,
  ) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    if (isCurrent) return TColors.primary;
    switch (status) {
      case QuestionStatus.notVisited:
        return isDarkMode ? TColors.grey : TColors.white;
      case QuestionStatus.notAnswered:
        return TColors.error;
      case QuestionStatus.answered:
        return TColors.success;
      case QuestionStatus.marked:
        return TColors.accent;
      case QuestionStatus.markedAndAnswered:
        return TColors.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TestProvider>();
    final isDarkMode = THelperFunctions.isDarkMode(context);
    return Container(
      height: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDarkMode ? TColors.darkGrey : TColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: TColors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Question Palette',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: provider.questions.length,
              itemBuilder: (context, index) {
                final isCurrent = index == provider.currentQuestionIndex;
                final status = provider.questionStatuses[index];
                return GestureDetector(
                  onTap: () => provider.goToQuestion(index),
                  child: Container(
                    width: 45,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(status, isCurrent, context),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _getStatusColor(
                          status,
                          isCurrent,
                          context,
                        ),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: TColors.black.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: GoogleFonts.inter(
                          color:
                              _getStatusColor(status, isCurrent, context) ==
                                      TColors.primary
                                  ? TColors.white
                                  : (isDarkMode
                                      ? TColors.textPrimary
                                      : TColors.textSubtle),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _QuestionArea extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TestProvider>();
    final question = provider.currentQuestion;
    final isDarkMode = THelperFunctions.isDarkMode(context);

    final difficultyStyles = {
      'Easy': {'bg': TColors.success.withOpacity(0.1), 'text': TColors.success},
      'Medium': {
        'bg': TColors.warning.withOpacity(0.1),
        'text': TColors.warning,
      },
      'Hard': {'bg': TColors.error.withOpacity(0.1), 'text': TColors.error},
    };
    final style =
        difficultyStyles[question.difficulty] ??
        {'bg': TColors.greyLight.withOpacity(0.1), 'text': TColors.grey};

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? TColors.darkGrey : TColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: TColors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${provider.currentQuestionIndex + 1}',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: style['bg'] as Color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  question.difficulty ?? 'N/A',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: style['text'] as Color,
                  ),
                ),
              ),
            ],
          ),
          Divider(height: 24, color: TColors.borderPrimary),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _MarkdownContent(data: question.questionText),
                  if (question.image != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Image.network(
                        question.image!,
                        fit: BoxFit.contain,
                        errorBuilder:
                            (context, error, stackTrace) => Text(
                              'Failed to load image',
                              style: GoogleFonts.inter(color: TColors.error),
                            ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  if (question.questionType == "MCQ")
                    _MCQOptions(question: question)
                  else
                    _IntegerInput(question: question),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MCQOptions extends StatelessWidget {
  final Question question;
  const _MCQOptions({required this.question});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TestProvider>();
    final isDarkMode = THelperFunctions.isDarkMode(context);
    final selectedAnswer = provider.userAnswers[provider.currentQuestionIndex];
    final options = {
      'A': question.optionA,
      'B': question.optionB,
      'C': question.optionC,
      'D': question.optionD,
    };

    return Column(
      children:
          options.entries.where((entry) => entry.value != null).map((entry) {
            final key = entry.key;
            final value = entry.value!;
            final isSelected = selectedAnswer == key;

            return GestureDetector(
              onTap: () => provider.saveAnswer(key),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color:
                      isSelected
                          ? TColors.primary.withOpacity(0.1)
                          : (isDarkMode
                              ? TColors.transparentCardBackground
                              : TColors.white),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? TColors.primary : TColors.borderPrimary,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: TColors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Radio<String>(
                      value: key,
                      groupValue: selectedAnswer,
                      onChanged: (val) {
                        if (val != null) provider.saveAnswer(val);
                      },
                      activeColor: TColors.primary,
                    ),
                    Expanded(child: _MarkdownContent(data: value)),
                  ],
                ),
              ),
            );
          }).toList(),
    );
  }
}

class _IntegerInput extends StatefulWidget {
  final Question question;
  const _IntegerInput({required this.question});

  @override
  State<_IntegerInput> createState() => _IntegerInputState();
}

class _IntegerInputState extends State<_IntegerInput> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final provider = context.read<TestProvider>();
    _controller = TextEditingController(
      text:
          provider.userAnswers[provider.currentQuestionIndex]?.toString() ?? '',
    );
  }

  @override
  void didUpdateWidget(covariant _IntegerInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    final provider = context.read<TestProvider>();
    final answer = provider.userAnswers[provider.currentQuestionIndex];
    if (answer?.toString() != _controller.text) {
      _controller.text = answer?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TestProvider>();
    final isDarkMode = THelperFunctions.isDarkMode(context);
    return TextField(
      controller: _controller,
      keyboardType: TextInputType.number,
      style: GoogleFonts.inter(
        fontSize: 14,
        color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
      ),
      decoration: InputDecoration(
        labelText: 'Enter your answer',
        labelStyle: GoogleFonts.inter(
          color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: TColors.borderPrimary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: TColors.borderPrimary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: TColors.primary),
        ),
      ),
      onChanged: (value) {
        provider.saveAnswer(value);
      },
    );
  }
}

class _Legend extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.all(8), // Reduced padding
      decoration: BoxDecoration(
        color: isDarkMode ? TColors.darkGrey : TColors.white,
        borderRadius: BorderRadius.circular(12), // Slightly smaller radius
        boxShadow: [
          BoxShadow(
            color: TColors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Legend',
            style: GoogleFonts.inter(
              fontSize: 14, // Reduced font size
              fontWeight: FontWeight.bold,
              color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
            ),
          ),
          const SizedBox(height: 6), // Reduced spacing
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 8, // Increased aspect ratio for smaller items
              mainAxisSpacing: 2,
              crossAxisSpacing: 2,
            ),
            children: [
              _LegendItem(color: TColors.success, text: 'Answered'),
              _LegendItem(color: TColors.error, text: 'Not Answered'),
              _LegendItem(
                color: isDarkMode ? TColors.grey : TColors.greyLight,
                text: 'Not Visited',
              ),
              _LegendItem(color: TColors.accent, text: 'Marked'),
              _LegendItem(color: TColors.primary, text: 'Current'),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;
  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    return Row(
      children: [
        Container(
          width: 16, // Reduced size
          height: 16, // Reduced size
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: TColors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6), // Reduced spacing
        Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 10, // Reduced font size
            color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
          ),
        ),
      ],
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.read<TestProvider>();
    final isDarkMode = THelperFunctions.isDarkMode(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ).copyWith(bottom: 12 + MediaQuery.of(context).viewPadding.bottom),
      decoration: BoxDecoration(
        color: isDarkMode ? TColors.darkGrey : TColors.white,
        boxShadow: [
          BoxShadow(
            color: TColors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: OutlinedButton(
              onPressed: provider.clearResponse,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: TColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                foregroundColor: TColors.primary,
              ),
              child: Text(
                'Clear',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: TColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 2,
            child: SizedBox(
              width: 120,
              child: ElevatedButton(
                onPressed: provider.markForReviewAndNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: TColors.buttonPrimary,
                  foregroundColor: TColors.textPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Mark & Next',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: TColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: TColors.primary),
                  onPressed:
                      provider.currentQuestionIndex > 0
                          ? provider.prevQuestion
                          : null,
                ),
                IconButton(
                  icon: Icon(Icons.arrow_forward, color: TColors.primary),
                  onPressed:
                      provider.currentQuestionIndex <
                              provider.questions.length - 1
                          ? provider.nextQuestion
                          : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MarkdownContent extends StatelessWidget {
  final String data;
  const _MarkdownContent({required this.data});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);

    // Preprocess if needed (additional safety net)
    String processedData = data;
    if (processedData.contains('\\sqrt') && !processedData.contains(r'$')) {
      processedData = processedData.replaceAllMapped(
          RegExp(r'\\sqrt\{([^}]+)\}'), (match) => r'$\sqrt{$match$1}$'
      );
    }

    return MarkdownBody(
      data: processedData,
      selectable: true,
      extensionSet: md.ExtensionSet(
        [LatexBlockSyntax()],
        [LatexInlineSyntax()],
      ),
      builders: {
        'latex': LatexElementBuilder(
          textStyle: GoogleFonts.inter(
            fontSize: 18,  // Increased for better visibility
            color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
          ),
          textScaleFactor: 1.3,  // Larger scale to match website
        ),
      },
      styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
        p: GoogleFonts.inter(
          fontSize: 16,
          color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
        ),
        blockSpacing: 8.0,
        textScaleFactor: 1.0,
      ),
      onTapLink: (text, href, title) => debugPrint('Link: $href'),
    );
  }
}

void _showConfirmDialog(BuildContext context) {
  final provider = context.read<TestProvider>();
  final isDarkMode = THelperFunctions.isDarkMode(context);
  showDialog(
    context: context,
    builder:
        (context) => AlertDialog(
          backgroundColor: isDarkMode ? TColors.darkGrey : TColors.white,
          title: Text(
            'Confirm Submission',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
            ),
          ),
          content: Text(
            'Are you sure you want to submit the test?',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: isDarkMode ? TColors.textSecondary : TColors.textSubtle,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: GoogleFonts.inter(
                  color: TColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                provider.submitTest();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: TColors.buttonPrimary,
                foregroundColor: TColors.textPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Submit',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: TColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
  );
}

void _showResultsDialog(BuildContext context, TestProvider provider) {
  final results = provider.getResults();
  final isDarkMode = THelperFunctions.isDarkMode(context);
  showDialog(
    context: context,
    barrierDismissible: false,
    builder:
        (context) => AlertDialog(
          backgroundColor: isDarkMode ? TColors.darkGrey : TColors.white,
          title: Text(
            'Test Submitted!',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? TColors.textPrimary : TColors.textSubtle,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Questions: ${results['total']}',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color:
                      isDarkMode ? TColors.textSecondary : TColors.textSubtle,
                ),
              ),
              Text(
                'Answered: ${results['answered']}',
                style: GoogleFonts.inter(fontSize: 14, color: TColors.success),
              ),
              Text(
                'Not Answered: ${results['notAnswered']}',
                style: GoogleFonts.inter(fontSize: 14, color: TColors.error),
              ),
              Text(
                'Marked for Review: ${results['marked']}',
                style: GoogleFonts.inter(fontSize: 14, color: TColors.accent),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close results dialog
                Navigator.of(context).pop(); // Go back from test screen
              },
              child: Text(
                'Close',
                style: GoogleFonts.inter(
                  color: TColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
  );
}
