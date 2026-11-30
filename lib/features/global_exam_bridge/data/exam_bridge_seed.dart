import '../domain/models/exam_bridge_models.dart';

class ExamBridgeSeed {
  static const List<BridgeReadingPassage> passages = [
    BridgeReadingPassage(
      id: 'rb_1',
      title: 'Urban Vertical Farming & Future Megacities',
      topicTag: 'AgTech • B1+/B2',
      text:
          'As global urban populations continue to expand, traditional agriculture faces mounting pressure from limited arable land and long-distance supply chains. Vertical farming—the practice of growing crops in vertically stacked layers inside controlled indoor environments—offers a promising alternative. By utilizing hydroponic nutrient solutions and precisely tuned LED lighting, indoor farms can operate year-round regardless of external weather conditions. Moreover, they consume up to 90 percent less water than conventional fields because moisture is captured and recirculated. Nevertheless, critics point out that high electricity demands for artificial lighting and climate control currently make vertical farms economically viable mainly for leafy greens and herbs rather than staple grains like wheat or rice.',
      keyVocabulary: [
        BridgeVocabItem(
          id: 'toefl_v_1',
          english: 'arable land',
          russian: 'пахотная земля',
          exampleSentence: 'Traditional agriculture faces pressure from limited arable land.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_2',
          english: 'economically viable',
          russian: 'экономически рентабельный',
          exampleSentence: 'Vertical farms are economically viable mainly for leafy greens.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_3',
          english: 'staple grains',
          russian: 'основные зерновые культуры',
          exampleSentence: 'Wheat and rice are considered staple grains worldwide.',
        ),
      ],
      questions: [
        BridgeReadingQuestion(
          prompt: '[TOEFL Inference] Why are staple grains rarely grown in vertical farms today?',
          format: InternationalExamTrack.toefl,
          options: [
            'They require too much water to recirculate',
            'High energy costs make their indoor production unprofitable',
            'LED lights prevent wheat and rice from germinating',
            'Consumers prefer only leafy greens from urban farms',
          ],
          correctIndex: 1,
          explanation:
              'В последнем предложении указано, что высокие затраты на электричество делают вертикальные фермы рентабельными в основном для зелени и трав, а не для основных зерновых.',
          explanationEn: 'The final sentence states that high electricity demands make vertical farms economically viable mainly for leafy greens rather than staple grains.',
        ),
        BridgeReadingQuestion(
          prompt: '[IELTS T/F/NG] Vertical farms completely eliminate the need for any water input.',
          format: InternationalExamTrack.ielts,
          options: ['TRUE', 'FALSE', 'NOT GIVEN'],
          correctIndex: 1,
          explanation:
              'FALSE: в тексте сказано "consume up to 90 percent less water" (потребляют на 90% меньше), а не полностью обходятся без воды.',
          explanationEn: 'FALSE: The passage states they consume up to 90% less water, not zero water.',
        ),
        BridgeReadingQuestion(
          prompt: '[IELTS T/F/NG] Most European governments already subsidize vertical farming projects.',
          format: InternationalExamTrack.ielts,
          options: ['TRUE', 'FALSE', 'NOT GIVEN'],
          correctIndex: 2,
          explanation:
              'NOT GIVEN: в тексте ничего не говорится о государственных субсидиях в Европе.',
          explanationEn: 'NOT GIVEN: European government subsidies are never mentioned in the text.',
        ),
      ],
    ),
    BridgeReadingPassage(
      id: 'rb_2',
      title: 'The Bioluminescent World of the Deep Ocean',
      topicTag: 'Marine Biology • B1+/B2',
      text:
          'Below a depth of 200 meters, sunlight fades into perpetual twilight, yet the deep ocean is far from dark. Roughly 76 percent of marine organisms living in the water column produce their own light through a chemical reaction called bioluminescence. Unlike incandescent bulbs, which waste most of their energy as heat, biological light is nearly 100 percent efficient. Deep-sea creatures deploy this living glow for diverse survival strategies: the anglerfish dangles a luminous lure to attract prey, while certain squid release glowing clouds to confuse predators before darting away. Other species use faint underside illumination—known as counter-illumination—to match the dim light filtering from above, effectively erasing their silhouette from predators lurking below.',
      keyVocabulary: [
        BridgeVocabItem(
          id: 'toefl_v_4',
          english: 'perpetual twilight',
          russian: 'вечные сумерки',
          exampleSentence: 'Below 200 meters, sunlight fades into perpetual twilight.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_5',
          english: 'deploy',
          russian: 'задействовать, применять',
          exampleSentence: 'Deep-sea creatures deploy this living glow for survival.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_6',
          english: 'lurking',
          russian: 'затаившийся',
          exampleSentence: 'Counter-illumination hides fish from predators lurking below.',
        ),
      ],
      questions: [
        BridgeReadingQuestion(
          prompt: '[TOEFL Vocabulary] The word "deploy" in the passage is closest in meaning to:',
          format: InternationalExamTrack.toefl,
          options: ['hide', 'utilize', 'imitate', 'abandon'],
          correctIndex: 1,
          explanation:
              'В контексте "deploy this living glow for diverse survival strategies" глагол deploy означает «использовать, применять» (utilize).',
          explanationEn: 'In "deploy this living glow for diverse survival strategies", deploy means to utilize or put to use.',
        ),
        BridgeReadingQuestion(
          prompt: '[IELTS T/F/NG] Bioluminescence generates less wasted heat than traditional incandescent bulbs.',
          format: InternationalExamTrack.ielts,
          options: ['TRUE', 'FALSE', 'NOT GIVEN'],
          correctIndex: 0,
          explanation:
              'TRUE: лампы накаливания теряют большую часть энергии в виде тепла, тогда как биологический свет эффективен почти на 100%.',
          explanationEn: 'TRUE: Incandescent bulbs waste most energy as heat, whereas bioluminescence is nearly 100% efficient.',
        ),
      ],
    ),
    BridgeReadingPassage(
      id: 'rb_3',
      title: 'Martian Lava Tubes as Future Astronaut Shelters',
      topicTag: 'Space Exploration • B2',
      text:
          'Building a permanent human base on Mars presents a major engineering obstacle: the planet lacks a thick atmosphere and a global magnetic field, leaving its surface exposed to hazardous cosmic radiation and extreme temperature swings. Rather than transporting heavy shielding materials from Earth, aerospace engineers propose utilizing natural underground caverns known as lava tubes. Formed billions of years ago when ancient volcanic rivers cooled on the outside while molten rock drained from within, these subterranean tunnels can span hundreds of meters in width. Their thick basalt roofs would naturally insulate astronauts from solar storms and micrometeorites, allowing habitats to be constructed from lightweight inflatable modules.',
      keyVocabulary: [
        BridgeVocabItem(
          id: 'toefl_v_7',
          english: 'hazardous',
          russian: 'опасный, вредный',
          exampleSentence: 'The Martian surface is exposed to hazardous cosmic radiation.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_8',
          english: 'subterranean',
          russian: 'подземный',
          exampleSentence: 'Subterranean tunnels can span hundreds of meters in width.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_9',
          english: 'insulate',
          russian: 'изолировать, защищать от перепадов',
          exampleSentence: 'Basalt roofs would naturally insulate astronauts from solar storms.',
        ),
      ],
      questions: [
        BridgeReadingQuestion(
          prompt: '[TOEFL Factual] How were Martian lava tubes originally created?',
          format: InternationalExamTrack.toefl,
          options: [
            'By giant asteroids impacting the polar ice caps',
            'When the outer crust of flowing lava hardened and the liquid interior drained away',
            'Through underground rivers eroding soft limestone rocks',
            'By robotic drills sent during early exploratory missions',
          ],
          correctIndex: 1,
          explanation:
              'В тексте сказано: "when ancient volcanic rivers cooled on the outside while molten rock drained from within".',
          explanationEn: 'The text explains they formed when volcanic rivers cooled on the outside while molten rock drained from within.',
        ),
        BridgeReadingQuestion(
          prompt: '[IELTS T/F/NG] Engineers plan to use inflatable modules inside the lava tubes.',
          format: InternationalExamTrack.ielts,
          options: ['TRUE', 'FALSE', 'NOT GIVEN'],
          correctIndex: 0,
          explanation:
              'TRUE: последнее предложение подтверждает, что базальтовые своды позволят строить базы из лёгких надувных модулей ("lightweight inflatable modules").',
          explanationEn: 'TRUE: The final sentence confirms habitats can be built from lightweight inflatable modules inside the tubes.',
        ),
      ],
    ),
    BridgeReadingPassage(
      id: 'rb_4',
      title: 'Artificial Intelligence & The Protein Folding Breakthrough',
      topicTag: 'AI & Biotech • B2',
      text:
          'Every biological process inside a living cell depends on proteins, whose specific functions are determined by their intricate three-dimensional shapes. For half a century, predicting how a linear chain of amino acids folds into a 3D structure required months or even years of expensive laboratory X-ray crystallography. In recent years, deep-learning models trained on known biological databases have transformed this field, accurately predicting the structures of over 200 million proteins in a matter of minutes. While experimental verification remains essential for designing new medicines, computational structural biology has dramatically accelerated research into antibiotic resistance and plastic-degrading enzymes.',
      keyVocabulary: [
        BridgeVocabItem(
          id: 'toefl_v_10',
          english: 'intricate',
          russian: 'сложный, замысловатый',
          exampleSentence: 'Functions of proteins are determined by their intricate 3D shapes.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_11',
          english: 'verification',
          russian: 'проверка, подтверждение',
          exampleSentence: 'Experimental verification remains essential for designing medicines.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_12',
          english: 'accelerated',
          russian: 'ускорил',
          exampleSentence: 'AI has dramatically accelerated research into new enzymes.',
        ),
      ],
      questions: [
        BridgeReadingQuestion(
          prompt: '[TOEFL Inference] What can be inferred about laboratory X-ray crystallography?',
          format: InternationalExamTrack.toefl,
          options: [
            'It is completely obsolete and no longer used in medicine',
            'It is much slower than modern deep-learning prediction models',
            'It can only analyze synthetic plastics rather than living cells',
            'It was invented after artificial intelligence databases',
          ],
          correctIndex: 1,
          explanation:
              'Лабораторный метод занимал месяцы или годы, тогда как модели глубокого обучения предсказывают структуры за минуты.',
          explanationEn: 'Laboratory crystallography took months or years, whereas deep-learning models predict structures in minutes.',
        ),
        BridgeReadingQuestion(
          prompt: '[IELTS T/F/NG] AI predictions have completely replaced the need for laboratory testing of new drugs.',
          format: InternationalExamTrack.ielts,
          options: ['TRUE', 'FALSE', 'NOT GIVEN'],
          correctIndex: 1,
          explanation:
              'FALSE: в тексте прямо указано, что экспериментальная проверка остаётся необходимой ("experimental verification remains essential").',
          explanationEn: 'FALSE: The passage explicitly notes that experimental verification remains essential.',
        ),
      ],
    ),
    BridgeReadingPassage(
      id: 'rb_5',
      title: 'Cognitive Demands of Competitive Esports',
      topicTag: 'Cognitive Science • B1+/B2',
      text:
          'Contrary to the stereotype that competitive video gaming is merely passive screen time, cognitive neuroscientists have found that elite esports athletes exhibit measurable enhancements in visual attention and rapid decision-making. During fast-paced matches, players routinely execute up to 300 precise keyboard and mouse actions per minute while simultaneously tracking multiple moving targets and communicating strategy with teammates. Brain imaging studies indicate strengthened neural pathways connecting visual processing regions with motor control centers. However, researchers caution that prolonged training without structured sleep and physical exercise quickly degrades reaction speed and increases mental fatigue.',
      keyVocabulary: [
        BridgeVocabItem(
          id: 'toefl_v_13',
          english: 'enhancements',
          russian: 'улучшения, усиления',
          exampleSentence: 'Athletes exhibit measurable enhancements in visual attention.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_14',
          english: 'simultaneously',
          russian: 'одновременно',
          exampleSentence: 'Players track targets while simultaneously communicating strategy.',
        ),
        BridgeVocabItem(
          id: 'toefl_v_15',
          english: 'degrades',
          russian: 'ухудшает, снижает',
          exampleSentence: 'Lack of sleep quickly degrades reaction speed.',
        ),
      ],
      questions: [
        BridgeReadingQuestion(
          prompt: '[TOEFL Main Idea] What is the main point of the passage?',
          format: InternationalExamTrack.toefl,
          options: [
            'Esports players should avoid physical exercise to protect their hands',
            'Competitive gaming trains specific cognitive skills, though recovery and fitness remain vital',
            'Brain imaging proves that video games cure mental fatigue',
            'Most neuroscientists recommend 300 actions per minute for all students',
          ],
          correctIndex: 1,
          explanation:
              'Текст балансирует два вывода: киберспорт развивает зрительное внимание и скорость решений, но без сна и спорта реакция падает.',
          explanationEn: 'The passage highlights cognitive enhancements in attention and decision-making, while cautioning that sleep and exercise remain vital.',
        ),
        BridgeReadingQuestion(
          prompt: '[IELTS T/F/NG] Elite esports players always score higher on school math exams than traditional athletes.',
          format: InternationalExamTrack.ielts,
          options: ['TRUE', 'FALSE', 'NOT GIVEN'],
          correctIndex: 2,
          explanation:
              'NOT GIVEN: про школьные экзамены по математике в тексте ничего не упоминается.',
          explanationEn: 'NOT GIVEN: School mathematics exams are not mentioned anywhere in the passage.',
        ),
      ],
    ),
  ];

  static const List<BridgeListeningTask> listeningTasks = [
    BridgeListeningTask(
      id: 'lt_toefl_1',
      title: 'Campus Conversation: Robotics Club Lab Access',
      examType: InternationalExamTrack.toefl,
      accentCode: 'en-US',
      transcript:
          'Hi Professor Miller, I am Alex from the junior robotics team. Our regional competition is next Friday, and we still need to calibrate our optical sensors. Could we get extended access to the engineering lab until 8 PM this week? Normally the lab closes at 5, so I can issue you a temporary student badge, provided one of our graduate assistants stays in the building to supervise.',
      question: 'Under what condition can Alex use the engineering lab until 8 PM?',
      options: [
        'If the competition is postponed until next month',
        'If a graduate assistant remains in the building to supervise',
        'If the team brings their own optical sensors from home',
        'If Alex pays a deposit for the student badge',
      ],
      correctIndex: 1,
      rationale:
          'Профессор разрешает выдать временный пропуск при условии ("provided"), что один из аспирантов останется в здании для присмотра.',
          rationaleEn: 'The professor agrees to issue a badge provided a graduate assistant stays in the building to supervise.',
    ),
    BridgeListeningTask(
      id: 'lt_ielts_1',
      title: 'Academic Orientation: University Library & Study Pods',
      examType: InternationalExamTrack.ielts,
      accentCode: 'en-GB',
      transcript:
          'Welcome to the North Wing Library. While the ground floor is designated for quiet individual reading, the second floor houses twelve soundproof group study pods. Students may reserve a pod online for up to two hours per day using their university email. Please note that food is strictly prohibited inside the pods, although bottled water with a secure cap is permitted.',
      question: 'What is the maximum daily booking time for a group study pod?',
      options: [
        'One hour',
        'Two hours',
        'Three hours',
        'Unlimited if booked by email',
      ],
      correctIndex: 1,
      rationale:
          'В британском объявлении чётко указано: "reserve a pod online for up to two hours per day".',
          rationaleEn: 'The announcement clearly states students may reserve a pod online for up to two hours per day.',
    ),
    BridgeListeningTask(
      id: 'lt_toefl_2',
      title: 'Astrophysics Mini-Lecture: Orbital Space Debris',
      examType: InternationalExamTrack.toefl,
      accentCode: 'en-US',
      transcript:
          'In low Earth orbit, even a tiny paint fleck traveling at twenty-eight thousand kilometers per hour carries the kinetic energy of a heavy bowling ball. Today, space agencies track over thirty thousand pieces of debris larger than ten centimeters. To prevent chain-reaction collisions known as Kessler syndrome, engineers are testing magnetic tethers and harpoon nets to drag defunct satellites back into the atmosphere where they burn up safely.',
      question: 'Why are engineers developing magnetic tethers and harpoon nets?',
      options: [
        'To capture asteroids rich in rare metals',
        'To remove inactive satellites and prevent orbital collisions',
        'To repair solar panels on active weather satellites',
        'To slow down the rotation of the International Space Station',
      ],
      correctIndex: 1,
      rationale:
          'В лекции объясняется, что эти технологии нужны для сведения старых спутников с орбиты и предотвращения цепных столкновений (синдрома Кесслера).',
          rationaleEn: 'The lecturer explains these tools drag defunct satellites into the atmosphere to prevent chain-reaction collisions.',
    ),
    BridgeListeningTask(
      id: 'lt_ielts_2',
      title: 'Museum Guide: Ancient Roman Aqueducts',
      examType: InternationalExamTrack.ielts,
      accentCode: 'en-GB',
      transcript:
          'Many visitors assume Roman aqueducts were primarily giant stone bridges. In reality, nearly eighty percent of their total length ran through underground rock tunnels, which protected the water supply from evaporation and enemy contamination. The famous arched bridges were constructed only where the water channel had to cross deep valleys while maintaining a precise, gentle downward slope.',
      question: 'According to the guide, why were most Roman aqueducts built underground?',
      options: [
        'Stone arches were too expensive for rural provinces',
        'Underground tunnels prevented evaporation and contamination',
        'Roman engineers did not know how to cross deep valleys',
        'Earthquakes frequently destroyed surface channels',
      ],
      correctIndex: 1,
      rationale:
          'Гид отмечает, что 80% акведуков проходило под землёй, чтобы защитить воду от испарения и загрязнения врагами.',
          rationaleEn: 'The guide notes nearly 80% ran underground to protect water from evaporation and enemy contamination.',
    ),
  ];

  static const List<BridgeSpeakingPrompt> speakingPrompts = [
    BridgeSpeakingPrompt(
      id: 'sp_toefl_1',
      examType: InternationalExamTrack.toefl,
      topic: 'TOEFL Independent Speaking (Task 1)',
      prompt:
          'Do you agree or disagree with the following statement? High school students should be required to learn a second foreign language before graduation. Use specific reasons and examples to support your opinion.',
      bulletPoints: [
        '15 seconds to prepare your thesis + 2 reasons',
        '45 seconds to speak clearly and continuously',
        'Aim for 1 clear position + 1 concrete example',
      ],
      prepSeconds: 15,
      speakSeconds: 45,
      usefulPhrases: [
        'Personally, I strongly believe that...',
        'First and foremost, learning an additional language...',
        'For instance, in my own school experience...',
        'Therefore, making it mandatory would benefit...',
      ],
    ),
    BridgeSpeakingPrompt(
      id: 'sp_ielts_1',
      examType: InternationalExamTrack.ielts,
      topic: 'IELTS Speaking Part 2 (Cue Card)',
      prompt: 'Describe a skill you learned outside of school that you found very useful.',
      bulletPoints: [
        'What the skill is and how you started learning it',
        'Who helped you or what resources you used',
        'How long it took to become confident',
        'And explain why this skill is valuable to you today',
      ],
      prepSeconds: 60,
      speakSeconds: 120,
      usefulPhrases: [
        'I would like to talk about a practical skill I picked up...',
        'What initially sparked my interest was...',
        'At first, I struggled with..., but gradually...',
        'Looking back, mastering this has given me...',
      ],
    ),
  ];

  static const List<BridgeWritingPrompt> writingPrompts = [
    BridgeWritingPrompt(
      id: 'wr_toefl_1',
      examType: InternationalExamTrack.toefl,
      title: 'TOEFL Academic Discussion',
      scenario:
          'Dr. Vance (Environmental Studies): Today we are discussing city transport. Should governments spend more money expanding high-speed bicycle lanes or improving electric public buses?\n\nMaya: I think electric buses help everyone, including elderly citizens and commuters traveling long distances in bad weather.\nLiam: True, but dedicated bike lanes are much cheaper to build and encourage daily physical exercise while cutting traffic congestion.',
      targetWords: 100,
      timerMinutes: 10,
      starterFrames: [
        'While both Maya and Liam raise valid points, I believe...',
        'Building on Liam’s argument about congestion...',
        'Furthermore, from an environmental perspective...',
        'Consequently, prioritizing ... would yield greater long-term benefits.',
      ],
      modelAnswer:
          'While both Maya and Liam raise valid points, I believe that governments should prioritize expanding electric public buses over bicycle lanes. Building on Maya’s argument, public transit is far more inclusive because it serves elderly residents, families with children, and commuters traveling across the city during winter or heavy rain. Furthermore, a single electric bus can replace dozens of private cars, which significantly reduces urban traffic congestion and carbon emissions. Although bicycle lanes promote healthy lifestyles, they remain seasonal in many climates. Consequently, investing in modern electric bus networks offers a more reliable and practical long-term solution for entire communities.',
    ),
    BridgeWritingPrompt(
      id: 'wr_ielts_1',
      examType: InternationalExamTrack.ielts,
      title: 'IELTS Task 2 Bridge Essay',
      scenario:
          'Some people believe that teenagers should focus exclusively on academic subjects at school, while others think practical life skills such as financial literacy and coding are equally important. Discuss both views and give your own opinion.',
      targetWords: 150,
      timerMinutes: 20,
      starterFrames: [
        'In recent years, there has been ongoing debate regarding...',
        'On the one hand, proponents of traditional academic subjects argue that...',
        'On the other hand, practical competencies such as coding...',
        'In conclusion, I firmly believe that a balanced curriculum...',
      ],
      modelAnswer:
          'In recent years, there has been ongoing debate regarding whether secondary schools should concentrate solely on traditional academic subjects or integrate practical life skills into the curriculum. On the one hand, proponents of academic focus argue that disciplines such as mathematics, literature, and science build critical thinking and prepare students for university admission. Without a strong theoretical foundation, teenagers may struggle in higher education. On the other hand, practical competencies such as coding and financial literacy are essential for navigating the modern economy. For instance, understanding personal budgeting prevents young adults from falling into debt, while basic programming enhances problem-solving across all careers. In conclusion, I firmly believe that a balanced curriculum combining core academic theory with applied life skills prepares teenagers most effectively for adult life.',
    ),
  ];
}
