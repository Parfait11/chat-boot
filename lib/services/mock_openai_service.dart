import '../models/chat_message.dart';
import '../models/chat_response.dart';

class MockOpenAIService {
 
  static final Map<String, List<String>> _greetings = {
    'bonjour': [
      'Bonjour ! Comment puis-je vous aider aujourd\'hui ?',
      'Bonjour à vous ! En quoi puis-je vous être utile ?',
      'Bonjour ! Je suis ravi de vous revoir !',
    ],
    'salut': [
      'Salut ! Comment allez-vous aujourd\'hui ?',
      'Salut ! En quoi puis-je vous aider ?',
      'Salut ! Content de vous voir !',
    ],
    'coucou': [
      'Coucou ! Comment ça va ?',
      'Coucou ! Vous voulez discuter ?',
    ],
    'bonsoir': [
      'Bonsoir ! Comment s\'est passée votre journée ?',
      'Bonsoir ! Je suis là pour vous aider.',
    ],
  };

  static final Map<String, List<String>> _actualites = {
    'actualité': [
      'Je vous informe que je n\'ai pas accès aux actualités en temps réel, mais je peux vous parler des grandes tendances actuelles : '
      'L\'intelligence artificielle, le climat, et les avancées technologiques sont les sujets les plus discutés en ce moment.',
      'Les actualités du moment sont marquées par l\'innovation technologique, les enjeux climatiques et les évolutions géopolitiques.',
      'Pour les dernières actualités, je vous recommande de consulter des sites d\'information comme Le Monde, BBC ou Reuters.',
    ],
    'news': [
      'I don\'t have live news access, but here are some global trends: AI, climate change, and technology innovation are top topics.',
      'For the latest news, I recommend checking trusted news sources online.',
    ],
    'information': [
      'L\'information fiable est essentielle. Je vous conseille de vérifier plusieurs sources pour avoir une vue complète d\'un sujet.',
    ],
  };


  static final Map<String, List<String>> _politique = {
    'politique': [
      'La politique est un domaine complexe qui façonne notre société. En France, la vie politique est marquée par les débats sur la transition écologique, '
      'la réforme des retraites et les questions sociales.',
      'En politique, les grands enjeux actuels incluent le changement climatique, les inégalités sociales et la démocratie numérique.',
      'La politique internationale est dominée par les tensions géopolitiques, les accords commerciaux et les efforts pour la paix.',
    ],
    'président': [
      'Le président de la République joue un rôle central dans la vie politique française. Il est élu au suffrage universel pour 5 ans.',
      'Le président est le chef de l\'État, garant des institutions et de la continuité de l\'État.',
    ],
    'élection': [
      'Les élections sont des moments clés de la vie démocratique. Elles permettent aux citoyens de choisir leurs représentants.',
      'Les élections présidentielles et législatives sont les plus importantes en France.',
    ],
    'gouvernement': [
      'Le gouvernement est dirigé par le Premier ministre, nommé par le Président. Il met en œuvre la politique de la nation.',
      'Le gouvernement est composé de ministres, chacun responsable d\'un domaine spécifique.',
    ],
    'démocratie': [
      'La démocratie est un système politique où le pouvoir émane du peuple. Elle repose sur des élections libres et le respect des droits humains.',
      'La démocratie permet la participation citoyenne et la liberté d\'expression.',
    ],
  };

  static final Map<String, List<String>> _sport = {
    'football': [
      'Le football est le sport le plus populaire au monde ! La Coupe du Monde, la Ligue des Champions et les championnats nationaux passionnent des milliards de fans.',
      'En France, le PSG, l\'OM et l\'OL sont parmi les clubs les plus emblématiques.',
      'Les grandes compétitions comme la Coupe du Monde ou l\'Euro rassemblent les meilleures équipes internationales.',
    ],
    'basket': [
      'Le basketball est un sport dynamique. La NBA est la ligue la plus prestigieuse, avec des joueurs comme LeBron James et Giannis Antetokounmpo.',
      'En France, l\'équipe nationale est l\'une des meilleures au monde, avec des talents comme Victor Wembanyama.',
    ],
    'tennis': [
      'Le tennis est un sport élégant. Roland-Garros, Wimbledon, l\'US Open et l\'Open d\'Australie sont les tournois du Grand Chelem.',
      'Les joueurs comme Novak Djokovic, Rafael Nadal et Carlos Alcaraz dominent actuellement le circuit.',
    ],
    'rugby': [
      'Le rugby est un sport de combat et de stratégie. La Coupe du Monde et le Tournoi des Six Nations sont les compétitions majeures.',
      'Le XV de France est l\'une des meilleures équipes mondiales.',
    ],
    'cyclisme': [
      'Le cyclisme est un sport d\'endurance. Le Tour de France est la course la plus célèbre au monde.',
      'Les grands coureurs comme Tadej Pogacar et Jonas Vingegaard dominent actuellement le peloton.',
    ],
    'jo': [
      'Les Jeux Olympiques sont l\'événement sportif mondial par excellence. Ils rassemblent des athlètes du monde entier.',
      'Paris 2024 a été un grand succès, avec des performances exceptionnelles.',
    ],
    'sport': [
      'Le sport est essentiel pour la santé physique et mentale. Il développe l\'esprit d\'équipe, la discipline et la persévérance.',
      'Pratiquer un sport régulièrement améliore la qualité de vie et réduit le stress.',
    ],
  };

  static final Map<String, List<String>> _technologie = {
    'ia': [
      'L\'IA (Intelligence Artificielle) est une technologie révolutionnaire. Elle transforme les industries, de la médecine à l\'éducation.',
      'Des modèles comme GPT, Gemini et Claude repoussent les limites de l\'IA générative.',
      'L\'IA soulève des questions éthiques importantes, comme la confidentialité et l\'impact sur l\'emploi.',
    ],
    'flutter': [
      'Flutter est un framework de développement mobile créé par Google. Il permet de créer des applications pour iOS, Android, Web et Desktop avec un seul code.',
      'Flutter utilise le langage Dart et est très apprécié pour sa rapidité et ses interfaces personnalisables.',
    ],
    'programmation': [
      'La programmation est l\'art d\'écrire des instructions pour que les ordinateurs exécutent des tâches spécifiques.',
      'Les langages comme Python, JavaScript, Java et Dart sont parmi les plus populaires.',
    ],
    'informatique': [
      'L\'informatique est une discipline qui étudie le traitement de l\'information par des machines.',
      'Elle englobe le hardware, le software, les réseaux et l\'intelligence artificielle.',
    ],
  };

  static final Map<String, List<String>> _environnement = {
    'météo': [
      'Je ne peux pas accéder aux données météo en temps réel. Pour la météo de votre région, je vous conseille d\'utiliser une application comme Météo France ou Weather.com.',
      'Le climat est un sujet important. Les phénomènes météo extrêmes sont de plus en plus fréquents.',
    ],
    'climat': [
      'Le changement climatique est l\'un des plus grands défis de notre époque. Il est causé par les émissions de gaz à effet de serre.',
      'La transition énergétique est cruciale pour limiter le réchauffement climatique.',
    ],
    'environnement': [
      'Protéger l\'environnement est vital pour notre avenir. La réduction des déchets, le recyclage et les énergies renouvelables sont des actions clés.',
      'La biodiversité est menacée par les activités humaines. La préservation des écosystèmes est essentielle.',
    ],
    'écologie': [
      'L\'écologie est la science qui étudie les interactions entre les êtres vivants et leur environnement.',
      'Les gestes éco-responsables, comme réduire sa consommation d\'énergie, font une différence.',
    ],
  };


  static final Map<String, List<String>> _culture = {
    'film': [
      'Le cinéma est un art magnifique ! Avez-vous vu un bon film récemment ?',
      'Des films comme "Oppenheimer", "Barbie" ou "Dune" ont marqué l\'actualité cinématographique.',
    ],
    'musique': [
      'La musique est universelle ! Quels genres musicaux aimez-vous ?',
      'La musique moderne est influencée par le streaming, avec des plateformes comme Spotify et Apple Music.',
    ],
    'livre': [
      'La lecture est une excellente habitude ! Quel genre de livres aimez-vous ?',
      'Les romans, les essais, la science-fiction... il y en a pour tous les goûts !',
    ],
    'voyage': [
      'Voyager est enrichissant ! Quelle destination rêvez-vous de visiter ?',
      'Le tourisme durable est une tendance croissante, pour découvrir tout en respectant l\'environnement.',
    ],
    'cuisine': [
      'La cuisine est un art délicieux ! Qu\'aimez-vous cuisiner ?',
      'La cuisine française est réputée dans le monde entier. La gastronomie est un patrimoine culturel.',
    ],
  };

  static final Map<String, List<String>> _sante = {
    'santé': [
      'La santé est précieuse ! N\'oubliez pas de prendre soin de vous.',
      'Une alimentation équilibrée, une activité physique et un bon sommeil sont essentiels.',
    ],
    'méditation': [
      'La méditation est une pratique bénéfique pour réduire le stress et améliorer le bien-être.',
      'Des applications comme Headspace ou Petit Bambou peuvent vous aider à commencer.',
    ],
    'sommeil': [
      'Le sommeil est essentiel pour la santé. Il est recommandé de dormir entre 7 et 8 heures par nuit.',
      'Une routine de sommeil régulière améliore la qualité du repos.',
    ],
  };

  static final Map<String, List<String>> _quotidien = {
    'travail': [
      'Le travail est essentiel, mais l\'équilibre vie pro/perso est crucial.',
      'Le télétravail est devenu une pratique courante dans de nombreux secteurs.',
    ],
    'famille': [
      'La famille est un pilier important dans la vie de nombreuses personnes.',
      'Les relations familiales sont sources de soutien et d\'amour.',
    ],
    'argent': [
      'La gestion financière est importante pour la sécurité et la liberté.',
      'L\'éducation financière permet de mieux gérer son budget et ses investissements.',
    ],
    'amour': [
      'L\'amour est une belle émotion qui donne du sens à la vie.',
      'Les relations amoureuses demandent du respect, de la communication et de la confiance.',
    ],
  };


  static final List<String> _defaultResponses = [
    'C\'est une question intéressante ! Malheureusement, mes connaissances sont limitées dans ce domaine. Pouvez-vous me poser une autre question ?',
    'Je comprends votre question. Je vous invite à consulter des sources spécialisées pour une réponse plus complète.',
    'Merci pour votre question ! Je n\'ai pas assez d\'informations pour y répondre précisément, mais je serais ravi de discuter d\'autres sujets.',
    'Je ne suis pas certain de comprendre votre question. Pourriez-vous la reformuler ?',
    'C\'est un sujet complexe. Je vous encourage à explorer davantage ce sujet par vous-même.',
    'Je suis un assistant virtuel avec des connaissances limitées. Je ne peux pas répondre à toutes les questions, mais j\'essaie de faire de mon mieux !',
    'Cette question nécessite une expertise que je ne possède pas. Je vous suggère de consulter un professionnel du domaine.',
    'Je vais vous répondre de manière générale : ce sujet est vaste et mérite d\'être exploré en profondeur.',
  ];


  static String getResponse(String message) {
    final lowerMsg = message.toLowerCase().trim();
    
    final allCategories = [
      _greetings,
      _actualites,
      _politique,
      _sport,
      _technologie,
      _environnement,
      _culture,
      _sante,
      _quotidien,
    ];
    
    Map<String, List<String>> bestMatches = {};
    int bestScore = 0;
    
    for (final category in allCategories) {
      for (final entry in category.entries) {
        final key = entry.key.toLowerCase();
        if (lowerMsg.contains(key)) {
          final score = key.length; 
          if (score > bestScore) {
            bestScore = score;
            bestMatches = {entry.key: entry.value};
          } else if (score == bestScore) {
            bestMatches[entry.key] = entry.value;
          }
        }
      }
    }

    if (bestMatches.isNotEmpty) {
      final responses = bestMatches.values.first;
      return responses[DateTime.now().millisecond % responses.length];
    }
    
    return _defaultResponses[DateTime.now().millisecond % _defaultResponses.length];
  }

  
  Future<ChatResponse> sendMessage({
    required List<ChatMessage> messages,
    double temperature = 0.7,
    int maxTokens = 1000,
  }) async {

    await Future.delayed(const Duration(milliseconds: 500));
    
    final lastMessage = messages.last.content;
    final response = getResponse(lastMessage);
    
    return ChatResponse(
      id: 'mock_${DateTime.now().millisecondsSinceEpoch}',
      object: 'chat.completion',
      created: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      model: 'mock-model',
      choices: [
        ChatChoice(
          index: 0,
          finishReason: 'stop',
          message: Message(
            role: 'assistant',
            content: response,
          ),
        ),
      ],
      usage: Usage(
        promptTokens: 0,
        completionTokens: 0,
        totalTokens: 0,
      ),
    );
  }

  Future<String> generateConversationTitle(String firstMessage) async {
    final words = firstMessage.split(' ');
    if (words.length > 5) {
      return 'Conversation: ${words.take(5).join(' ')}...';
    }
    return 'Conversation: $firstMessage';
  }
}
