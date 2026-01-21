import '../models/user_profile.dart';

class Quote {
  const Quote(this.text, this.author, this.themes, this.ageGroups);

  final String text;
  final String author;
  final List<String> themes; // e.g., ['motivation', 'goals']
  final List<String> ageGroups; // e.g., ['young', 'adult', 'senior']
}

class QuotesService {
  static final List<Quote> _quotes = [
    // Motivation
    Quote(
      'The only way to do great work is to love what you do.',
      'Steve Jobs',
      ['motivation'],
      ['young', 'adult'],
    ),
    Quote(
      'Believe you can and you\'re halfway there.',
      'Theodore Roosevelt',
      ['motivation'],
      ['young'],
    ),
    Quote(
      'The future belongs to those who believe in the beauty of their dreams.',
      'Eleanor Roosevelt',
      ['motivation', 'goals'],
      ['young', 'adult'],
    ),
    // Add more...
    Quote(
      'Your time is limited, don\'t waste it living someone else\'s life.',
      'Steve Jobs',
      ['motivation'],
      ['adult'],
    ),
    Quote(
      'The best way to predict the future is to create it.',
      'Peter Drucker',
      ['goals'],
      ['adult', 'senior'],
    ),
    // Sadness
    Quote(
      'The darkest nights produce the brightest stars.',
      'Unknown',
      ['sadness'],
      ['young', 'adult'],
    ),
    Quote(
      'This too shall pass.',
      'Unknown',
      ['sadness'],
      ['young', 'adult', 'senior'],
    ),
    Quote(
      'Out of difficulties grow miracles.',
      'Jean de La Bruyère',
      ['sadness'],
      ['adult'],
    ),
    // Goals
    Quote(
      'A goal without a plan is just a wish.',
      'Antoine de Saint-Exupéry',
      ['goals'],
      ['young', 'adult'],
    ),
    Quote(
      'The journey of a thousand miles begins with a single step.',
      'Lao Tzu',
      ['goals'],
      ['young'],
    ),
    // More quotes...
    Quote(
      'Success is not final, failure is not fatal: It is the courage to continue that counts.',
      'Winston Churchill',
      ['motivation', 'goals'],
      ['adult', 'senior'],
    ),
    Quote(
      'You miss 100% of the shots you don\'t take.',
      'Wayne Gretzky',
      ['motivation'],
      ['young'],
    ),
    Quote(
      'Keep your face always toward the sunshine—and shadows will fall behind you.',
      'Walt Whitman',
      ['motivation', 'sadness'],
      ['young', 'adult'],
    ),
    Quote(
      'The only limit to our realization of tomorrow will be our doubts of today.',
      'Franklin D. Roosevelt',
      ['goals'],
      ['adult'],
    ),
    Quote(
      'Dream big and dare to fail.',
      'Norman Vaughan',
      ['goals'],
      ['young'],
    ),
    Quote(
      'What lies behind us and what lies before us are tiny matters compared to what lies within us.',
      'Ralph Waldo Emerson',
      ['motivation'],
      ['adult', 'senior'],
    ),
    Quote(
      'Happiness is not something ready made. It comes from your own actions.',
      'Dalai Lama',
      ['sadness', 'motivation'],
      ['young', 'adult', 'senior'],
    ),
    Quote(
      'The mind is everything. What you think you become.',
      'Buddha',
      ['motivation'],
      ['senior'],
    ),
    Quote(
      'Don\'t watch the clock; do what it does. Keep going.',
      'Sam Levenson',
      ['goals'],
      ['adult'],
    ),
    Quote(
      'The best revenge is massive success.',
      'Frank Sinatra',
      ['motivation'],
      ['adult'],
    ),
    // Add up to 50-100, but for brevity, stop here
  ];

  Quote? getPersonalizedQuote(String message, UserProfile? profile) {
    // Simple keyword analysis
    String theme = _analyzeTheme(message.toLowerCase());

    // Get age group
    String ageGroup = _getAgeGroup(profile?.age ?? 25);

    // Filter quotes
    final filtered = _quotes.where((quote) =>
        quote.themes.contains(theme) && quote.ageGroups.contains(ageGroup));

    if (filtered.isEmpty) {
      // Fallback to any quote
      final fallback = _quotes.where((quote) => quote.themes.contains(theme));
      if (fallback.isNotEmpty) {
        return fallback
            .elementAt(DateTime.now().millisecondsSinceEpoch % fallback.length);
      }
      return _quotes[DateTime.now().millisecondsSinceEpoch % _quotes.length];
    }

    return filtered
        .elementAt(DateTime.now().millisecondsSinceEpoch % filtered.length);
  }

  String _analyzeTheme(String message) {
    if (message.contains('sad') ||
        message.contains('depress') ||
        message.contains('cry')) {
      return 'sadness';
    } else if (message.contains('goal') ||
        message.contains('achieve') ||
        message.contains('plan')) {
      return 'goals';
    } else {
      return 'motivation';
    }
  }

  String _getAgeGroup(int age) {
    if (age < 25) return 'young';
    if (age < 50) return 'adult';
    return 'senior';
  }
}
