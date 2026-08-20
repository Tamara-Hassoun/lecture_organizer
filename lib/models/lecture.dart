class Lecture {
  final String id;
  final String title;
  final String course;
  final String date;
  final String duration;
  final int pages;
  final String status;
  final String summary;
  final List<String> topics;
  const Lecture({
    required this.id,
    required this.title,
    required this.course,
    required this.date,
    required this.duration,
    required this.pages,
    required this.status,
    required this.summary,
    this.topics = const [],
  });
}

class MockData {
  static const lectures = [
    Lecture(
      id: '1',
      title: 'Neural Networks',
      course: 'Artificial Intelligence',
      date: 'August 16, 2026',
      duration: '1h 23m',
      pages: 24,
      status: 'Ready',
      summary: 'Neural networks are computational models inspired by the human brain. The lecture covers layers, activation functions, forward propagation, and practical applications.',
      topics: ['Input / Hidden / Output Layers','Activation Functions','Forward Propagation','Backpropagation'],
    ),
    Lecture(
      id: '2',
      title: 'Binary Trees',
      course: 'Data Structures',
      date: 'August 15, 2026',
      duration: '58m',
      pages: 18,
      status: 'Ready',
      summary: 'Binary trees organize data hierarchically and support efficient searching and traversal.',
      topics: ['Tree structure','Inorder traversal','Preorder traversal','Postorder traversal'],
    ),
    Lecture(
      id: '3',
      title: 'Process Management',
      course: 'Operating Systems',
      date: 'August 14, 2026',
      duration: '1h 05m',
      pages: 21,
      status: 'Processing',
      summary: 'The lecture explains processes, states, scheduling, and context switching.',
      topics: ['Process states','Scheduling','Context switching'],
    ),
    Lecture(
      id: '4',
      title: 'Relational Databases',
      course: 'Database Systems',
      date: 'August 13, 2026',
      duration: '1h 10m',
      pages: 20,
      status: 'Ready',
      summary: 'An introduction to relational models, keys, normalization, and SQL concepts.',
      topics: ['Tables','Primary keys','Normalization','SQL'],
    ),
  ];
}
