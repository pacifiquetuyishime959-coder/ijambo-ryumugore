class IjamboLesson {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final String duration;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const IjamboLesson({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.duration,
    required this.pointsFr,
    required this.pointsRn,
  });
}

class IjamboMeeting {
  final String id;
  final String titleFr;
  final String titleRn;
  final String date;
  final String location;
  final String organizer;

  const IjamboMeeting({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.date,
    required this.location,
    required this.organizer,
  });
}

class IjamboMentor {
  final String name;
  final String domainFr;
  final String domainRn;
  final String location;
  final String languages;

  const IjamboMentor({
    required this.name,
    required this.domainFr,
    required this.domainRn,
    required this.location,
    required this.languages,
  });
}

class IjamboMyth {
  final String mythFr;
  final String mythRn;
  final String realityFr;
  final String realityRn;

  const IjamboMyth({
    required this.mythFr,
    required this.mythRn,
    required this.realityFr,
    required this.realityRn,
  });
}

const List<IjamboLesson> ijamboLessons = [
  IjamboLesson(
    id: 'L1',
    icon: '🌟',
    titleFr: 'Leadership et prise de décision',
    titleRn: 'Uburongozi n’ugufata ingingo',
    duration: '15 min',
    pointsFr: [
      'Un bon leader écoute les besoins de toute la communauté avant de décider.',
      'Définir un objectif clair, répartir les rôles et suivre les actions.',
      'Chaque femme possède des compétences utiles pour diriger une initiative locale.',
    ],
    pointsRn: [
      'Umurongozi mwiza arumviriza bose imbere yo gufata ingingo.',
      'Shinga intumbero itomoye, gabura ibikorwa kandi ubikurikirane.',
      'Umugore wese arafise ubushobozi bwo kurongora igikorwa c’iterambere.',
    ],
  ),
  IjamboLesson(
    id: 'L2',
    icon: '🎤',
    titleFr: 'Communication et prise de parole',
    titleRn: 'Kuvugira mu ishengero no guserura iciyumviro',
    duration: '12 min',
    pointsFr: [
      'Préparer son message : saluer, exposer le problème, proposer une solution.',
      'Défendre son idée avec calme, respect et arguments concrets.',
      'Répondre aux critiques de manière constructive.',
    ],
    pointsRn: [
      'Tegura ijambo: ramutsa, vuga ingorane, utange umuti.',
      'Serura iciyumviro cawe mu mahoro n’icubahiro.',
      'Ishura abakunegura ukoresheje ukuri n’ubwitonzi.',
    ],
  ),
  IjamboLesson(
    id: 'L3',
    icon: '💼',
    titleFr: 'Leadership économique',
    titleRn: 'Uburongozi mu butunzi n’ishirahamwe',
    duration: '20 min',
    pointsFr: [
      'Séparer le budget familial et la trésorerie d’une petite activité.',
      'Épargner régulièrement en groupe ou coopérative pour investir.',
      'Fixer un prix juste en calculant tous les coûts de production.',
    ],
    pointsRn: [
      'Tandukanya amafaranga y’urugo n’ay’urudandaza.',
      'Ziganirize hamwe mu mashirahamwe kugira mukore imigambi minini.',
      'Shinga igiciro gikwiye uharuye ivyo wakoresheje vyose.',
    ],
  ),
];

const List<IjamboMeeting> ijamboMeetings = [
  IjamboMeeting(
    id: 'M1',
    titleFr: 'Consultation : accès à l’eau et gestion locale',
    titleRn: 'Inama yo kwihweza amazi meza',
    date: 'Samedi 09h00',
    location: 'Bujumbura Rural (Démo)',
    organizer: 'Comité communautaire (Démo)',
  ),
  IjamboMeeting(
    id: 'M2',
    titleFr: 'Atelier coopératives agricoles féminines',
    titleRn: 'Inyigisho ku mashirahamwe y’abarimyi b’abagore',
    date: 'Mercredi 14h00',
    location: 'Gitega (Démo)',
    organizer: 'Association Partenaire (Démo)',
  ),
  IjamboMeeting(
    id: 'M3',
    titleFr: 'Dialogue sur le partage des tâches familiales',
    titleRn: 'Ikiyago ku gufashanya mu mirimo y’urugo',
    date: 'Dimanche 15h00',
    location: 'Ngozi (Démo)',
    organizer: 'Réseau Égalité (Démo)',
  ),
];

const List<IjamboMentor> ijamboMentors = [
  IjamboMentor(
    name: 'Aline N. (Démo)',
    domainFr: 'Leadership communautaire & gouvernance',
    domainRn: 'Uburongozi mu kibano',
    location: 'Bujumbura',
    languages: 'Kirundi, Français',
  ),
  IjamboMentor(
    name: 'Chantal M. (Démo)',
    domainFr: 'Entrepreneuriat & coopératives agricoles',
    domainRn: 'Ubutunzi n’amashirahamwe y’uburimyi',
    location: 'Gitega',
    languages: 'Kirundi, Français',
  ),
  IjamboMentor(
    name: 'Diane K. (Démo)',
    domainFr: 'Prise de parole & gestion de projets',
    domainRn: 'Kuvugira mu ishengero no gutunganya imigambi',
    location: 'Ngozi',
    languages: 'Kirundi, Français, Anglais',
  ),
];

const List<IjamboMyth> ijamboMyths = [
  IjamboMyth(
    mythFr: '« La direction d’une communauté est réservée aux hommes. »',
    mythRn: '« Kurongora ikibano ni igikorwa c’abagabo gusa. »',
    realityFr: 'Ce sont les compétences, l’écoute et l’engagement qui font un bon leader, pas le sexe.',
    realityRn: 'Ubuhinga, ubwitonzi n’ubwitange ni vyo bigira umurongozi mwiza.',
  ),
  IjamboMyth(
    mythFr: '« Une femme qui parle en public manque de respect. »',
    mythRn: '« Umugore avugira mu ishengero aba yabuze icubahiro. »',
    realityFr: 'Exprimer une proposition constructive est un droit et une richesse pour toute la communauté.',
    realityRn: 'Guserura iciyumviro ciza ni uburenganzira kandi ni itunga ry’ikibano.',
  ),
  IjamboMyth(
    mythFr: '« Les tâches ménagères concernent uniquement les femmes. »',
    mythRn: '« Imirimo yo mu nzu ni iy’abagore bonyene. »',
    realityFr: 'Partager équitablement les responsabilités familiales renforce l’harmonie et permet à chacun de progresser.',
    realityRn: 'Gufashanya imirimo yo mu nzu bizana amahoro n’iterambere mu muryango.',
  ),
];
