import 'package:flutter/material.dart';

void main() {
  runApp(const MyPortfolio());
}

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My Portfolio",
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // NAVBAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Portfolio",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: const [
                      NavItem("Home"),
                      NavItem("Skills"),
                      NavItem("Projects"),
                      NavItem("Contact"),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 60),

              // ABOUT SECTION
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 50,
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              TextSpan(text: "About "),
                              TextSpan(
                                text: "Me",
                                style: TextStyle(color: Colors.teal),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "I'm sidharth",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "Flutter Developer from Kerala, India. Passionate about mobile app development, UI design, and problem solving.",
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.6,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 30),

                        ElevatedButton(
                          onPressed: () {},
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                            child: Text("Contact Me"),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 40),

                  // PROFILE IMAGE FROM URL
                  Expanded(
                    child: Container(
                      height: 350,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          "https://i.guim.co.uk/img/media/ec27f69b7e4ac14838e8f71842a4cc6db3b8d69c/112_4_1179_708/master/1179.jpg?width=1200&height=900&quality=85&auto=format&fit=crop&s=de9e857ec5b2fe529dc65f340e48618e",
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey.shade200,
                              child: const Center(
                                child: Icon(
                                  Icons.person,
                                  size: 120,
                                  color: Colors.teal,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 80),

              // SKILLS
              const Text(
                "Skills",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  "Flutter",
                  "Dart",
                  "Firebase",
                  "Java",
                  "Python",
                  "HTML",
                  "CSS",
                  "JavaScript",
                  "Git",
                  "SQL",
                ].map((skill) => Chip(label: Text(skill))).toList(),
              ),

              const SizedBox(height: 80),

              // PROJECTS
              const Text(
                "Projects",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  projectCard(
                    "Portfolio Website",
                    "Personal portfolio created using Flutter Web.",
                  ),
                  projectCard(
                    "Weather App",
                    "Weather application using API integration.",
                  ),
                  projectCard(
                    "Student Management System",
                    "CRUD operations with Firebase.",
                  ),
                ],
              ),

              const SizedBox(height: 80),

              // CONTACT
              const Text(
                "Contact",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              const Text(
                "Email: sidharthsatheesh99@gmail.com",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),

              const Text(
                "Phone: +91 9746069238",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),

              const Text(
                "Location: Kerala, India",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}

Widget projectCard(String title, String description) {
  return Container(
    width: 300,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(description),
      ],
    ),
  );
}

class NavItem extends StatelessWidget {
  final String title;

  const NavItem(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }
}
