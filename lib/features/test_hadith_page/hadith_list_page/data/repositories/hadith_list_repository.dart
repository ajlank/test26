import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_detail_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_grade_entity.dart';
import 'package:one_ummah/features/test_hadith_page/hadith_list_page/domain/repositories/hadith_list_repository_interface.dart';

class HadithListRepository implements IHadithListRepository {
  @override
  List<HadithDetailEntity> getHadiths() {
    return [
      HadithDetailEntity(
        chapterId: 1,
        sectionId: 1,
        hadithId: 1,
        narrator: "Narrated By 'Alqama bin Waqqas Al-Laithi:",
        content:
            'I heard \'Umar bin Al-Khattab on the pulpit saying, "I heard Allah\'s Messenger (pbuh) saying, \'The reward of deeds depends upon the intentions and every person will get the reward according to what he has intended.\'"',
        arabicText:
            'حَدَّثَنَا حُمَيْدُ بْنُ مَسْعَدَةَ، حَدَّثَنَا حَمَّادُ بْنُ زَيْدٍ، عَنْ ثَابِتٍ، عَنْ أَنَسٍ، قَالَ قَالَ رَسُولُ اللَّهِ صلى الله عليه وسلم ‏ "‏ إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ ‏"‏ ‏.',
        bookName: 'Sahih Bukhari',
        bookNameEn: 'Bukhari',
        colorCode: '#37B086',
        grade: const HadithGradeEntity(
          id: 1,
          nameBn: 'সহীহ হাদিস',
          nameEn: 'Sahih Hadith',
          colorHex: '#37B086',
        ),
      ),
      HadithDetailEntity(
        chapterId: 1,
        sectionId: 1,
        hadithId: 2,
        narrator: "Narrated By 'Aisha:",
        content:
            'Al-Harith bin Hisham asked Allah\'s Messenger (pbuh) "O Allah\'s Messenger (pbuh)! How is the Divine Inspiration revealed to you?" Allah\'s Messenger (pbuh) replied, "Sometimes it is (revealed) like the ringing of a bell, this form of Inspiration is the hardest of all and then this state passes off after I have grasped what is inspired."',
        arabicText:
            'حَدَّثَنَا عَبْدُ اللَّهِ بْنُ يُوسُفَ، قَالَ أَخْبَرَنَا مَالِكٌ، عَنْ هِشَامِ بْنِ عُرْوَةَ، عَنْ أَبِيهِ، عَنْ عَائِشَةَ أُمِّ الْمُؤْمِنِينَ، أَنَّ الْحَارِثَ بْنَ هِشَامٍ، سَأَلَ رَسُولُ اللَّهِ صلى الله عليه وسلم فَقَالَ يَا رَسُولُ اللَّهِ كَيْفَ يَأْتِيكَ الْوَحْيُ',
        bookName: 'Sahih Bukhari',
        bookNameEn: 'Bukhari',
        colorCode: '#37B086',
        grade: const HadithGradeEntity(
          id: 1,
          nameBn: 'সহীহ হাদিস',
          nameEn: 'Sahih Hadith',
          colorHex: '#37B086',
        ),
      ),
      HadithDetailEntity(
        chapterId: 1,
        sectionId: 1,
        hadithId: 3,
        narrator: "Narrated By 'Aisha:",
        content:
            'The commencement of the Divine Inspiration to Allah\'s Messenger (pbuh) was in the form of good dreams which came true like bright day light, and then the love of seclusion was bestowed upon him. He used to go in seclusion in the cave of Hira where he used to worship(Allah alone) continuously for many days before his desire to see his family.',
        arabicText:
            'حَدَّثَنَا يَحْيَى بْنُ بُكَيْرٍ، قَالَ حَدَّثَنَا اللَّيْثُ، عَنْ عُقَيْلٍ، عَنِ ابْنِ شِهَابٍ، عَنْ عُرْوَةَ بْنِ الزُّبَيْرِ، عَنْ عَائِشَةَ أُمِّ الْمُؤْمِنِينَ أَنَّهَا قَالَتْ أَوَّلُ مَا بُدِئَ بِهِ رَسُولُ اللَّهِ صلى الله عليه وسلم مِنَ الْوَحْيِ الرُّؤْيَا الصَّالِحَةُ فِي النَّ옴ِ',
        bookName: 'Sahih Bukhari',
        bookNameEn: 'Bukhari',
        colorCode: '#37B086',
        grade: const HadithGradeEntity(
          id: 1,
          nameBn: 'সহীহ হাদিস',
          nameEn: 'Sahih Hadith',
          colorHex: '#37B086',
        ),
      ),
    ];
  }
}
