
class DiseaseCareInfo {
  final String cause;
  final String treatment;
  final String prevention;

  const DiseaseCareInfo({
    required this.cause,
    required this.treatment,
    required this.prevention,
  });
}

class DiseaseCareData {
  static const healthy = DiseaseCareInfo(
    cause: 'No disease pattern was detected in the analyzed image.',
    treatment: 'No disease treatment is needed. Continue normal plant care.',
    prevention: 'Keep a regular watering schedule, provide suitable sunlight and airflow, and inspect leaves regularly.',
  );

  static const Map<String, DiseaseCareInfo> _data = {
    'Corn___Cercospora_leaf_spot Gray_leaf_spot': DiseaseCareInfo(
      cause: 'Caused by the fungus Cercospora zeae-maydis. It spreads through infected crop residue and spores favored by warm, humid weather.',
      treatment: 'Remove heavily infected residue after harvest. Use a locally approved fungicide only when disease pressure and local guidance justify it.',
      prevention: 'Plant resistant hybrids, rotate crops, manage crop residue, and avoid prolonged leaf wetness.',
    ),

    'Corn___Common_rust': DiseaseCareInfo(
      cause: 'Caused by the fungus Puccinia sorghi. Wind carries spores between plants, especially in cool to mild, humid conditions.',
      treatment: 'Choose resistant varieties. If infection is severe and early, consult local agricultural guidance about an approved fungicide.',
      prevention: 'Grow resistant hybrids, monitor leaves early, and avoid planting susceptible varieties in high-risk periods.',
    ),

    'Corn___Northern_Leaf_Blight': DiseaseCareInfo(
      cause: 'Caused by the fungus Exserohilum turcicum, which survives in infected corn debris and spreads in moist weather.',
      treatment: 'Use resistant hybrids and manage infected crop residue. Fungicide use should follow local recommendations and label directions.',
      prevention: 'Rotate away from corn, manage residue, use resistant varieties, and monitor fields during humid weather.',
    ),

    'Grape___Black_rot': DiseaseCareInfo(
      cause: 'Caused by the fungus Guignardia bidwellii. It survives in infected berries and canes, then spreads by rain-splashed spores.',
      treatment: 'Remove and destroy mummified berries and infected clusters. Apply only grape-approved fungicides according to local advice and label directions.',
      prevention: 'Prune for good airflow, remove infected fruit and canes, and follow a preventive spray program where locally recommended.',
    ),

    'Grape___Esca (Black Measles)': DiseaseCareInfo(
      cause: 'A grapevine trunk disease complex associated with several wood-infecting fungi that enter mainly through pruning wounds.',
      treatment: 'There is no reliable curative spray. Remove severely affected vines; have trunk symptoms assessed by a local viticulture specialist.',
      prevention: 'Use healthy planting material, protect fresh pruning wounds where recommended, prune in dry conditions, and remove dead wood.',
    ),

    'Grape___Leaf_blight_(Isariopsis_Leaf_Spot)': DiseaseCareInfo(
      cause: 'Associated with the fungus Pseudocercospora (Isariopsis) vitis. Infection is favored by warm, wet conditions and infected leaf debris.',
      treatment: 'Remove fallen and severely infected leaves. Ask a local specialist whether a grape-approved fungicide is appropriate.',
      prevention: 'Improve canopy airflow, avoid overhead irrigation, remove leaf litter, and monitor during wet weather.',
    ),

    'Orange___Haunglongbing_(Citrus_greening)': DiseaseCareInfo(
      cause: 'A serious bacterial disease caused by Candidatus Liberibacter species and spread mainly by the Asian citrus psyllid.',
      treatment: 'There is no known cure for infected trees. Confirm suspected cases with an agricultural diagnostic service and follow local plant-health instructions.',
      prevention: 'Use certified disease-free trees, monitor and manage psyllid vectors, and do not move infected plant material.',
    ),

    'Potato___Early_blight': DiseaseCareInfo(
      cause: 'Caused mainly by the fungus Alternaria solani. Older leaves are often affected first, especially under plant stress and warm, humid conditions.',
      treatment: 'Remove badly affected foliage where practical, maintain plant vigor, and use only potato-approved fungicides according to local guidance.',
      prevention: 'Rotate crops, use healthy seed tubers, remove volunteer potatoes and debris, and avoid wetting foliage during irrigation.',
    ),

    'Potato___Late_blight': DiseaseCareInfo(
      cause: 'Caused by the oomycete Phytophthora infestans. It spreads rapidly in cool, wet weather through wind- and water-dispersed spores.',
      treatment: 'Act quickly: isolate affected plants, remove and safely destroy infected foliage and tubers, and contact local agricultural services.',
      prevention: 'Plant certified seed, use resistant varieties, ensure good drainage and airflow, avoid overhead irrigation, and monitor local blight alerts.',
    ),

    'Strawberry___Leaf_scorch': DiseaseCareInfo(
      cause: 'Caused by the fungus Diplocarpon earlianum. Spores spread by splashing water and infection is favored by prolonged leaf wetness.',
      treatment: 'Remove badly infected old leaves and improve airflow. Use a strawberry-approved fungicide only if recommended locally.',
      prevention: 'Use healthy plants, space them well, irrigate at soil level, remove plant debris, and avoid excessive leaf wetness.',
    ),

    'Tomato___Bacterial_spot': DiseaseCareInfo(
      cause: 'Caused by Xanthomonas bacteria. It spreads through infected seed or transplants and splashing water, especially in warm, wet conditions.',
      treatment: 'Remove severely infected plants when necessary and avoid handling plants while wet. Follow local advice about approved products.',
      prevention: 'Use certified disease-free seed and transplants, sanitize tools, rotate crops, avoid overhead watering, and do not work among wet plants.',
    ),

    'Tomato___Early_blight': DiseaseCareInfo(
      cause: 'Caused mainly by the fungus Alternaria solani. Spores spread from infected debris and are favored by warm, humid conditions.',
      treatment: 'Remove lower infected leaves, dispose of diseased debris, and consider a locally approved tomato fungicide when advised.',
      prevention: 'Rotate crops, mulch soil to reduce splash, water at the base, provide airflow, and remove crop debris.',
    ),

    'Tomato___Late_blight': DiseaseCareInfo(
      cause: 'Caused by Phytophthora infestans, an oomycete that spreads quickly in cool, wet conditions.',
      treatment: 'Remove and safely destroy infected plants and fruit promptly. Seek local agricultural advice on approved protective products.',
      prevention: 'Use healthy transplants, avoid overhead irrigation, provide good spacing, remove volunteer potatoes and tomatoes, and monitor blight warnings.',
    ),

    'Tomato___Leaf_Mold': DiseaseCareInfo(
      cause: 'Caused by the fungus Passalora fulva. It is favored by high humidity and poor air circulation, particularly in greenhouses.',
      treatment: 'Remove infected leaves, reduce humidity, increase ventilation, and use a locally approved fungicide only when needed.',
      prevention: 'Ventilate greenhouses, space and prune plants appropriately, water at soil level, and choose resistant varieties.',
    ),

    'Tomato___Septoria_leaf_spot': DiseaseCareInfo(
      cause: 'Caused by the fungus Septoria lycopersici. Spores spread from infected debris by splashing rain or irrigation.',
      treatment: 'Remove affected lower leaves without defoliating the plant, dispose of debris, and follow local guidance for approved fungicides.',
      prevention: 'Rotate crops, mulch around plants, water at the base, stake plants for airflow, and remove infected residue.',
    ),

    'Tomato___Spider_mites Two-spotted_spider_mite': DiseaseCareInfo(
      cause: 'Caused by feeding of two-spotted spider mites, tiny pests that thrive in hot, dry conditions and often cause fine webbing.',
      treatment: 'Rinse leaf undersides with water and use an appropriate insecticidal soap or horticultural oil if needed, following its label.',
      prevention: 'Inspect leaf undersides regularly, reduce dust and plant stress, maintain suitable irrigation, and protect beneficial predators.',
    ),

    'Tomato___Target_Spot': DiseaseCareInfo(
      cause: 'Caused by the fungus Corynespora cassiicola. Disease develops in warm, humid conditions and spreads through infected plant material and spores.',
      treatment: 'Remove infected leaves and debris, improve ventilation, and consult local guidance for tomato-approved fungicides.',
      prevention: 'Rotate crops, use healthy transplants, avoid overhead irrigation, maintain spacing, and remove crop residues.',
    ),

    'Tomato___Tomato_Yellow_Leaf_Curl_Virus': DiseaseCareInfo(
      cause: 'Caused by Tomato yellow leaf curl virus and transmitted by whiteflies. Infected plants may show yellowing, curling, and stunted growth.',
      treatment: 'There is no cure for virus-infected plants. Remove confirmed infected plants and manage whiteflies using integrated pest-management advice.',
      prevention: 'Use resistant varieties and healthy transplants, control weeds that host whiteflies, and monitor whitefly populations.',
    ),

    'Tomato___Tomato_mosaic_virus': DiseaseCareInfo(
      cause: 'Caused by Tomato mosaic virus. It spreads through contaminated hands, tools, plant debris, and infected seed or transplants.',
      treatment: 'There is no chemical cure. Remove infected plants and disinfect tools and hands before handling healthy plants.',
      prevention: 'Use certified seed, resistant varieties, clean tools, wash hands, and avoid tobacco contamination when handling plants.',
    ),
  };

  static DiseaseCareInfo? forClass(String className) {
    if (className.toLowerCase().endsWith('___healthy')) {
      return healthy;
    }

    return _data[className];
  }
}
