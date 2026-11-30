# Text to Emoji API - Dart/Flutter Client

Text to Emoji converts plain text strings into matching emoji representations. Send any word or phrase and receive the corresponding emoji characters.

[![pub package](https://img.shields.io/pub/v/apiverve_texttoemoji.svg)](https://pub.dev/packages/apiverve_texttoemoji)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Text to Emoji API](https://apiverve.com/marketplace/texttoemoji?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_texttoemoji: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_texttoemoji/apiverve_texttoemoji.dart';

void main() async {
  final client = TexttoemojiClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'text': 'I am so excited to go to the lake and swim'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "emojis": [
      "👈🏾",
      "✨👏",
      "🔥👏🏽",
      "👊🏾💪🏾",
      "🔥🤙🏼",
      "🤌🏽🔥",
      "🤩👏🏻",
      "😁📚🙌",
      "😞",
      "👉🏽👈🏽"
    ],
    "matchedEmojis": [
      {
        "emoji": "👙",
        "name": "bikini",
        "match": "swim",
        "relevance": 0.584
      },
      {
        "emoji": "🛁",
        "name": "bathtub",
        "match": "lake",
        "relevance": 0.51
      },
      {
        "emoji": "🩱",
        "name": "one-piece swimsuit",
        "match": null,
        "relevance": 0.387
      },
      {
        "emoji": "🏊️",
        "name": "person swimming",
        "match": null,
        "relevance": 0.37
      }
    ]
  }
}
```

## API Reference

- **API Home:** [Text to Emoji API](https://apiverve.com/marketplace/texttoemoji?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/texttoemoji](https://docs.apiverve.com/ref/texttoemoji?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
