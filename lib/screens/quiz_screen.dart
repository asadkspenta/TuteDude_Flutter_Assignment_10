import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/quiz_provider.dart';
import '../widgets/answer_option.dart';
import 'package:go_router/go_router.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuizProvider>(
      builder: (context, quiz, _) {
        if (quiz.isCompleted) {
          // Navigate to result once completed
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/result');
          });
        }

        final question = quiz.currentQuestion;
        final screenWidth = MediaQuery.of(context).size.width;
        final isMobile = screenWidth < 600;
        final maxWidth = isMobile ? double.infinity : 720.0;

        final progress = (quiz.currentIndex + 1) / quiz.questions.length;
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              'Question ${quiz.currentIndex + 1}/${quiz.questions.length}',
              style: const TextStyle(color: Colors.white),
            ),
            leading: IconButton(
              onPressed: () => context.go('/'),
              icon: const Icon(Icons.close, color: Colors.white),
            ),
          ),
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 16.0 : 32.0,
                    vertical: 24.0,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          color: Colors.tealAccent,
                          backgroundColor: Colors.white24,
                        ),
                      ),
                      const SizedBox(height: 24),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                        child: Container(
                          key: ValueKey('q_${quiz.currentIndex}'),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              )
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                question.prompt,
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 20),
                              for (int i = 0; i < question.options.length; i++) ...[
                                AnswerOption(
                                  text: question.options[i],
                                  isSelected: quiz.selectedIndex == i,
                                  isCorrect: i == question.correctIndex,
                                  isDisabled: quiz.selectedIndex != null,
                                  onTap: () => quiz.selectAnswer(i),
                                ),
                                const SizedBox(height: 12),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Score: ${quiz.score}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white)),
                          FilledButton.icon(
                            onPressed: quiz.selectedIndex == null ? null : quiz.nextQuestion,
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: Text(quiz.currentIndex < quiz.questions.length - 1 ? 'Next' : 'Finish'),
                          ),
                        ],
                      ),
                    ],
                  ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}


