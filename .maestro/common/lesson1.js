// Finds the right answer to the question on screen, from its text.
// The words, examples and questions are lesson 1 of assets/content/madinah1.json:
// change them here too when that lesson changes.
const words = [
  ["بَيْتٌ", "uy"],
  ["مَسْجِدٌ", "masjid"],
  ["بَابٌ", "eshik"],
  ["كِتَابٌ", "kitob"],
  ["قَلَمٌ", "qalam"],
  ["مِفْتَاحٌ", "kalit"],
  ["مَكْتَبٌ", "yozuv stoli"],
  ["سَرِيرٌ", "karavot"],
  ["كُرْسِيٌّ", "stul"],
  ["نَجْمٌ", "yulduz"],
  ["قَمِيصٌ", "ko'ylak"],
  ["طَبِيبٌ", "shifokor"],
  ["وَلَدٌ", "o'g'il bola"],
  ["طَالِبٌ", "talaba"],
  ["رَجُلٌ", "erkak"],
  ["تَاجِرٌ", "savdogar"],
  ["كَلْبٌ", "it"],
  ["قِطٌّ", "mushuk"],
  ["حِمَارٌ", "eshak"],
  ["حِصَانٌ", "ot"],
  ["جَمَلٌ", "tuya"],
  ["دِيكٌ", "xo'roz"],
  ["مُدَرِّسٌ", "o'qituvchi"],
  ["مِنْدِيلٌ", "ro'molcha"],
];
const sentences = [
  ["هٰذَا مَسْجِدٌ.", "Bu masjid."],
  ["مَا هٰذَا؟ هٰذَا مِفْتَاحٌ.", "Bu nima? Bu kalit."],
  ["مَا هٰذَا؟ هٰذَا مِنْدِيلٌ.", "Bu nima? Bu ro'molcha."],
  ["مَنْ هٰذَا؟ هٰذَا مُدَرِّسٌ.", "Bu kim? Bu o'qituvchi."],
  ["مَنْ هٰذَا؟ هٰذَا تَاجِرٌ.", "Bu kim? Bu savdogar."],
  ["أَهٰذَا كَلْبٌ؟ لَا، هٰذَا قِطٌّ.", "Bu itmi? Yo'q, bu mushuk."],
  ["أَهٰذَا حِصَانٌ؟ نَعَمْ، هٰذَا حِصَانٌ.", "Bu otmi? Ha, bu ot."],
  ["أَهٰذَا حِمَارٌ؟ لَا، هٰذَا جَمَلٌ.", "Bu eshakmi? Yo'q, bu tuya."],
  ["أَهٰذَا طَالِبٌ؟ نَعَمْ.", "Bu talabami? Ha."],
  ["أَهٰذَا كُرْسِيٌّ؟ لَا، هٰذَا مَكْتَبٌ.", "Bu stulmi? Yo'q, bu yozuv stoli."],
  ["هٰذَا نَجْمٌ.", "Bu yulduz."],
  ["مَنْ هٰذَا؟ هٰذَا رَجُلٌ.", "Bu kim? Bu erkak."],
];
const questions = [
  ["Qaysi savol odam haqida so'raydi?", "مَنْ هٰذَا؟"],
  ["\"Bu qalammi?\" qanday aytiladi?", "أَهٰذَا قَلَمٌ؟"],
  ["Bu so'z oxiridagi tanvin (-un) nimani bildiradi?", "noaniq (\"bir\")"],
  ["Bu gapda \"-dir\" (is) ni qaysi so'z bildiradi?", "Bunday so'z yo'q"],
  ["Bu kalit. To'g'ri javobni tanlang.", "لَا، هٰذَا مِفْتَاحٌ."],
];

// The screen reader text puts invisible direction marks around Arabic.
const screen = maestro.copiedText.replace(/[\u200E\u200F\u202A-\u202E\u2066-\u2069]/g, '');
const lines = screen.split('\n');
const exact = (s) => '[\u202A-\u202E]?' + s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&') + '[\u202A-\u202E]?';

output.kind = 'pick';
output.answer = '';
output.tiles = [];
const question = questions.find((q) => screen.includes(q[0]));
if (question) {
  output.answer = exact(question[1]);
} else if (screen.includes('Bu nimani anglatadi?')) {
  output.answer = exact(words.find((w) => lines.includes(w[0]))[1]);
} else if (screen.includes('arabchada qanday?')) {
  output.answer = exact(words.find((w) => screen.includes('"' + w[1] + '"'))[0]);
} else if (screen.includes('Tinglang va eshitganingizni tanlang')) {
  output.kind = 'listen';
} else if (screen.includes("So'zlarni tartib bilan qo'ying")) {
  output.kind = 'build';
  output.tiles = sentences.find((s) => lines.includes(s[1]))[0].split(' ').map(exact);
} else if (screen.includes('Ovoz chiqarib ayting')) {
  output.kind = 'speak';
} else if (screen.includes('Arabchada yozing')) {
  output.kind = 'write';
} else {
  throw new Error('Unknown question: ' + screen);
}
