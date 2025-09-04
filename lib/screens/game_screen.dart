import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  final String mode;
  final String category;

  const GameScreen({required this.mode, required this.category, super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<String> questions;
  int currentIndex = 0;
  String? surpriseCategory;
  String? surpriseMode;

  final Map<String, Map<String, List<String>>> questionBank = {
    'Friends': {
      'Turn-Based': [
        'Sino sa atin ang pinaka-marupok?',
        'Kaninong bahay ang pinaka-madalas tambayan?',
        'Most likely to be late sa meet-up?',
        'May group secret ba tayo na hindi alam ng iba?',
        'Naka-away mo na ba ang kahit sino sa group?',
        'Describe our barkada in one word.',
        'Sinong pinaka-mabilis ma-in love?',
        'Craziest thing we did together?',
        'Saan niyo gustong mag-road trip next?',
        'Sino ang “mommy/daddy” ng group?',
        'First impression mo sa barkada?',
        'Pinaka-funny memory natin?',
        'Best trip na napuntahan natin together?',
        'If magkakabusiness ang group, anong klaseng business?',
        'Kaninong advice ang pinaka-pinapakinggan mo?',
        'Anong inside joke lang natin naiintindihan?',
        'Who’s the peacemaker sa group?',
        'Kaninong phone ang laging lowbat?',
        'Kung magiging title ng movie ang friendship natin, ano?',
        'Anong song ang anthem ng friendship niyo?',
         'Ano ang pinakamasakit na sinabi sa’yo ng kaibigan mo?',
        'Kailan mo naramdaman na iniwan ka ng mga taong inaasahan mo?',
        'Anong pagkakamali mo noon ang hanggang ngayon ay hindi mo pa rin mapatawad ang sarili mo?',
        'May kaibigan ka bang hindi mo na kinausap ulit? Bakit?',
        'Anong ugali ng isang kaibigan ang hindi mo talaga matanggap?',
        'Nasaktan ka na ba ng kaibigan mo pero hindi mo sinabi sa kanya?',
        'Naramdaman mo na bang naiinggit ka sa kaibigan mo? Bakit?',
        'Kailan ka huling nagkunwaring okay ka lang sa harap ng kaibigan mo?',
        'Ano ang pinaka-toxic na friendship na naranasan mo?',
        'Sa mga kaibigan mo ngayon, sino ang hindi mo na siguro makakasama sa future?',
      ],
      'Open Mic': [
        'Kwento mo yung pinaka-wild na lakad niyo as a group.',
        'How did you meet the group?',
        'Bakit special sa’yo ang barkada na ’to?',
        'Paano niyo nasosolve ang conflict as a group?',
        'Kung isa kang trait ng barkada mo, ano ka?',
        'What’s your most unforgettable barkada memory?',
        'Describe your role in the group.',
        'What’s something you’ve learned from them?',
        'Most meaningful convo niyo?',
        'What makes your barkada unique?',
        'When do you feel most supported by the group?',
        'Anong tawagan niyo na weird pero cute?',
        'Paano kayo nagkakabati after tampuhan?',
        'What keeps you together despite challenges?',
        'Anong trip niyo na plano pero di natuloy?',
        'Anong barkada tradition niyo?',
        'Best group food trip ever?',
        'What’s something you want to do with them soon?',
        'How has this friendship changed you?',
        'Sa lahat ng barkada mo, bakit sila ang pinaka-special?',
      ],
      'Game Mode': [
        'Mag-act out ng group memory!',
        'Mag-drawing ng inside joke niyo.',
        'I-mimic ang isa sa barkada. Hulaan ng iba kung sino!',
        'Act as “pinaka-tamad sa GC”',
        'Drawing ng future tambayan niyo.',
        'I-reenact ang pinaka-cringey convo niyo.',
        'Mag-sketch ng group member using non-dominant hand!',
        'Act out kung paano magalit si [pangalan ng kaibigan].',
        'Charades ng isang lakad niyo!',
        'Do a Tiktok dance bilang barkada!',
        'Magtanong sa isa’t isa ng fast talk!',
        'Mamili ng most likely question, explain!',
        'Draw your barkada logo!',
        'I-drawing ang most iconic moment niyo.',
        'Act like your group when in traffic.',
        'Quick pose: group picture!',
        'Act your group on a horror trip!',
        'Role-play planning a trip.',
        'Gayahin ang pinaka-arte sa grupo!',
        'Act your “wala sa sarili” barkada moment!',
      ],
      'Connection Booster': [
        'What makes this friendship worth keeping?',
        'Describe your barkada in 3 emotions.',
        'When did you feel most loved by the group?',
        'How did your friendship survive tough times?',
        'What values did you learn from them?',
        'What do you fear losing in this friendship?',
        'Share one regret with the group.',
        'What do you wish the group knew about you?',
        'When was the last time you cried with the group?',
        'How does the group help you grow?',
        'Describe your friendship as a journey.',
        'One moment you’ll never forget.',
        'Anong support ang pinaka-valuable from them?',
        'How do you resolve misunderstandings?',
        'How has this group shaped your mindset?',
        'What’s something you’ve never said but wanted to?',
        'If may isa kang message for them, ano?',
        'What’s one wish for your group’s future?',
        'How do you express love sa barkada?',
        'Who inspired you the most in the group?',
      ],
      'Dirty Mode': [
        'Kanino ka pinaka-komportableng maghubad? Joke lang... o hindi?',
        'Naka-kiss ka na ba sa isa sa barkada?',
        'Sino ang pinaka-wild sa inuman?',
        'Naging crush mo ba ang isang friend before?',
        'Nagka-FUBU ba sa group? Spill or skip!',
        'Have you seen any groupmate na naka-underwear lang?',
        'Sinong pinaka-madaming landi stories?',
        'May friend ba na “magaling daw”? Confirm?',
        'Have you ever thought of doing it with a friend?',
        'Pinaka-bold dare na ginawa niyo?',
        'Sino ang pinaka-NSFW na ka-chat?',
        'May nangyari na ba sa trip na hindi niyo inaamin?',
        'Who sends the most suggestive memes?',
        'Have you flirted with someone’s ex?',
        'Sinong nagtatago ng dirty secret?',
        'Sino ang “horny friend” ng group?',
        'Have you ever fantasized about a friend?',
        'Craziest drunk night with group?',
        'May nabulabog na ba kayong motel staff? 😳',
        'What’s one secret you’re hiding from the group?',
      ],
  'Dare or Drink': [
    'Dare: Tawagin ang crush mo ngayon sa telepono at sabihin “Hi!” lang. 😅',
    'Drink: Inom kapag na-shame mo na ang barkada sa public.',
    'Dare: Mag-send ng funny selfie sa group chat.',
    'Drink: Inom kapag nakalimutan mo ang birthday ng isa sa barkada.',
    'Dare: I-tag sa social media yung pinaka-close mong friend at sabihin bakit siya special.',
    'Drink: Inom kapag nakatulog ka sa klase o meeting na kasama ang barkada.',
    'Dare: I-text ang ex mo ng “Kumusta ka na?”',
    'Drink: Inom kapag nakalimutan mong bayaran yung utang mo sa friend.',
    'Dare: Kumanta ng isang kanta sa gitna ng group hangout.',
    'Drink: Inom kapag hindi mo pa nasabi sa barkada kung sino talaga ang crush mo.',
    'Dare: Maglakad palibot ng bahay habang nagte-text ng love message sa friend mo.',
    'Drink: Inom kapag nainis ka sa isang friend pero hindi mo sinabi.',
    'Dare: I-post sa social media ang pinaka-kakaibang picture mo kasama ang barkada.',
    'Drink: Inom kapag na-bullied ka ng barkada kahit konti lang.',
    'Dare: Magbigay ng hug sa pinakamalapit na friend sa’yo ngayon.',
    'Drink: Inom kapag hindi ka sumipot sa group event na huli mong sinabi.',
    'Dare: Magbigay ng compliment sa isang friend sa loob ng 30 seconds.',
    'Drink: Inom kapag nag-away kayo ng barkada dati pero inayos niyo agad.',
    'Dare: I-send ang pinaka-walang kwentang message sa friend mo ngayon.',
    'Drink: Inom kapag hindi mo kaya tumigil tumawa sa inside joke ng barkada.',
  ],
    },
    'Family': {
  'Turn-Based': [
    'Sino sa pamilya ang pinaka-maingay? 📢',
    'Anong family tradition ang favorite mo? 🎉',
    'Sino ang laging late sa family gatherings? ⏰',
    'Anong paborito mong ulam kapag may handaan? 🍲',
    'Sino ang pinaka-masipag sa bahay? 🧹',
    'Ano ang pinaka-memorable nating bonding moment? ❤️',
    'Sino ang laging nagbibiro sa family? 🤡',
    'Ano ang paborito mong laro noong bata ka? 🏸',
    'Sino ang laging may dalang pagkain? 🍩',
    'Anong family trip ang hindi mo malilimutan? 🚗',
    'Sino ang pinaka-mahilig sa kwento ng pamilya? 📖',
    'Ano ang pinaka-funny na nangyari sa family reunion? 😂',
    'Sino ang pinaka-maasikaso sa mga bata? 👶',
    'Ano ang pinaka-paborito mong holiday memory? 🎄',
    'Sino ang mahilig magluto sa pamilya? 🍳',
    'Ano ang gusto mong gawin sa next family reunion? 🎊',
    'Sino ang palaging may dala ng camera? 📷',
    'Ano ang family motto natin? 💬',
    'Sino ang pinaka-mahilig sa sports sa pamilya? ⚽',
    'Anong lessons ang natutunan mo sa pamilya? 📚',
  ],
  'Open Mic': [
    'Ano ang pinakapaborito mong childhood memory kasama ang pamilya? 👶',
    'Paano niyo nilalabanan ang mga tampuhan sa pamilya? 💥',
    'Ano ang pinaka-importanteng bagay na natutunan mo sa pamilya? 💖',
    'Sino sa pamilya ang pinaka-mahirap kausap? 😅',
    'Anong family recipe ang gusto mong matutunan? 🍽️',
    'Paano mo ipinapakita ang pagmamahal mo sa pamilya? ❤️',
    'Ano ang mga pinapahalagahan niyong values sa pamilya? 🙏',
    'Ano ang mga tradisyon niyo sa holidays? 🎉',
    'Sino ang pinaka-memorable na miyembro ng pamilya para sa’yo? 🌟',
    'Ano ang ginagawa niyo tuwing weekend bilang pamilya? 🏡',
    'Ano ang pinakamahalagang aral na ibinigay ng pamilya sa’yo? 📚',
    'Paano niyo ipinagdiriwang ang tagumpay sa pamilya? 🥳',
    'Ano ang mga pangarap mo para sa pamilya mo? 🌈',
    'Sino ang pinaka-malambing sa pamilya? 🤗',
    'Paano mo gustong mapabuti ang relasyon sa pamilya? 💬',
    'Ano ang pinaka-challenging na nangyari sa pamilya niyo? ⚠️',
    'Ano ang mga masasayang kwento tungkol sa pamilya? 📖',
    'Sino ang pinaka-maaasahan sa pamilya? 💪',
    'Paano niyo nilalagpasan ang mga problema bilang pamilya? 🛡️',
    'Ano ang gusto mong sabihin sa pamilya mo ngayon? 💌',
  ],
  'Game Mode': [
    'I-mimic ang paborito mong family member! 👨‍👩‍👧‍👦',
    'Mag-drawing ng bahay ng pamilya natin! 🏠',
    'Gumawa ng funny face na parang family reunion! 🤪',
    'Act out ang family dinner scene! 🍽️',
    'Ikwento ang pinaka-weird na nangyari sa family trip! 🚌',
    'Charades: Ipakita ang family pet! 🐕',
    'Mag-drawing ng family logo! 🎨',
    'I-mimic ang family member na laging late! ⏰',
    'Gumawa ng pose na parang family photo! 📸',
    'Sabihin ang paborito mong family joke! 😂',
    'I-act out ang pinaka-embarrassing family moment! 😳',
    'Mag-drawing ng paborito mong family vacation spot! 🌴',
    'I-mimic ang family member na laging may kwento! 🗣️',
    'Gumawa ng silly pose para sa pamilya! 🤡',
    'Sabihin ang paborito mong family tradition! 🎉',
    'I-act out ang pinaka-memorable family gathering! 🎊',
    'Gumawa ng drawing ng paborito mong pagkain sa bahay! 🍲',
    'Charades: Ipakita ang family chore na ayaw mo! 🧹',
    'I-mimic ang family member na laging nagtutulungan! 🤝',
    'Gumawa ng pose bilang pamilya sa vacation! 🏖️',
  ],
  'Connection Booster': [
    'Ano ang pinaka-importanteng natutunan mo mula sa pamilya? ❤️',
    'Paano mo gustong ipakita ang pagmamahal sa pamilya? 💕',
    'Ano ang pinaka-challenging na nangyari sa pamilya at paano niyo ito nalampasan? 💪',
    'Ano ang mga values na gusto mong ipasa sa susunod na henerasyon? 🌱',
    'Ano ang pinakamahalagang alaala mo kasama ang pamilya? 🕰️',
    'Paano mo gustong mapabuti ang relasyon mo sa pamilya? 🤗',
    'Ano ang mga pangarap mo para sa pamilya mo? 🌈',
    'Ano ang mga tradisyon na gusto mong panatilihin sa pamilya? 🎉',
    'Sino ang pinaka-maimpluwensyang miyembro ng pamilya para sa’yo? 🌟',
    'Ano ang gusto mong sabihin sa pamilya mo na madalas hindi mo nasasabi? 💌',
    'Ano ang mga aral sa buhay na natutunan mo mula sa pamilya? 📚',
    'Paano ka tumutulong sa pamilya sa mga mahihirap na panahon? 🛡️',
    'Ano ang pinaka-malambing mong alaala kasama ang pamilya? 🤗',
    'Ano ang pinakamahalagang bagay para sa’yo sa pamilya? 🏡',
    'Paano niyo pinagdiriwang ang mga tagumpay bilang pamilya? 🥳',
    'Ano ang gusto mong gawin para mas maging matibay ang pamilya? 🤝',
    'Ano ang gusto mong iparating sa pamilya mo ngayon? 💬',
    'Ano ang mga pangarap mo bilang bahagi ng pamilya? 🌟',
    'Paano mo ipinapakita ang pag-aalaga sa bawat isa sa pamilya? ❤️',
    'Ano ang pinaka-nakaka-inspire na kwento ng pamilya niyo? 📖',
  ],
  'Dirty Mode': [
    'Sino sa pamilya ang mahilig magpatawa? 😜 (Innocent question ha!)',
    'Ano ang pinaka-awkward na nangyari sa family gathering? 🙈',
    'May family secret ba na gustong malaman ng iba? 🤫',
    'Sino ang mahilig mag-flirt sa pamilya? 😉',
    'Ano ang pinaka-corny na joke ng family member? 😅',
    'May nagulat ka na bang nakitang kakaiba sa pamilya? 😳',
    'Sino ang laging may crush sa pamilya? 😍',
    'Ano ang pinaka-kilig na moment mo sa pamilya? 💓',
    'May nahuli ka na bang family member na may weird habit? 🤭',
    'Sino ang pinaka-maingay sa family chat? 📱',
    'Ano ang pinaka-awkward na regalo na natanggap mo sa pamilya? 🎁',
    'May family member ba na laging late sa family event? ⏰',
    'Ano ang pinaka-memorable na away sa pamilya? 😡',
    'May na-experience ka na bang family prank? 😆',
    'Sino ang family member na mahilig sumali sa karaoke? 🎤',
    'Ano ang pinaka-sekreto na gusto mong itago sa pamilya? 🤐',
    'Sino ang family member na laging nagkokomento sa mga love life mo? 😏',
    'May nakitang kakaibang gamit sa bahay? 😲',
    'Sino ang pinaka-maingay kapag may bisita? 🗣️',
    'Ano ang pinaka-kapansin-pansing pagbabago sa pamilya mo? 🔄',
  ],
  'Dare or Drink': [
    'Kumanta ka ng favorite family song! 🎤',
    'Sabihin ang pinaka-awkward na family moment mo! 😳',
    'Maglakad ng paikot sa bahay ng tatlong beses! 🚶‍♂️',
    'Magpanggap na lolo o lola! 👵👴',
    'Magbigay ng compliment sa family member! 😊',
    'Ikwento ang pinaka-funny na nangyari sa family gathering! 😂',
    'Tumawa ng malakas ng 10 segundo! 😂',
    'Ipakita ang pinaka-weird na family dance move! 💃',
    'Humingi ng hug sa family member! 🤗',
    'Sabihin ang paborito mong pagkain sa bahay! 🍲',
    'Maglakad ng paatras ng 5 steps! 🚶‍♀️',
    'Sabihin ang favorite family tradition! 🎉',
    'Gumawa ng silly face! 😜',
    'Kumain ng something spicy! 🌶️',
    'Sabihin ang isang sikreto mo! 🤫',
    'I-mimic ang family member na pinaka-maingay! 📢',
    'Humingi ng tawad sa family member! 🙏',
    'Mag-share ng pinaka-embarrassing family moment! 😳',
    'Maglakad na parang paborito mong hayop! 🐒',
    'Sabihin ang paborito mong childhood memory! 👶',
  ],
},
  'Couple': {
    'Turn-Based': [
      'Sino sa inyo ang mas madalas malate sa date?',
      'Ano ang pinaka-memorable moment natin bilang couple?',
      'Ano ang favorite mong gawin namin together?',
      'Sino ang laging nagpapasaya ng relasyon?',
      'Ano ang pinaka-nakakatawang nangyari sa atin?',
      'Paano tayo nagkakaayos kapag may tampuhan?',
      'Ano ang paborito mong pagkain na lagi nating kinakain?',
      'Ano ang pinaka-romantikong ginawa ko para sa’yo?',
      'Ano ang pinaka-masakit na napagdaanan natin?',
      'Sino ang mas sweet sa relasyon?',
      'Anong habit ko ang gusto mong baguhin?',
      'Ano ang pinaka-gusto mong gawin kapag magkasama tayo?',
      'Ano ang pangarap natin bilang couple?',
      'Sino ang mas mahilig mag-surprise?',
      'Ano ang pinaka-unique sa relasyon natin?',
      'Ano ang pinakadelikadong bagay na pinagdaanan natin?',
      'Ano ang gustong gawin mo sa anniversary natin?',
      'Sino ang mas mahilig mag-text?',
      'Ano ang pinaka-importanteng aral sa relasyon natin?',
      'Ano ang unang paborito mong naalala sa akin?',
    ],
    'Open Mic': [
      'Ano ang pinakagusto mong sabihin sa akin ngayon?',
      'Paano mo feel ang relasyon natin lately?',
      'Ano ang mga bagay na gusto mong subukan natin together?',
      'Ano ang pinaka-challenging part ng pagiging magkasama?',
      'Paano mo ipinapakita ang pagmamahal mo sa akin?',
      'Ano ang mga simple pero meaningful moments natin?',
      'Anong mga surprises ang gusto mong gawin ko sayo?',
      'Ano ang dream date mo?',
      'Ano ang mga pinakagusto mong gawin sa akin?',
      'Ano ang hinahanap mo sa isang relasyon?',
      'Ano ang pinakamahalagang bagay sa relasyon natin?',
      'Paano mo gustong ipagdiwang ang mga milestones natin?',
      'Ano ang mga future plans mo para sa atin?',
      'Ano ang pinaka-mahirap na challenge na napagdaanan natin?',
      'Ano ang mga bagay na nagpapasaya sa’yo sa akin?',
      'Ano ang mga bagay na gusto mong baguhin sa sarili ko?',
      'Ano ang mga pangarap mo para sa ating dalawa?',
      'Paano mo nilalabanan ang mga misunderstandings natin?',
      'Ano ang pinaka-memorable trip natin?',
      'Ano ang mga bagay na gusto mong malaman ko pa tungkol sa’yo?',
    ],
    'Game Mode': [
      'I-imitate mo ako ng 10 seconds, hulaan ko!',
      'Mag-act out ng first date natin!',
      'Gumawa ng love letter for me in 30 seconds!',
      'Charades: ipakita ang paborito nating movie scene!',
      'I-draw ang ideal vacation natin!',
      'I-mimic ang reaction mo sa unang meeting natin!',
      'Act out ang pinaka-kakaibang bagay na ginawa natin together!',
      'Sabihin ang pinaka-romantikong linya na nakuha mo from me!',
      'Draw the funniest moment natin!',
      'I-act out ang pinaka-nakakatawang away natin!',
      'Role-play ng “apology scene” pag nag-away tayo!',
      'Gumawa ng love song title para sa relasyon natin!',
      'I-pretend na crush mo ako ulit!',
      'I-act out kung paano tayo nagkakilala!',
      'Gumawa ng pose for a couple photo!',
      'Charades: ipakita ang paborito nating pagkain!',
      'Draw ang pinaka-memorable date natin!',
      'I-act ang reaction ko pag na-late ka!',
      'I-mimic ang isa sa mga paborito nating inside jokes!',
      'Acting challenge: Ipakita ang pinakamasaya nating moment!',
    ],
    'Connection Booster': [
      'Ano ang pinaka-importanteng bagay na natutunan mo sa relasyon natin?',
      'Paano mo ipinapakita ang pagmamahal sa araw-araw?',
      'Ano ang pinakamahalagang pangako mo sa akin?',
      'Ano ang pinaka-nakakakilig na moment natin?',
      'Ano ang iyong pangarap para sa atin?',
      'Ano ang gusto mong baguhin sa relasyon natin para mas maging masaya?',
      'Paano natin mas mapapalalim ang koneksyon natin?',
      'Ano ang paborito mong memory natin?',
      'Ano ang mga bagay na nagpapalakas sa’yo sa relasyon?',
      'Paano natin haharapin ang future challenges?',
      'Ano ang pinaka-challenging pero napagtagumpayan natin?',
      'Ano ang gustong mong maramdaman sa relasyon natin?',
      'Ano ang nagpapasaya sa’yo sa akin?',
      'Ano ang gustong mong sabihin pero di mo pa nasasabi?',
      'Ano ang pinaka-mahalagang pangyayari sa relasyon natin?',
      'Paano tayo nag-grow bilang couple?',
      'Ano ang gusto mong gawin natin bilang bonding?',
      'Ano ang mga bagay na gusto mong malaman ko pa?',
      'Ano ang iyong paboritong love language?',
      'Ano ang pinakamasaya mong nadarama kapag kasama mo ako?',
      'Ano ang pinakamasakit na nasabi ko sa’yo?',
    'May pagkakataon bang naramdaman mong hindi kita iniintindi?',
    'Naisip mo na bang sumuko sa relasyon natin? Bakit?',
    'Anong issue sa atin ang palagi nating nilalampasan pero hindi nareresolba?',
    'May mga bagay ba akong ginagawa na hindi mo masabi sa akin na ayaw mo?',
    'Kailan mo naramdaman na parang mag-isa ka kahit magkasama tayo?',
    'May nagawa ba akong ikinahiya mo?',
    'Naiisip mo bang mas naging masaya ka sana kung ibang tao ang kasama mo?',
    'Sa tingin mo, ano ang pinakamahina nating parte bilang mag-partner?',
    'Ano ang pinakakinatatakutan mo tungkol sa relasyon natin?',
    ],
    'Dirty Mode': [
      'Anong pinaka-spicy na ginawa mo para sa akin?',
      'Sino ang mas madalas mag-init sa atin?',
      'Ano ang pinaka-kiliti moment natin?',
      'Ano ang pinaka-romantikong surprise mo?',
      'Na-try mo na bang gumawa ng secret fantasy ko?',
      'Ano ang pinaka-masayang nangyari sa kama?',
      'Ano ang favorite mong “foreplay” activity?',
      'Sino ang mas mahilig sa cuddles?',
      'Ano ang pinaka-panget na ginagawa mo pero nakakakilig?',
      'Ano ang pinaka-wild na napag-usapan natin?',
      'Sinong unang nagsimula ng kissing?',
      'Anong hugot mo sa sex life natin?',
      'Ano ang pinaka-bold na gusto mong gawin?',
      'Sino ang mas mahilig sa PDA?',
      'Anong paborito mong lingerie o undergarments?',
      'Ano ang pinaka-memorable na intimate moment natin?',
      'Sino ang mas marunong mag-flirt?',
      'Ano ang pinaka-spicy na text na na-send mo sa akin?',
      'Na-try mo na bang gumawa ng secret place para sa atin?',
      'Ano ang gusto mong i-explore pa sa relationship natin?',
    ],
  'Dare or Drink': [
    'Dare: Kiss me for 10 seconds without stopping.',
    'Drink: Kung hindi mo masagot itong tanong, inom ka.',
    'Dare: I-text ang crush mo dati at sabihin na miss mo siya.',
    'Drink: Inom kapag nahuli kang nag-stalk sa ex mo.',
    'Dare: Mag-share ng pinaka-secret mo sa akin.',
    'Drink: Inom kapag nahuli kang nag-arte sa akin.',
    'Dare: I-post sa social media ang pinaka-cheesy natin na picture.',
    'Drink: Inom kapag nakalimutan mo ang anniversary natin.',
    'Dare: Mag-say ng love confession gamit ang kanta.',
    'Drink: Inom kapag hindi mo pa nasabi “I love you” sa araw na ito.',
    'Dare: Maglakad palibot ng bahay habang nag-karaoke ng love song.',
    'Drink: Inom kapag tinawag mo akong masama sa loob mo kahit minsan lang.',
    'Dare: Mag-drawing ng portrait ko gamit ang hindi dominant na kamay mo.',
    'Drink: Inom kapag hindi mo kaya tumigil sa kakasmile habang kasama ako.',
    'Dare: Gumawa ng funny dance at ipakita sa akin.',
    'Drink: Inom kapag nag-text ka ng sweet message sa akin sa loob ng 1 minuto.',
    'Dare: Mag-send ng voice note na nagkukwento ng first date natin.',
    'Drink: Inom kapag nainis ka sa akin pero ayaw mong aminin.',
    'Dare: Ikwento ang pinaka-awkward na moment natin.',
    'Drink: Inom kapag hindi mo alam kung ano ang gusto mo sa susunod na date natin.',
  ],
    },
'Workmates': {
  'Turn-Based': [
    'Sino sa team ang pinaka-maaasahan sa deadline? 🔥',
    'Kaninong office desk ang pinaka-organized? 🧹',
    'Sino ang laging late sa meeting? ⏰',
    'Anong work habit ang gusto mong baguhin sa sarili mo? 🤔',
    'Kaninong trabaho ang pinaka-stressful? 😵',
    'Sino ang pinaka-paborito ng boss? 👑',
    'Anong project ang pinaka-memorable sa work? 📂',
    'Sino ang laging may good vibes sa opisina? 😄',
    'Kaninong kape ang laging nauubos? ☕️',
    'Sino ang pinaka-galing mag-multitask? 🤹‍♂️',
    'Anong work-related skill ang gusto mong matutunan? 📚',
    'Sino sa team ang laging nagbibigay ng jokes? 😂',
    'Paborito mong lunch spot kasama ang team? 🍴',
    'Sino ang pinaka-masipag mag-overtime? 🌙',
    'Ano ang pinaka-weird na nangyari sa office? 🤪',
    'Sino ang pinaka-maingay sa team chat? 📱',
    'Anong advice ang gusto mong marinig mula sa boss? 🗣️',
    'Sino ang team player na laging handang tumulong? 🤝',
    'Anong office ritual ang gusto mong gawin lagi? 🎉',
    'Sino ang pinaka-maabilidad sa tech stuff? 💻',
  ],
  'Open Mic': [
    'Paano mo inaalagaan ang work-life balance mo? ⚖️',
    'Ano ang pinakamasayang experience mo sa trabaho? 🎊',
    'Paano mo nilalabanan ang stress sa work? 😤',
    'Ano ang pinakamalaking challenge na na-overcome mo? 💪',
    'Sino ang pinaka-inspirasyon mo sa trabaho? 🌟',
    'Anong gusto mong baguhin sa work environment? 🏢',
    'Paano mo hinahandle ang conflicts sa team? 🤝',
    'Ano ang pinaka-proud ka na nagawa mo sa trabaho? 🏆',
    'Paano mo pinapa-motivate sarili sa work? 🚀',
    'Ano ang sikreto ng success mo sa team? 🤫',
    'Ano ang paborito mong parte ng daily work routine? ☀️',
    'Ano ang pinaka-kakaibang nangyari sa opisina? 😆',
    'Paano mo nakikita ang future ng career mo? 🔮',
    'Ano ang natutunan mo mula sa mga co-workers mo? 📖',
    'Sino ang pinaka-maaasahang ka-trabaho mo? 🤗',
    'Ano ang mga goals mo para sa team? 🎯',
    'Paano mo sinisiguro na productive ka araw-araw? 📅',
    'Ano ang pinaka-importanteng bagay na dapat malaman ng mga bagong empleyado? 📝',
    'Paano mo pinapalakas ang teamwork sa office? 🤜🤛',
    'Ano ang isa pang skill na gusto mong matutunan? 🎓',
  ],
  'Game Mode': [
    'Charades: I-guess ang favorite lunch ni [pangalan ng ka-team]. 🍱',
    'I-mimic ang pinaka-kahindik-hindik na boss moment. 😱',
    'Dare: Mag-impersonate ng isang team member for 30 seconds. 🎭',
    'Role-play ang isang office meeting na puno ng drama. 🎬',
    'Draw ang pinaka-weird na office gadget sa whiteboard. 🎨',
    'Act out ang pinaka-kakaibang araw sa opisina. 📅',
    'Charades: I-guess ang pinaka-paboritong coffee ng team. ☕️',
    'Dare: Mag-say ng “Good morning!” sa pinaka-seryoso sa team ng dramatic. 🎭',
    'Role-play ang team building activity na gusto mong gawin. 🏆',
    'Draw ang office pet or mascot (kung meron). 🐾',
    'Act out ang pinaka-boring na meeting ever. 😴',
    'Charades: I-guess ang pinaka-paboritong work gadget. 💻',
    'Dare: Mag-send ng funny office meme sa team chat. 😂',
    'Role-play ang pagharap sa deadline last minute. ⏳',
    'Draw ang dream office setup mo. 🖥️',
    'Act out ang reaction mo sa bonus announcement! 🎉',
    'Charades: I-guess ang pinaka-paboritong kanta ng team. 🎶',
    'Dare: Mag-joke tungkol sa work stress. 😅',
    'Role-play ang pag-cancel ng meeting dahil walang attendance. 🙅‍♂️',
    'Draw ang pinaka-kakaibang bagay na nakita mo sa office. 👀',
  ],
  'Connection Booster': [
    'Ano ang pinaka-importanteng aral na natutunan mo sa trabaho? 📘',
    'Paano ka nag-handle ng stressful na sitwasyon sa office? 😓',
    'Ano ang pinakamasayang moment mo kasama ang team? 😊',
    'Paano mo ipapaliwanag ang value ng teamwork? 🤝',
    'Ano ang pinaka-mahirap na decision na kailangang gawin sa trabaho? ⚖️',
    'Paano mo pinapanatili ang magandang relasyon sa mga katrabaho? ❤️',
    'Ano ang ginagawa mo kapag may conflict sa team? 🕊️',
    'Paano mo nae-encourage ang open communication sa office? 💬',
    'Ano ang pinakamahalagang quality ng isang leader? 👩‍💼',
    'Paano mo ina-adjust ang sarili mo sa bagong environment? 🌱',
    'Ano ang pinaka-memorable na proyekto na nagawa ninyo bilang team? 🏅',
    'Paano mo pinapalakas ang morale ng team sa stressful na panahon? 💪',
    'Ano ang pinaka-challenging na problema na naresolba mo sa trabaho? 🧩',
    'Paano mo tinutulungan ang bagong empleyado na makasabay sa trabaho? 🤗',
    'Ano ang iyong personal na goal sa trabaho? 🎯',
    'Paano mo sinisiguro na may work-life balance ang team? ⚖️',
    'Ano ang pinaka-mahalagang lesson na natutunan mo mula sa mga katrabaho? 📚',
    'Paano mo pinapakita ang appreciation sa mga ka-team mo? 🙌',
    'Ano ang ginagawa mo para manatiling motivated sa trabaho? 🔥',
    'Paano mo iniiwasan ang burnout sa trabaho? 🛡️',
    'May mga pagkakataon bang feeling mo hindi patas ang trato sa team?',
    'Ano ang isang decision sa trabaho na hanggang ngayon ay hindi mo maintindihan o matanggap?',
    'May time ba na na-burnout ka pero di mo nasabi sa amin?',
    'Sa tingin mo, may taong pabigat sa team? Bakit?',
    'Naramdaman mo na bang hindi ka naiintindihan ng mga ka-team mo?',
    'Anong parte ng trabaho ang pinaka-nakaka-demotivate sa’yo?',
    'May mga bagay bang ginagawa ng boss/team na ayaw mong ipahalata pero affected ka?',
    'Sa tingin mo, ano ang toxic behavior na meron sa team?',
    'Ano ang gusto mong mabago sa team culture natin?',
    'Nagkaroon ka na ba ng tampo sa isa sa mga ka-team mo? Bakit?',
  ],
  'Dirty Mode': [
    'Sino sa office ang pinakawild kapag after hours? 🔥',
    'May secret crush ka ba sa katrabaho? 😏',
    'Anong workmate ang pinaka-masarap makatrabaho? 😉',
    'Naranasan mo na bang ma-flirt sa opisina? 😳',
    'Sino ang pinaka-bold sa team sa mga dares? 😈',
    'Naka-experience ka na ba ng office hookup? 🤫',
    'Sino ang laging may pinapadalang flirty messages? 📲',
    'Anong trabaho ang pinakawild kapag nag-party? 🎉',
    'May nangyari na bang embarrassing sa opisina? 😬',
    'Sino ang pinaka-uwian buddy mo na may secret? 🤐',
    'Naranasan mo na bang i-ignore ang crush mo sa work? 🙈',
    'Sino sa team ang madalas magdala ng spicy jokes? 🌶️',
    'May nakitang office gossip na di mo alam kung totoo? 👀',
    'Naranasan mo na bang mag-text ng love message sa katrabaho? 💌',
    'Sino ang pinaka-bold na nag-share ng secret? 🤭',
    'May nag-propose ba sa opisina? 💍',
    'Anong workmate ang laging nakakapagpa-puke (kapag food poisoning)? 🤢',
    'Naranasan mo na bang mag-date sa workmate? 👫',
    'Sino ang pinaka-nakakatawang love story sa opisina? 😂',
    'Anong pinaka-wild na nangyari sa office party? 🎊',
  ],
  'Dare or Drink': [
    'Dare: Tawagin ang boss mo at sabihin na gusto mo ng bonus. 😅',
    'Drink: Inom kapag na-late ka sa trabaho ng higit sa 10 minuto. ⏰',
    'Dare: Mag-send ng funny meme sa team chat. 😂',
    'Drink: Inom kapag nakalimutan mong i-reply yung important email. 📧',
    'Dare: Kumanta ng kanta tungkol sa trabaho sa gitna ng office. 🎤',
    'Drink: Inom kapag nakatulog ka sa meeting. 😴',
    'Dare: Mag-impersonate ng coworker mo for 30 seconds. 🎭',
    'Drink: Inom kapag nag-text ka sa boss gamit ang maling pangalan. 🙈',
    'Dare: Maglakad sa opisina habang nag-boogie dance. 💃',
    'Drink: Inom kapag hindi mo na-submit ang report on time. 📝',
    'Dare: I-post ang pinaka-weird na office pic sa social media. 📸',
    'Drink: Inom kapag nalate ka sa work event. 🕒',
    'Dare: Mag-share ng embarrassing work story sa team. 😳',
    'Drink: Inom kapag hindi mo napansin ang deadline. ⏳',
    'Dare: Magbigay ng compliment sa katrabaho ngayon. 😊',
    'Drink: Inom kapag nakalimutan mong magdala ng laptop. 💻',
    'Dare: Mag-joke tungkol sa work stress. 😅',
    'Drink: Inom kapag nag-away kayo ng katrabaho dati. 😤',
    'Dare: Mag-send ng hug emoji sa team chat. 🤗',
    'Drink: Inom kapag nakalimutan mong mag-update ng task status. 📋',
  ],
},
'Strangers': {
  'Turn-Based': [
    'Ano ang favorite mo na pagkain? 🍕',
    'Saan mo gustong mag-travel balang araw? ✈️',
    'Ano ang favorite hobby mo? 🎨',
    'May paborito ka bang movie or TV show? 🎬',
    'Anong music ang madalas mong pakinggan? 🎧',
    'Mas type mo ba ang beach o bundok? 🏖️🏔️',
    'May alagang hayop ka ba? Ano? 🐶🐱',
    'Ano ang pinaka-memorable experience mo last year? 📅',
    'Kung may superpower ka, ano yun? 🦸‍♀️',
    'Anong lutuin ang kaya mong gawin? 🍳',
    'Mas gusto mo ba ang umaga o gabi? 🌅🌙',
    'Ano ang pinaka-paborito mong lugar sa Pilipinas? 🇵🇭',
    'Ano ang pinaka-paborito mong kulay? 🎨',
    'Ano ang ginagawa mo kapag stressed? 😌',
    'Mas gusto mo ba ang tsokolate o vanilla? 🍫🍦',
    'Anong klaseng sports ang type mong panoorin o laruin? ⚽🏀',
    'Ano ang paborito mong season ng taon? ☀️🍂❄️🌸',
    'Kung may chance ka mag-aral sa ibang bansa, saan mo gusto? 🌍',
    'Ano ang huli mong ginawa na nakakatawa? 😂',
    'Ano ang pinapangarap mong ma-achieve this year? 🌟',
  ],
  'Open Mic': [
    'Paano ka mag-relax pagkatapos ng stressful na araw? 🛀',
    'Ano ang pinaka-interesting mong natutunan kamakailan? 📚',
    'Kung may libre kang concert ticket, sino ang gusto mong panoorin? 🎤',
    'Ano ang pinaka-funny na nangyari sa school/work? 🤣',
    'Ano ang isa mong guilty pleasure? 🍕🍟',
    'Ano ang pinaka-memorable na birthday mo? 🎂',
    'May favorite ka bang quote o motto sa buhay? 💬',
    'Paano mo ipinagdiriwang ang iyong achievements? 🎉',
    'Ano ang mga goals mo sa susunod na 5 taon? 🎯',
    'Kung bibigyan ka ng chance, anong bagong skill ang gusto mong matutunan? 🛠️',
    'Ano ang pinaka-importanteng values sa buhay mo? ❤️',
    'Ano ang mga bagay na nagpapasaya sa’yo? 😊',
    'Paano mo pinapakita ang pagmamahal sa pamilya o kaibigan? 🤗',
    'Ano ang mga bagay na nagpapalakas ng loob mo? 💪',
    'Ano ang pinaka-interesting mong lugar na napuntahan? 🏞️',
    'Ano ang mga pangarap mo sa buhay? 🌈',
    'Ano ang gusto mong gawin kung may isang araw kang libre? 🗓️',
    'Ano ang pinaka-unexpected na nangyari sa’yo? 😲',
    'Ano ang mga qualities na hinahanap mo sa isang kaibigan? 🤝',
    'Paano mo nais mapabuti ang sarili mo? 🌱',
  ],
  'Game Mode': [
    'I-mimic ang paborito mong sikat na tao! 🎭',
    'Mag-drawing ng favorite place mo! 🎨',
    'Gumawa ng pose ng funny face mo! 🤪',
    'Act out ang paborito mong dance move! 💃',
    'Ikuwento ang pinaka-weird na pangyayari sa buhay mo! 🧐',
    'Charades ng favorite animal mo! 🐶',
    'Mag-drawing ng dream vacation spot! 🌴',
    'I-mimic ang paborito mong cartoon character! 🐰',
    'Gumawa ng funny pose para sa camera! 📸',
    'Sabihin ang pinaka-corny na joke na alam mo! 🤡',
    'I-act out ang feeling mo ngayon! 😍',
    'Ikwento ang huling concert na napuntahan mo! 🎤',
    'Mag-drawing ng paborito mong pagkain! 🍔',
    'I-mimic ang paborito mong movie scene! 🎥',
    'Gumawa ng pose na nagpapakita ng personality mo! 😎',
    'Sabihin ang paborito mong song lyric! 🎶',
    'I-act out ang pinaka-embarrassing moment mo! 😳',
    'Gumawa ng drawing ng iyong paboritong hobby! 🏀',
    'Mag-charades ng paborito mong pastime! 🎲',
    'I-mimic ang paborito mong celebrity! 🌟',
  ],
  'Connection Booster': [
    'Ano ang isa mong gustong malaman tungkol sa akin? 🤔',
    'Ano ang pinaka-importanteng bagay sa buhay mo? 💖',
    'Paano mo nilalabanan ang mga pagsubok? 💪',
    'Ano ang pinaka-malalim mong pangarap? 🌌',
    'Ano ang pinaka-mahirap na decision na ginawa mo? 🤯',
    'Paano mo ipinapakita ang pagmamahal sa iba? ❤️',
    'Ano ang mga bagay na nagpapasaya sa’yo? 😊',
    'Ano ang iyong definition ng tunay na friendship? 🤗',
    'Ano ang mga challenges na na-overcome mo? 🏆',
    'Ano ang gusto mong baguhin sa sarili mo? 🔄',
    'Paano mo gustong maalala ng mga tao? 🕊️',
    'Ano ang pinaka-inspirational na tao sa buhay mo? 🌟',
    'Paano mo gustong gamitin ang talents mo? 🎨',
    'Ano ang pinaka-importanteng leksyon na natutunan mo? 📚',
    'Ano ang mga values na laging sinusunod mo? 🙏',
    'Ano ang paborito mong paraan para mag-relax? 🧘‍♂️',
    'Ano ang mga bagay na nagpapalakas ng loob mo? 💪',
    'Ano ang gusto mong iparating sa mga kaibigan mo? 💬',
    'Ano ang pinaka-mahalagang alaala mo? 🕰️',
    'Ano ang mga pangarap mo para sa hinaharap? 🌈',
  ],
  'Dirty Mode': [
    'Anong pinakakilig na experience mo with a crush? 😘',
    'Sino ang pinaka-flirty sa grupo? 😉',
    'Ano ang pinaka-nakakakilig na text na natanggap mo? 💌',
    'Naranasan mo na bang mag-text ng “accidentally sent”? 😳',
    'Anong pinakamalakas na kilig feeling mo? 💓',
    'Sino ang crush mo noon? 🥰',
    'Ano ang pinakacorny na pickup line na narinig mo? 😅',
    'Kung may chance ka, anong gagawin mo sa crush mo? 🔥',
    'Ano ang pinaka-adventurous na ginawa mo sa love life mo? 💃',
    'Sino ang pinaka-handsome/pretty sa grupo? 😍',
    'Naranasan mo na bang crushin yung bestfriend mo? 😬',
    'Anong sexy dance move ang kaya mong gawin? 💃🕺',
    'Sino ang pinaka-uwaw sa grupo pag usapang love? 🙈',
    'Ano ang pinaka-romantic na ginawa mo? 💝',
    'Sino ang pinaka-makulit pag dating sa love? 😏',
    'May “secret admirer” ka ba? 💌',
    'Ano ang pinaka-bold na ginawa mo for love? 🔥',
    'Sino ang laging nagpapakilig sa grupo? 😘',
    'Naranasan mo na bang umibig ng sobra? 💔',
    'Ano ang pinaka-memorable na date mo? 💕',
  ],
  'Dare or Drink': [
    'Kumanta ka ng paborito mong kanta! 🎤',
    'Mag-joke ng isang corny joke! 🤡',
    'Maglakad ng paikot sa kwarto ng tatlong beses! 🚶‍♂️',
    'Gumawa ng funny dance move! 💃',
    'Sabihin ang pinaka-awkward na experience mo! 😳',
    'Magpanggap na sikat na tao! 🌟',
    'Ikwento ang huling panalo mo! 🏆',
    'Humingi ng hug sa katabi mo! 🤗',
    'Kumain ng something spicy! 🌶️',
    'Sabihin ang isang sikreto mo! 🤫',
    'I-mimic ang paborito mong celebrity! 🎬',
    'Magbigay ng compliment sa isang tao sa room! 😊',
    'Tumawa ng malakas ng 10 segundo! 😂',
    'Ipakita ang pinaka-weird na face mo! 😜',
    'Maglakad ng paatras ng 5 steps! 🚶‍♀️',
    'Sabihin ang paborito mong movie! 🎥',
    'Ikwento ang pinaka-funny nangyari sa school/work! 🤣',
    'Kumain ng dessert na may sauce! 🍨',
    'Gumawa ng silly pose para sa photo! 📸',
    'I-share ang pinaka-embarrassing moment mo! 😳',
  ],
}
  };

  @override
  // void initState() {
  //   super.initState();
  //   if (widget.mode == 'Surprise Me') {
  //     _getRandomQuestion();
  //   } else {
  //     questions = questionBank[widget.category]?[widget.mode] ?? ['No questions found.'];
  //   }
  // }

  // void _getRandomQuestion() {
  //   final random = Random();
  //   final categories = questionBank.keys.toList();
  //   final randomCategory = categories[random.nextInt(categories.length)];
  //   final modes = questionBank[randomCategory]!.keys.toList();
  //   final randomMode = modes[random.nextInt(modes.length)];
  //   final selectedQuestions = questionBank[randomCategory]![randomMode]!;

  //   surpriseCategory = randomCategory;
  //   surpriseMode = randomMode;
  //   questions = selectedQuestions;
  //   currentIndex = random.nextInt(selectedQuestions.length);
  //   setState(() {});
  // }

  @override
void initState() {
  super.initState();

  if (widget.mode == 'Surprise Me') {
    _nextQuestion(); // handles surprise mode separately
  } else {
    // Get the correct list based on selected category and mode
    questions = questionBank[widget.category]?[widget.mode] ?? ['No questions found.'];

    // Shuffle the questions para hindi sunod-sunod
    questions.shuffle();

    // Start from index 0 after shuffle
    currentIndex = 0;
  }
}
void _getRandomQuestionWithinCategory() {
  final random = Random();
  final categoryModes = questionBank[widget.category]?.keys.toList() ?? [];

  if (categoryModes.isEmpty) {
    questions = ['No modes found in this category.'];
    return;
  }

  final randomMode = categoryModes[random.nextInt(categoryModes.length)];
  final selectedQuestions = questionBank[widget.category]![randomMode]!;

  surpriseCategory = widget.category; // Keep the original category
  surpriseMode = randomMode;
  questions = selectedQuestions;
  currentIndex = random.nextInt(selectedQuestions.length);
  setState(() {});
}


  // void _nextQuestion() {
  //   if (widget.mode == 'Surprise Me') {
  //     _getRandomQuestion();
  //   } else {
  //     setState(() {
  //       currentIndex = (currentIndex + 1) % questions.length;
  //     });
  //   }
  // }
  void _nextQuestion() {
  if (widget.mode == 'Surprise Me') {
    _getRandomQuestionWithinCategory();
  } else {
    setState(() {
      currentIndex = (currentIndex + 1) % questions.length;
    });
  }
}


  @override
  Widget build(BuildContext context) {
  final String question = questions.isNotEmpty ? questions[currentIndex] : 'No question available';
  final String mode = widget.mode;
  final String category = widget.category;

  return Scaffold(
    appBar: AppBar(
      backgroundColor: AppTheme.primary,
      title: Text(
        mode == 'Surprise Me' ? 'Surprise Me' : '$category • $mode',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
    ),
    body: GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity! < 0) {
          _nextQuestion();
        }
      },
      child: Container(
        color: AppTheme.background,
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (mode == 'Surprise Me') ...[
              Text('Category: $surpriseCategory', style: const TextStyle(color: Colors.white60)),
              const SizedBox(height: 4),
              Text('Mode: $surpriseMode', style: const TextStyle(color: Colors.white60)),
            ] else
              Text('Category: $category', style: const TextStyle(color: Colors.white70, fontSize: 18)),
            const SizedBox(height: 20),
            Text(
              question,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            _buildModeUI(mode),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeUI(String mode) {
    return ElevatedButton(
      onPressed: _nextQuestion,
      style: _buttonStyle(),
      child: Text(_getButtonText(mode), style: _buttonTextStyle()),
    );
  }

  String _getButtonText(String mode) {
    switch (mode) {
      case 'Turn-Based':
        return 'Next Turn';
      case 'Open Mic':
        return 'Next Topic';
      case 'Game Mode':
        return 'New Challenge';
      case 'Connection Booster':
        return 'Next Deep Question';
      case 'Dirty Mode':
        return 'Next 🔞';
      case 'Surprise Me':
        return 'Surprise Me Again';
      default:
        return 'Next';
    }
  }

  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: AppTheme.accent,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.borderRadius),
      ),
    );
  }

  TextStyle _buttonTextStyle() {
    return const TextStyle(
      color: Colors.black87,
      fontSize: 16,
    );
  }
}
