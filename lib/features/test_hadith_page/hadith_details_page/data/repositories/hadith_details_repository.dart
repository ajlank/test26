import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_details_page/domain/repositories/hadith_details_repository_interface.dart';

class HadithDetailsRepository implements IHadithDetailsRepository {
  @override
  List<HadithEntity> getHadiths() {
    return [
      HadithEntity(
        id: 1,
        name: 'Sahih Bukhari, Hadith 1',
        arabicText:
            'حَدَّثَنَا حُمَيْدُ بْنُ مَسْعَدَةَ، حَدَّثَنَا حَمَّادُ بْنُ زَيْدٍ، عَنْ ثَابِتٍ، عَنْ أَنَسٍ، قَالَ قَالَ رَسُولُ اللَّهِ صلى الله عليه وسلم ‏ "‏ إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ ‏"‏ ‏.',
        translation:
            'The reward of deeds depends upon the intentions and every person will get the reward according to what he has intended.',
        narrator: "Narrated by 'Umar bin Al-Khattab",
        reference: 'Sahih Bukhari 1',
        categoryId: 1,
        subcategoryId: 1,
        bookName: 'Sahih Bukhari',
        bookNameEn: 'Bukhari',
        colorCode: '#70BB65',
        grade: 'Sahih',
      ),
      HadithEntity(
        id: 2,
        name: 'Sahih Bukhari, Hadith 2',
        arabicText:
            'حَدَّثَنَا عَبْدُ اللَّهِ بْنُ يُوسُفَ، قَالَ أَخْبَرَنَا مَالِكٌ، عَنْ هِشَامِ بْنِ عُرْوَةَ، عَنْ أَبِيهِ، عَنْ عَائِشَةَ أُمِّ الْمُؤْمِنِينَ، أَنَّ الْحَارِثَ بْنَ هِشَامٍ، سَأَلَ رَسُولُ اللَّهِ صلى الله عليه وسلم فَقَالَ يَا رَسُولُ اللَّهِ كَيْفَ يَأْتِيكَ الْوَحْيُ',
        translation:
            'Aisha reported: Al-Harith bin Hisham asked Allah\'s Messenger (pbuh): "O Allah\'s Messenger (pbuh)! How is the Divine Inspiration revealed to you?" Allah\'s Messenger (pbuh) replied, "Sometimes it is (revealed) like the ringing of a bell, this form of Inspiration is the hardest of all and then this state passes off after I have grasped what is inspired."',
        narrator: "Narrated by 'Aisha",
        reference: 'Sahih Bukhari 2',
        categoryId: 1,
        subcategoryId: 1,
        bookName: 'Sahih Bukhari',
        bookNameEn: 'Bukhari',
        colorCode: '#70BB65',
        grade: 'Sahih',
      ),
    ];
  }
}
