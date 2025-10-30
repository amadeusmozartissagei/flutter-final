import 'package:book_library/models/book.dart';

/// Sample book data for the application
class BookData {
  static List<Book> getAllBooks() {
    return [
      const Book(
        id: '1',
        title: 'The Midnight Library',
        author: 'Matt Haig',
        description:
            'Between life and death there is a library, and within that library, the shelves go on forever. Every book provides a chance to try another life you could have lived. To see how things would be if you had made other choices. Would you have done anything different, if you had the chance to undo your regrets?',
        category: 'Fiction',
        rating: 4.2,
        pages: 304,
        publishYear: '2020',
        coverColor: '#1E3A8A',
      ),
      const Book(
        id: '2',
        title: 'Atomic Habits',
        author: 'James Clear',
        description:
            'No matter your goals, Atomic Habits offers a proven framework for improving every day. James Clear, one of the world\'s leading experts on habit formation, reveals practical strategies that will teach you exactly how to form good habits, break bad ones, and master the tiny behaviors that lead to remarkable results.',
        category: 'Self-Help',
        rating: 4.8,
        pages: 320,
        publishYear: '2018',
        coverColor: '#7C3AED',
      ),
      const Book(
        id: '3',
        title: 'Project Hail Mary',
        author: 'Andy Weir',
        description:
            'Ryland Grace is the sole survivor on a desperate, last-chance mission—and if he fails, humanity and the earth itself will perish. Except that right now, he doesn\'t know that. He can\'t even remember his own name, let alone the nature of his assignment or how to complete it.',
        category: 'Science Fiction',
        rating: 4.6,
        pages: 496,
        publishYear: '2021',
        coverColor: '#059669',
      ),
      const Book(
        id: '4',
        title: 'Sapiens',
        author: 'Yuval Noah Harari',
        description:
            'From a renowned historian comes a groundbreaking narrative of humanity\'s creation and evolution—a #1 international bestseller—that explores the ways in which biology and history have defined us and enhanced our understanding of what it means to be "human."',
        category: 'History',
        rating: 4.5,
        pages: 443,
        publishYear: '2011',
        coverColor: '#DC2626',
      ),
      const Book(
        id: '5',
        title: 'The Psychology of Money',
        author: 'Morgan Housel',
        description:
            'Doing well with money isn\'t necessarily about what you know. It\'s about how you behave. And behavior is hard to teach, even to really smart people. Money—investing, personal finance, and business decisions—is typically taught as a math-based field, where data and formulas tell us exactly what to do.',
        category: 'Finance',
        rating: 4.7,
        pages: 256,
        publishYear: '2020',
        coverColor: '#EA580C',
      ),
      const Book(
        id: '6',
        title: 'Educated',
        author: 'Tara Westover',
        description:
            'An unforgettable memoir about a young girl who, kept out of school, leaves her survivalist family and goes on to earn a PhD from Cambridge University. Born to survivalists in the mountains of Idaho, Tara Westover was seventeen the first time she set foot in a classroom.',
        category: 'Biography',
        rating: 4.6,
        pages: 334,
        publishYear: '2018',
        coverColor: '#0891B2',
      ),
      const Book(
        id: '7',
        title: 'The Seven Husbands of Evelyn Hugo',
        author: 'Taylor Jenkins Reid',
        description:
            'Aging and reclusive Hollywood movie icon Evelyn Hugo is finally ready to tell the truth about her glamorous and scandalous life. But when she chooses unknown magazine reporter Monique Grant for the job, no one is more astounded than Monique herself.',
        category: 'Fiction',
        rating: 4.5,
        pages: 388,
        publishYear: '2017',
        coverColor: '#DB2777',
      ),
      const Book(
        id: '8',
        title: 'Thinking, Fast and Slow',
        author: 'Daniel Kahneman',
        description:
            'In the international bestseller, Thinking, Fast and Slow, Daniel Kahneman, the renowned psychologist and winner of the Nobel Prize in Economics, takes us on a groundbreaking tour of the mind and explains the two systems that drive the way we think.',
        category: 'Psychology',
        rating: 4.3,
        pages: 499,
        publishYear: '2011',
        coverColor: '#4338CA',
      ),
      const Book(
        id: '9',
        title: 'Where the Crawdads Sing',
        author: 'Delia Owens',
        description:
            'For years, rumors of the "Marsh Girl" have haunted Barkley Cove, a quiet town on the North Carolina coast. So in late 1969, when handsome Chase Andrews is found dead, the locals immediately suspect Kya Clark, the so-called Marsh Girl.',
        category: 'Fiction',
        rating: 4.4,
        pages: 384,
        publishYear: '2018',
        coverColor: '#0D9488',
      ),
      const Book(
        id: '10',
        title: 'The Subtle Art of Not Giving a F*ck',
        author: 'Mark Manson',
        description:
            'In this generation-defining self-help guide, a superstar blogger cuts through the crap to show us how to stop trying to be "positive" all the time so that we can truly become better, happier people.',
        category: 'Self-Help',
        rating: 4.1,
        pages: 224,
        publishYear: '2016',
        coverColor: '#EF4444',
      ),
    ];
  }

  static List<String> getAllCategories() {
    final books = getAllBooks();
    final categories = books.map((book) => book.category).toSet().toList();
    categories.sort();
    return ['All', ...categories];
  }
}

