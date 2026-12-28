import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/services/ai/ai_client.dart';

void main() {
  test('a reply-token limit is read from the provider and kept under it', () {
    const e = AiException('limit',
        status: 429,
        detail: 'Request too large for model `m` on output tokens per minute (OTPM): Limit 1000, Requested 2048.');
    expect(AiClient.replyCapFrom(e), 750);
  });

  test('other quota errors do not set a limit', () {
    const e = AiException('limit', status: 429, detail: 'Rate limit reached on requests per minute: Limit 30');
    expect(AiClient.replyCapFrom(e), isNull);
  });
}
