import 'package:cloud_firestore/cloud_firestore.dart';

class ChatbotService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const List<String> dropdownOptions = [
    'نصائح للدراسة',
    'مساعدة في Flutter',
    'معلومات عن Firebase',
    'التحضير للامتحانات',
  ];

  static const List<_SeedRule> _defaultRules = [
    _SeedRule(
      id: 'greeting_ar',
      keywords: ['السلام عليكم', 'سلام عليكم', 'مرحبا', 'أهلا', 'اهلا'],
      response:
          'مرحباً بك! كيف أقدر أساعدك اليوم؟ يمكنك سؤالي عن الدراسة أو Flutter أو Firebase أو التحضير للامتحانات.',
      priority: 100,
      isGreeting: true,
    ),
    _SeedRule(
      id: 'greeting_en',
      keywords: ['hello', 'hi', 'hey', 'good morning', 'good evening'],
      response:
          'Hello! I am ready to help you. You can ask about studying, Flutter, Firebase, or exam preparation.',
      priority: 100,
      isGreeting: true,
    ),
    _SeedRule(
      id: 'study_tips',
      keywords: ['دراسة', 'مذاكرة', 'تنظيم الدراسة', 'study'],
      response:
          'أفضل طريقة للدراسة هي تقسيم المادة إلى أجزاء صغيرة، وتحديد وقت يومي ثابت، ثم مراجعة سريعة بعد كل جلسة.',
      priority: 80,
    ),
    _SeedRule(
      id: 'exam_prep',
      keywords: ['امتحان', 'اختبار', 'تحضير', 'exam'],
      response:
          'للتحضير للامتحان: راجع الملخصات، حل أسئلة سابقة، وابدأ بالأسئلة السهلة يوم الاختبار ثم انتقل للأصعب.',
      priority: 80,
    ),
    _SeedRule(
      id: 'flutter_intro',
      keywords: ['flutter', 'فلاتر'],
      response:
          'Flutter إطار ممتاز لبناء تطبيقات Android وiOS من قاعدة كود واحدة باستخدام Dart وWidgets.',
      priority: 70,
    ),
    _SeedRule(
      id: 'state_management',
      keywords: [
        'state management',
        'provider',
        'bloc',
        'riverpod',
        'إدارة الحالة',
      ],
      response:
          'إذا كان مشروعك صغيرًا فابدأ بـ Provider، وإذا كبر المشروع يمكنك التفكير في Riverpod أو BLoC حسب أسلوب الفريق.',
      priority: 65,
    ),
    _SeedRule(
      id: 'firebase_intro',
      keywords: ['firebase', 'فايربيز'],
      response:
          'Firebase يوفر خدمات جاهزة مثل Firestore وAuthentication وStorage، وهو مناسب جدًا لتطبيقات Flutter السريعة.',
      priority: 70,
    ),
    _SeedRule(
      id: 'firestore_intro',
      keywords: ['firestore', 'قاعدة البيانات', 'database'],
      response:
          'Firestore قاعدة بيانات سحابية مرنة من نوع NoSQL، وتسمح بقراءة وكتابة البيانات بسهولة من تطبيق Flutter.',
      priority: 65,
    ),
    _SeedRule(
      id: 'coding_help',
      keywords: ['برمجة', 'coding', 'code', 'تطوير'],
      response:
          'إذا واجهت مشكلة برمجية، أرسل لي الخطأ أو الكود أو اسم الملف، وسأساعدك في تحليلها خطوة بخطوة.',
      priority: 60,
    ),
    _SeedRule(
      id: 'thanks',
      keywords: ['شكرا', 'مشكور', 'يسلمو', 'thanks', 'thank you'],
      response: 'على الرحب والسعة! إذا أردت، أكمل معك في أي سؤال آخر.',
      priority: 90,
    ),
  ];

  static Future<void> ensureDefaultRules() async {
    final collection = _firestore.collection('chat_rules');

    try {
      final snapshot = await collection.limit(1).get();
      if (snapshot.docs.isNotEmpty) {
        return;
      }

      final batch = _firestore.batch();
      for (final rule in _defaultRules) {
        final doc = collection.doc(rule.id);
        batch.set(doc, <String, dynamic>{
          'keywords': rule.keywords,
          'response': rule.response,
          'priority': rule.priority,
          'isGreeting': rule.isGreeting,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      await batch.commit();
    } catch (_) {
      // The app should stay open even if initial seeding is blocked by rules/network.
    }
  }

  static Future<ChatbotResponse> generateResponse(String message) async {
    final normalizedMessage = _normalize(message);
    if (normalizedMessage.isEmpty) {
      return const ChatbotResponse(
        text: 'اكتب رسالتك أولاً ثم أرسلها.',
        showDropdown: true,
        isGreeting: false,
      );
    }

    try {
      final snapshot = await _firestore
          .collection('chat_rules')
          .orderBy('priority', descending: true)
          .get();

      for (final doc in snapshot.docs) {
        final data = doc.data();
        final response = (data['response'] as String?)?.trim();
        final keywords = (data['keywords'] as List<dynamic>? ?? const [])
            .whereType<String>()
            .map(_normalize)
            .where((keyword) => keyword.isNotEmpty)
            .toList();

        if (response == null || response.isEmpty || keywords.isEmpty) {
          continue;
        }

        final matched = keywords.any(normalizedMessage.contains);
        if (matched) {
          return ChatbotResponse(
            text: response,
            showDropdown: true,
            isGreeting: data['isGreeting'] == true,
          );
        }
      }

      return const ChatbotResponse(
        text:
            'No matching reply was found in Firestore collection "chat_rules".',
        showDropdown: true,
        isGreeting: false,
      );
    } catch (_) {
      return const ChatbotResponse(
        text:
            'Failed to read replies from Firebase Firestore. Check your network and Firestore rules.',
        showDropdown: true,
        isGreeting: false,
      );
    }
  }

  static String _normalize(String text) {
    return text.trim().toLowerCase();
  }
}

class ChatbotResponse {
  final String text;
  final bool showDropdown;
  final bool isGreeting;

  const ChatbotResponse({
    required this.text,
    required this.showDropdown,
    required this.isGreeting,
  });
}

class _SeedRule {
  final String id;
  final List<String> keywords;
  final String response;
  final int priority;
  final bool isGreeting;

  const _SeedRule({
    required this.id,
    required this.keywords,
    required this.response,
    required this.priority,
    this.isGreeting = false,
  });
}
