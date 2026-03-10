import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/services.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.pink,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: ThemeMode.system,
      home: const StudentPage(),
    );
  }
}

////////////////////////////////////////////////////////
/// GRADIENT BACKGROUND
////////////////////////////////////////////////////////

Widget gradientBackground({required Widget child}) {
  return Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xffffd6e7),
          Color(0xffffb6d5),
          Color(0xfff8a5c2)
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: child,
  );
}

////////////////////////////////////////////////////////
/// STUDENT PAGE
////////////////////////////////////////////////////////

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final rollController = TextEditingController();
  final nameController = TextEditingController();

  void next() {
    if (rollController.text.isEmpty || nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => SubjectPage(
                roll: rollController.text, name: nameController.text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: gradientBackground(
        child: Center(
          child: Card(
            elevation: 10,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Quiz System",
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Student Login",
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: rollController,
                    decoration:
                    const InputDecoration(labelText: "Roll Number"),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: nameController,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp("[a-zA-Z ]"))
                    ],
                    decoration:
                    const InputDecoration(labelText: "Student Name"),
                  ),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: next,
                    child: const Text("Continue"),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////
/// SUBJECT PAGE
////////////////////////////////////////////////////////

class SubjectPage extends StatelessWidget {
  final String name;
  final String roll;

  const SubjectPage({super.key, required this.name, required this.roll});

  final subjects = const [
    "Mobile Application Development",
    "Web Technologies",
    "Statistics",
    "Design and Analysis of Algorithm",
    "Operating System",
    "Computer Organization and Assembly Language"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: gradientBackground(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),

              const Text(
                "Choose Subject",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                    itemCount: subjects.length,
                    itemBuilder: (context, index) {
                      return Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        child: ListTile(
                          title: Text(subjects[index]),
                          trailing: const Icon(Icons.arrow_forward),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => QuizPage(
                                        subject: subjects[index], name: name)));
                          },
                        ),
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////
/// QUESTIONS DATA
////////////////////////////////////////////////////////

final Map<String, List<Map<String, Object>>> subjectQuestions = {
  "Mobile Application Development": [
    {
      "q": "Flutter uses which language?",
      "o": ["Java", "Dart", "Python", "C++"],
      "a": 1
    },
    {
      "q": "Flutter developed by?",
      "o": ["Google", "Apple", "Microsoft", "IBM"],
      "a": 0
    },
    {
      "q": "Command to create Flutter project?",
      "o": ["flutter start", "flutter create", "flutter new", "flutter make"],
      "a": 1
    },
    {
      "q": "StatelessWidget is?",
      "o": ["Mutable", "Immutable", "Database", "Server"],
      "a": 1
    },
    {
      "q": "Flutter apps can run on?",
      "o": ["Android", "iOS", "Web", "All"],
      "a": 3
    }
  ],

  "Web Technologies": [
    {
      "q": "HTML stands for?",
      "o": [
        "Hyper Text Markup Language",
        "Home Tool Markup Language",
        "High Text Markup",
        "None"
      ],
      "a": 0
    },
    {
      "q": "CSS used for?",
      "o": ["Structure", "Styling", "Database", "Server"],
      "a": 1
    },
    {
      "q": "JavaScript is?",
      "o": ["Programming Language", "Markup", "Database", "OS"],
      "a": 0
    },
    {
      "q": "Which tag creates link?",
      "o": ["<a>", "<p>", "<h1>", "<div>"],
      "a": 0
    },
    {
      "q": "Frontend language?",
      "o": ["HTML", "Python", "Java", "C++"],
      "a": 0
    }
  ],

  "Statistics": [
    {
      "q": "Mean means?",
      "o": ["Average", "Mode", "Median", "Range"],
      "a": 0
    },
    {
      "q": "Median is?",
      "o": ["Middle value", "Largest", "Average", "Smallest"],
      "a": 0
    },
    {
      "q": "Mode is?",
      "o": ["Most frequent value", "Average", "Middle", "Range"],
      "a": 0
    },
    {
      "q": "Range equals?",
      "o": ["Max-Min", "Min-Max", "Sum", "Mean"],
      "a": 0
    },
    {
      "q": "Statistics deals with?",
      "o": ["Data", "Programs", "Hardware", "Networks"],
      "a": 0
    }
  ],

  "Design and Analysis of Algorithm": [
    {
      "q": "Binary search requires?",
      "o": ["Sorted array", "Unsorted", "Graph", "Tree"],
      "a": 0
    },
    {
      "q": "Binary search complexity?",
      "o": ["O(n)", "O(log n)", "O(n²)", "O(1)"],
      "a": 1
    },
    {
      "q": "Merge sort complexity?",
      "o": ["O(n log n)", "O(n)", "O(n²)", "O(log n)"],
      "a": 0
    },
    {
      "q": "Algorithm is?",
      "o": ["Step procedure", "Compiler", "Program", "Language"],
      "a": 0
    },
    {
      "q": "Linear search complexity?",
      "o": ["O(n)", "O(log n)", "O(1)", "O(n²)"],
      "a": 0
    }
  ],

  "Operating System": [
    {
      "q": "OS manages?",
      "o": ["Hardware", "Software", "Resources", "All"],
      "a": 3
    },
    {
      "q": "Example OS?",
      "o": ["Linux", "Windows", "macOS", "All"],
      "a": 3
    },
    {
      "q": "Kernel is?",
      "o": ["Core of OS", "Application", "Language", "Server"],
      "a": 0
    },
    {
      "q": "CPU scheduling belongs to?",
      "o": ["Process", "Memory", "Disk", "File"],
      "a": 0
    },
    {
      "q": "Deadlock means?",
      "o": ["Processes wait forever", "Fast CPU", "No memory", "None"],
      "a": 0
    }
  ],

  "Computer Organization and Assembly Language": [
    {
      "q": "Assembly language is?",
      "o": ["Low level", "High level", "Markup", "Script"],
      "a": 0
    },
    {
      "q": "CPU contains?",
      "o": ["ALU and CU", "RAM", "Disk", "Cache"],
      "a": 0
    },
    {
      "q": "ALU performs?",
      "o": ["Arithmetic", "Input", "Output", "Storage"],
      "a": 0
    },
    {
      "q": "Registers are?",
      "o": ["Small CPU memory", "Disk", "RAM", "ROM"],
      "a": 0
    },
    {
      "q": "Machine language uses?",
      "o": ["Binary", "English", "Hex", "Symbols"],
      "a": 0
    }
  ],
};

////////////////////////////////////////////////////////
/// QUIZ PAGE
////////////////////////////////////////////////////////

class QuizPage extends StatefulWidget {
  final String subject;
  final String name;

  const QuizPage({super.key, required this.subject, required this.name});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0;
  int score = 0;
  int timeLeft = 5;
  Timer? timer;

  List get questions => subjectQuestions[widget.subject]!;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timeLeft = 5;
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        if (timeLeft > 0) {
          timeLeft--;
        } else {
          timer?.cancel();
          showTimeUp();
        }
      });
    });
  }

  void showTimeUp() {
    showDialog(
        context: context,
        builder: (context) {
          Future.delayed(const Duration(seconds: 2), () {
            Navigator.pop(context);
            nextQuestion();
          });

          return const AlertDialog(title: Text("Time is Up ⏰"));
        });
  }

  void nextQuestion([int? selected]) {
    if (selected != null && selected == questions[index]["a"]) {
      score++;
    }

    setState(() {
      index++;
    });

    if (index < questions.length) {
      startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (index >= questions.length) {
      return Scaffold(
        body: gradientBackground(
          child: Center(
            child: Card(
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Text(
                  "${widget.name}\nScore: $score / 5",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 26),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final q = questions[index];

    return Scaffold(
      appBar: AppBar(title: Text(widget.subject)),
      body: gradientBackground(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              LinearProgressIndicator(value: timeLeft / 5),

              const SizedBox(height: 20),

              Text(
                "Question ${index + 1}",
                style:
                const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    q["q"].toString(),
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ...(q["o"] as List).asMap().entries.map((e) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: ElevatedButton(
                    onPressed: () {
                      timer?.cancel();
                      nextQuestion(e.key);
                    },
                    child: Text(e.value),
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}