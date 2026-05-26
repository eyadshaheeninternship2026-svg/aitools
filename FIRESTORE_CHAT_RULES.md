# Firestore Chat Rules

The app now reads chatbot replies from the `chat_rules` collection in Firestore.

Each document can contain:

- `keywords`: array of strings
- `response`: string
- `priority`: number
- `isGreeting`: boolean

Example documents:

```json
{
  "keywords": ["السلام عليكم", "مرحبا", "hello", "hi"],
  "response": "مرحباً بك! كيف أقدر أساعدك اليوم؟",
  "priority": 100,
  "isGreeting": true
}
```

```json
{
  "keywords": ["flutter", "فلاتر"],
  "response": "Flutter إطار ممتاز لبناء تطبيقات Android وiOS من قاعدة كود واحدة.",
  "priority": 50,
  "isGreeting": false
}
```

```json
{
  "keywords": ["firebase", "فايربيز"],
  "response": "Firebase يوفر Firestore وAuthentication وStorage وخدمات جاهزة للتطبيقات.",
  "priority": 50,
  "isGreeting": false
}
```

If no Firestore rule matches, the app falls back to built-in local replies.
