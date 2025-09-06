/*import 'package:quiz/models/quiz_question.dart';

const questions = [
  QuizQuestion('What are the main building block of flutter UIs?', [
    'Widgets',
    'Components',
    'Blocks',
    'Functions',
  ]),
  QuizQuestion('How are flutter UIs built?', [
    'By combining widgets in code',
    'By combining widgets in a visual editor',
    'By defining widgets in config files',
    'By using XCode for iOS and Android Studio for Android',
  ]),
  QuizQuestion('What\'s the purpose of a Statefulwidget?', [
    'Widgets',
    'Components',
    'Blocks',
    'Functions',
  ]),
];*/

import 'package:quiz/models/quiz_question.dart'; // Corrected path if needed

const questions = [
  QuizQuestion('What are the main building block of flutter UIs?', [
    'Widgets', // Correct answer
    'Components',
    'Blocks',
    'Functions',
  ]),
  QuizQuestion('How are flutter UIs built?', [
    'By combining widgets in code', // Correct answer
    'By combining widgets in a visual editor',
    'By defining widgets in config files',
    'By using XCode for iOS and Android Studio for Android',
  ]),
  QuizQuestion('What\'s the purpose of a StatefulWidget?', [
    // Fixed typo: 'Statefulwidget' to 'StatefulWidget'
    'Update UI in response to data changes', // Correct answer
    'Display static content',
    'Handle user input without changing UI',
    'Store app-wide configurations',
  ]),
  // NEW QUESTION 1
  QuizQuestion('Which programming language is used for Flutter development?', [
    'Dart', // Correct answer
    'Python',
    'Java',
    'C++',
  ]),
  // NEW QUESTION 2
  QuizQuestion('What is the hot reload feature in Flutter primarily used for?', [
    'Applying code changes instantly without restarting the app', // Correct answer
    'Debugging network requests',
    'Optimizing app performance after release',
    'Generating platform-specific build files',
  ]),
  // NEW QUESTION 3
  QuizQuestion('Whats my Name?', [
    'ABEL', // Correct answer
    'Debby',
    'Opay',
    'Gen',
  ]),
  // NEW QUESTION 4
  QuizQuestion('What is the hottest girl in town', [
    'Hope', // Correct answer
    'Debby',
    'Oladele',
    'Grace',
  ]),
  // NEW QUESTION 2
  QuizQuestion('Who is closest to your heart right here in Lagos', [
    'WONU', // Correct answer
    'Daniel',
    'kaffy',
    'Efe',
  ]),
];
