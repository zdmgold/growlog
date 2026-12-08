import 'package:flutter_test/flutter_test.dart';
import 'package:growlog/services/script_check.dart';

void main() {
  const fixed = 'IS_PLANT: yes\nLATIN: Musa paradisiaca\nCONFIDENCE: High\nHEALTH: Healthy\nSEVERITY: None\n'
      'WATER_DAYS: 3\nFERTILIZE_DAYS: 30\nLIGHT: Direct sun\n';

  test('Korean with English and Chinese words is flagged (the sample from the Groq run)', () {
    const bad = 'SPECIES: 바나나\nSUMMARY: 건강한 녹 birch색을 띠고 있습니다.\nTREATMENT:\n1. 물logged 상태가 되지 않도록 배수를检查하십시오\n';
    expect(ScriptCheck.foreignScore(fixed + bad, 'Korean'), greaterThan(0));
  });

  test('clean Korean is not flagged, even with English fixed lines and a Latin name', () {
    const ok = 'SPECIES: 바나나\nSUMMARY: 이 식물은 Musa paradisiaca 로 보이며 건강합니다.\nISSUE: 없음\n';
    expect(ScriptCheck.foreignScore(fixed + ok, 'Korean'), 0);
  });

  test('Japanese with a Chinese sentence is flagged; clean Japanese with kanji is not', () {
    expect(ScriptCheck.foreignScore('TREATMENT:\n1. 不需要处理\n2. 根系和菌丝体之间的正常共生关系を維持するため特別の対策は不要です', 'Japanese'),
        greaterThan(0));
    expect(
        ScriptCheck.foreignScore('SUMMARY: 太陽の下で鮮やかな緑の葉を茂らせている、非常に健康な状態の植物です。\nTREATMENT:\n1. 特別な対策は不要です', 'Japanese'),
        0);
  });

  test('Hindi with a stray Han character is flagged; clean Hindi is not', () {
    expect(ScriptCheck.foreignScore('SUMMARY: तस्वीर में मट्टी में लगे तंत्रिका状的 अलोवेरा', 'Hindi'), greaterThan(0));
    expect(ScriptCheck.foreignScore('SUMMARY: तस्वीर में अलोवेरा के कई टुकड़े देखे जा सकते हैं।', 'Hindi'), 0);
  });

  test('German, French, Spanish and Portuguese flag any other script and accept their own accents', () {
    expect(ScriptCheck.foreignScore('SUMMARY: Die Pflanze ist gesund 检查', 'German'), greaterThan(0));
    expect(ScriptCheck.foreignScore('SUMMARY: Die Pflanze ist gesund und zeigt üppiges Wachstum. Äste und Blüten sind kräftig.', 'German'), 0);
    expect(ScriptCheck.foreignScore('SUMMARY: Le bananier présente des feuilles larges. Être à l’abri du soleil.', 'French'), 0);
    expect(ScriptCheck.foreignScore('SUMMARY: La planta está sana. ¿Riego? Sí.', 'Spanish'), 0);
    expect(ScriptCheck.foreignScore('SUMMARY: A figueira está saudável, não há pragas.', 'Portuguese'), 0);
  });

  test('English is flagged only for other scripts', () {
    expect(ScriptCheck.foreignScore('SUMMARY: A healthy banana plant in bright light.', 'English'), 0);
    expect(ScriptCheck.foreignScore('SUMMARY: A healthy plant 건강', 'English'), greaterThan(0));
  });

  test('Arabic and Hebrew accept their own script plus Latin names, and flag other scripts', () {
    expect(ScriptCheck.foreignScore('SUMMARY: النبتة بصحة جيدة وهي من نوع Vernonia cinerea مع أزهار بيضاء', 'Arabic'), 0);
    expect(ScriptCheck.foreignScore('SUMMARY: النبتة بصحة جيدة 건강', 'Arabic'), greaterThan(0));
    expect(ScriptCheck.foreignScore('SUMMARY: צמחי האגבה נראים ירוקים Aloe barbadensis', 'Hebrew'), 0);
    expect(ScriptCheck.foreignScore('SUMMARY: צמחי האגבה 绿色', 'Hebrew'), greaterThan(0));
  });

  test('a name the person typed can be ignored for the SPECIES line only', () {
    const doc = 'SPECIES: my banana\nSUMMARY: 건강합니다.\n';
    expect(ScriptCheck.foreignScore(doc, 'Korean'), greaterThan(0));
    expect(ScriptCheck.foreignScore(doc, 'Korean', ignoreSpecies: true), 0);
  });

  test('the cleaner answer wins; on a tie a complete answer beats a cut-off one; otherwise keep the first', () {
    expect(ScriptCheck.preferSecond(firstScore: 5, firstCut: false, secondScore: 0, secondCut: false), isTrue);
    expect(ScriptCheck.preferSecond(firstScore: 2, firstCut: false, secondScore: 3, secondCut: false), isFalse);
    expect(ScriptCheck.preferSecond(firstScore: 2, firstCut: true, secondScore: 2, secondCut: false), isTrue);
    expect(ScriptCheck.preferSecond(firstScore: 2, firstCut: false, secondScore: 2, secondCut: true), isFalse);
    expect(ScriptCheck.preferSecond(firstScore: 2, firstCut: false, secondScore: 2, secondCut: false), isFalse);
  });
}
