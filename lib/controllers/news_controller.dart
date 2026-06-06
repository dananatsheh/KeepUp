// Controller that holds all communities and articles data
import '../models/article_model.dart';
import '../models/community_model.dart';

class NewsController {
  static List<CommunityModel> communities = [
    CommunityModel(
      id: 'smart',
      name: 'Smart Systems',
      description: 'Latest in intelligent systems, IoT, and automation.',
      imageUrl: 'assets/images/ISE.png',
    ),
    CommunityModel(
      id: 'electrical',
      name: 'Electrical Engineering',
      description: 'Power systems, circuits, and electrical innovations.',
      imageUrl: 'assets/images/elec.png',
    ),
    CommunityModel(
      id: 'mechatronics',
      name: 'Mechatronics',
      description: 'Robotics, mechanics, and embedded systems.',
      imageUrl: 'assets/images/Mech.png',
    ),
    CommunityModel(
      id: 'industrial',
      name: 'Industrial Engineering',
      description: 'Manufacturing, optimization, and systems efficiency.',
      imageUrl: 'assets/images/ind.png',
    ),
    CommunityModel(
      id: 'civil',
      name: 'Civil Engineering',
      description: 'Infrastructure, structures, and urban development.',
      imageUrl: 'assets/images/civil.png',
    ),
    CommunityModel(
      id: 'communication',
      name: 'Communication Engineering',
      description: 'Networks, signals, and telecommunication systems.',
      imageUrl: 'assets/images/com.png',
    ),
  ];

  static List<ArticleModel> articles = [
    // Smart Systems
    ArticleModel(
      id: 's1',
      title: 'AI-Powered Smart Grids Transforming Energy Management',
      description: 'New AI algorithms are revolutionizing how smart grids manage energy distribution across cities.',
      content: 'Researchers have developed a new generation of AI-powered smart grid systems that can predict energy demand with 94% accuracy. These systems use machine learning models trained on years of consumption data to automatically balance loads across the grid, reducing waste by up to 30%. Several pilot programs in Europe and Asia have already shown promising results, with cities reporting significant reductions in blackouts and energy costs. The technology also integrates seamlessly with renewable energy sources, making it a key component of the transition to sustainable energy infrastructure.',
      imageUrl: 'assets/images/SG.jpg',
      communityId: 'smart',
      date: 'June 1, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 's2',
      title: 'IoT Sensors Now Monitor Bridge Structural Health in Real Time',
      description: 'A new network of IoT sensors deployed across major bridges provides live structural data.',
      content: 'Civil and smart systems engineers have collaborated to install thousands of IoT sensors across suspension bridges in major metropolitan areas. These sensors continuously monitor stress, vibration, temperature, and micro-fractures, sending real-time data to a central monitoring platform. Engineers can now detect potential structural issues weeks or months before they become critical, dramatically improving public safety. The system uses edge computing to process data locally before transmitting summaries to the cloud, reducing bandwidth requirements while maintaining accuracy.',
      imageUrl: 'assets/images/bridge.jpg',
      communityId: 'smart',
      date: 'May 28, 2026',
      isTrending: false,
    ),
    ArticleModel(
      id: 's3',
      title: 'Autonomous Warehouse Robots Cut Operational Costs by 40%',
      description: 'Smart robotics systems in logistics warehouses are proving to be a game changer.',
      content: 'A leading logistics company reported a 40% reduction in operational costs after deploying a fleet of autonomous mobile robots in their warehouses. The robots use a combination of computer vision, LiDAR, and deep learning to navigate dynamic environments, pick and sort packages, and coordinate with human workers safely. The smart systems powering these robots can adapt to layout changes and new inventory types without requiring manual reprogramming. Industry analysts predict that by 2028, over 60% of large warehouses globally will use similar autonomous systems.',
      imageUrl: 'https://dlcdnwebimgs.asus.com/files/media/87cfd86c-af55-46d1-bb6e-acba835d221d/s1.jpg',
      communityId: 'smart',
      date: 'May 20, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 's4',
      title: 'Smart Home Systems Now Predict User Behavior With 89% Accuracy',
      description: 'Next-gen smart home platforms learn from user habits to automate daily routines.',
      content: 'The latest generation of smart home controllers uses behavioral prediction models to anticipate user needs before they arise. By analyzing patterns in lighting, temperature, and appliance usage, the system can prepare the home environment automatically. Studies show users save an average of 2.3 hours per week on routine adjustments. Privacy concerns are addressed through on-device processing, ensuring personal data never leaves the home network.',
      imageUrl: 'assets/images/SH.webp',
      communityId: 'smart',
      date: 'May 15, 2026',
      isTrending: false,
    ),

    // Electrical Engineering
    ArticleModel(
      id: 'e1',
      title: 'Solid-State Batteries Promise to Double EV Range by 2027',
      description: 'Breakthroughs in solid-state battery technology could revolutionize electric vehicles.',
      content: 'Electrical engineers at multiple research institutions have announced significant progress in solid-state battery development. Unlike conventional lithium-ion batteries, solid-state variants use a solid electrolyte, which dramatically improves energy density and safety. Test cells have demonstrated energy densities exceeding 500 Wh/kg, more than double current commercial batteries. Several automotive manufacturers have announced partnerships with battery startups to bring this technology to production vehicles by 2027, potentially doubling the range of electric vehicles while reducing charging times to under 10 minutes.',
      imageUrl:'assets/images/SSB.webp',
      communityId: 'electrical',
      date: 'June 2, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'e2',
      title: 'Wireless Power Transfer Reaches 95% Efficiency in Lab Tests',
      description: 'Engineers achieve near-perfect efficiency in wireless electricity transmission over short distances.',
      content: 'A research team has demonstrated wireless power transfer with 95% efficiency over distances of up to 5 meters using resonant magnetic coupling. This breakthrough could pave the way for truly wireless homes and workplaces, eliminating the need for charging cables entirely. The technology operates safely around humans and does not interfere with other electronic devices. Commercial applications are expected within 3 years, starting with consumer electronics and expanding to electric vehicle charging pads.',
      imageUrl: 'assets/images/WP.jpg',
      communityId: 'electrical',
      date: 'May 25, 2026',
      isTrending: false,
    ),
    ArticleModel(
      id: 'e3',
      title: 'New Superconducting Materials Work at Room Temperature',
      description: 'Scientists discover materials that conduct electricity without resistance at ambient temperatures.',
      content: 'In what experts are calling the most significant electrical engineering discovery in decades, researchers have identified a class of materials that exhibit superconductivity at room temperature and standard atmospheric pressure. Previous superconductors required extreme cooling to near absolute zero, making them impractical for most applications. This new material could transform power transmission, magnetic levitation transport, and medical imaging equipment, potentially saving trillions of dollars in energy losses from electrical resistance in global power grids.',
      imageUrl: 'assets/images/SC.jpg',
      communityId: 'electrical',
      date: 'May 18, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'e4',
      title: 'Solar Panel Efficiency Record Broken Again at 47.6%',
      description: 'A new multi-junction solar cell design achieves record-breaking energy conversion efficiency.',
      content: 'Engineers have set a new world record for solar cell efficiency, achieving 47.6% energy conversion using a six-junction concentrator cell design. The previous record was 47.1%. While these high-efficiency cells are currently too expensive for residential use, they are ideal for space applications and concentrated solar power plants. Researchers are working on reducing manufacturing costs with the goal of making this technology commercially viable for utility-scale solar farms within five years.',
      imageUrl: 'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=800',
      communityId: 'electrical',
      date: 'May 10, 2026',
      isTrending: false,
    ),

    // Mechatronics
    ArticleModel(
      id: 'm1',
      title: 'Soft Robots Inspired by Octopus Can Now Grasp Fragile Objects',
      description: 'New soft robotic grippers mimic octopus tentacles to handle delicate items safely.',
      content: 'Mechatronics researchers have developed a new class of soft robotic grippers inspired by the biomechanics of octopus tentacles. Using pneumatic actuators and flexible silicone structures, these grippers can adapt to the shape of any object and apply precisely controlled pressure. In testing, the robots successfully handled raw eggs, glassware, and fresh fruit without damage. The technology has immediate applications in food processing, pharmaceutical packaging, and surgical robotics, where gentle and precise manipulation is critical.',
      imageUrl: 'assets/images/OR.jpeg',
      communityId: 'mechatronics',
      date: 'June 3, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'm2',
      title: 'Exoskeleton Suit Helps Paralyzed Patients Walk Again',
      description: 'A new lightweight exoskeleton uses neural signals to restore mobility in paralyzed patients.',
      content: 'A team of mechatronics and biomedical engineers has developed an exoskeleton suit that reads neural signals from the user\'s upper spinal cord and translates them into precise mechanical movements. The suit weighs only 8 kg and can be put on without assistance. In clinical trials involving 24 patients with complete lower limb paralysis, 19 were able to walk short distances within two weeks of training. The device uses a combination of servo motors, carbon fiber joints, and real-time control algorithms to produce natural gait patterns.',
      imageUrl: 'https://images.unsplash.com/photo-1531746790731-6c087fecd65a?w=800',
      communityId: 'mechatronics',
      date: 'May 27, 2026',
      isTrending: false,
    ),
    ArticleModel(
      id: 'm3',
      title: 'Micro-Robots Can Now Navigate Inside the Human Body',
      description: 'Miniaturized robots guided by magnetic fields can deliver drugs directly to tumors.',
      content: 'Engineers have successfully demonstrated micro-robots capable of navigating through blood vessels to deliver medication directly to tumor sites. The robots, smaller than a grain of sand, are guided externally using precisely controlled magnetic fields. In animal trials, targeted drug delivery using these micro-robots showed three times greater effectiveness compared to conventional chemotherapy, with significantly fewer side effects. Human trials are expected to begin in late 2027 pending regulatory approval.',
      imageUrl: 'https://images.unsplash.com/photo-1576086213369-97a306d36557?w=800',
      communityId: 'mechatronics',
      date: 'May 19, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'm4',
      title: 'Self-Repairing Drones Use Onboard 3D Printing to Fix Damage',
      description: 'New drones equipped with miniature 3D printers can repair structural damage mid-mission.',
      content: 'Researchers have developed a drone capable of detecting and repairing its own structural damage using an onboard micro 3D printer. When sensors detect a crack or break in the frame, the drone lands autonomously, analyzes the damage using computer vision, and prints a repair patch using a fast-curing polymer material. The entire repair process takes under 12 minutes. This technology has significant implications for long-range inspection drones operating in remote or inaccessible areas where human maintenance is not practical.',
      imageUrl: 'https://images.unsplash.com/photo-1473968512647-3e447244af8f?w=800',
      communityId: 'mechatronics',
      date: 'May 12, 2026',
      isTrending: false,
    ),

    // Industrial Engineering
    ArticleModel(
      id: 'i1',
      title: 'Digital Twin Technology Reduces Factory Downtime by 35%',
      description: 'Industrial engineers use virtual replicas of factory systems to predict and prevent failures.',
      content: 'Manufacturing plants adopting digital twin technology are reporting up to 35% reduction in unplanned downtime. A digital twin is a real-time virtual replica of a physical system, updated continuously with sensor data from the actual equipment. Engineers can simulate different operating conditions, predict component failures before they occur, and test process changes without interrupting production. One automotive plant reported saving over 2 million dollars in the first year of implementation by catching a critical conveyor system issue three weeks before it would have caused a full production halt.',
      imageUrl: 'https://images.unsplash.com/photo-1581091226033-d5c48150dbaa?w=800',
      communityId: 'industrial',
      date: 'June 2, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'i2',
      title: 'Lean Manufacturing Principles Cut Material Waste by Half',
      description: 'Companies applying advanced lean principles are achieving dramatic reductions in material waste.',
      content: 'A new wave of lean manufacturing implementations, enhanced by real-time data analytics, is helping companies cut material waste by 50% or more. By combining traditional lean principles with IoT sensor networks and machine learning, engineers can identify waste sources that were previously invisible to manual analysis. One electronics manufacturer reduced its scrap rate from 8.3% to 3.1% within six months, translating to millions in annual savings. The approach also significantly reduces energy consumption and carbon emissions.',
      imageUrl: 'https://images.unsplash.com/photo-1565043589221-1a6fd9ae45c7?w=800',
      communityId: 'industrial',
      date: 'May 26, 2026',
      isTrending: false,
    ),
    ArticleModel(
      id: 'i3',
      title: 'Human-Robot Collaboration Models Improve Productivity by 25%',
      description: 'New frameworks for humans and robots working side by side are transforming production lines.',
      content: 'Industrial engineers have developed new collaborative frameworks that optimize task allocation between human workers and robotic systems. By assigning repetitive and physically demanding tasks to robots while reserving complex decision-making and quality control for humans, factories are achieving productivity gains of 25% or more. The frameworks include safety systems that allow robots and humans to work in close proximity without barriers, using advanced sensing to prevent collisions and coordinate movements in real time.',
      imageUrl: 'https://images.unsplash.com/photo-1518314916381-77a37c2a49ae?w=800',
      communityId: 'industrial',
      date: 'May 17, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'i4',
      title: 'Supply Chain Optimization Using Quantum Computing Shows Early Promise',
      description: 'Quantum algorithms tackle complex logistics problems that classical computers cannot solve efficiently.',
      content: 'Early experiments applying quantum computing to supply chain optimization problems are showing remarkable results. Problems that would take classical computers days to solve are being resolved in minutes using quantum algorithms. One retail giant tested a quantum optimization system for their distribution network and found routing solutions that reduced total shipping distance by 18% compared to their existing system. While full-scale quantum computers are still years away from commercial availability, hybrid classical-quantum approaches are already delivering practical benefits.',
      imageUrl: 'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=800',
      communityId: 'industrial',
      date: 'May 8, 2026',
      isTrending: false,
    ),

    // Civil Engineering
    ArticleModel(
      id: 'c1',
      title: 'Self-Healing Concrete Can Repair Its Own Cracks Using Bacteria',
      description: 'Bio-concrete containing dormant bacteria activates when cracks form, sealing them automatically.',
      content: 'Civil engineers have developed a revolutionary concrete mixture containing dormant bacteria that activate when water enters through cracks. The bacteria produce calcium carbonate, which fills and seals the crack within three weeks. This self-healing concrete could dramatically extend the lifespan of bridges, tunnels, and buildings while reducing maintenance costs. Field tests on a highway overpass showed complete healing of cracks up to 0.8mm wide. The material costs about 30% more than conventional concrete but is expected to pay for itself within 10 years through reduced repair costs.',
      imageUrl: 'https://images.unsplash.com/photo-1503387762-592deb58ef4e?w=800',
      communityId: 'civil',
      date: 'June 1, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'c2',
      title: 'Floating City Concept Gets First Real Engineering Assessment',
      description: 'Engineers conduct a serious feasibility study for a self-sufficient floating urban settlement.',
      content: 'A team of civil and marine engineers has completed the first rigorous engineering feasibility study for a floating city designed to house 10,000 residents. The proposed structure uses a modular hexagonal platform system anchored in calm coastal waters, with integrated renewable energy, water desalination, and waste recycling systems. The study found that while technically feasible, the project would require solving significant challenges in wave resistance, foundation design, and utility infrastructure. Estimated construction cost is 6 billion dollars, with a 15-year construction timeline.',
      imageUrl: 'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=800',
      communityId: 'civil',
      date: 'May 24, 2026',
      isTrending: false,
    ),
    ArticleModel(
      id: 'c3',
      title: '3D-Printed Bridge Opens to Public in the Netherlands',
      description: 'The world\'s first fully 3D-printed steel pedestrian bridge has opened in Amsterdam.',
      content: 'A pedestrian bridge made entirely from 3D-printed stainless steel has opened to the public in Amsterdam, marking a milestone in construction engineering. The bridge was printed by a robotic arm over a period of six months, depositing molten steel layer by layer according to a computer-generated design optimized for structural efficiency. The resulting structure uses 40% less material than a conventionally designed bridge of the same span and load capacity. Engineers are now studying the long-term performance of the bridge to validate 3D printing as a viable construction method for larger infrastructure projects.',
      imageUrl: 'https://images.unsplash.com/photo-1513828583688-c52646db42da?w=800',
      communityId: 'civil',
      date: 'May 16, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'c4',
      title: 'Underground Hyperloop Tunnels Begin Construction in Texas',
      description: 'Civil engineers break ground on the first commercial hyperloop tunnel network in the US.',
      content: 'Construction has officially begun on a 200-kilometer hyperloop tunnel network connecting Dallas and Houston in Texas. The project involves boring twin tunnels at a depth of 30 meters using specially designed tunnel boring machines. The hyperloop system inside will transport passengers at speeds up to 900 km/h in pressurized pods, reducing travel time between the two cities to under 30 minutes. Civil engineers face significant challenges including soil variability along the route, crossing multiple active fault lines, and maintaining precise tunnel alignment over the full distance.',
      imageUrl: 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=800',
      communityId: 'civil',
      date: 'May 8, 2026',
      isTrending: false,
    ),

    // Communication Engineering
    ArticleModel(
      id: 'co1',
      title: '6G Networks Begin Field Testing With Terahertz Frequencies',
      description: 'Telecom engineers test 6G technology achieving speeds 100 times faster than current 5G.',
      content: 'Communication engineers and telecom companies have begun real-world field testing of 6G network technology using terahertz frequency bands. Early tests have achieved data transfer speeds of 1 terabit per second over short distances, roughly 100 times faster than the peak speeds of current 5G networks. The technology also demonstrates latency as low as 0.01 milliseconds, enabling applications that require near-instantaneous communication such as tactile internet and real-time holographic communication. Commercial deployment is targeted for 2030, with standardization work currently underway.',
      imageUrl: 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=800',
      communityId: 'communication',
      date: 'June 3, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'co2',
      title: 'Satellite Internet Reaches 99.9% Global Coverage Milestone',
      description: 'Low Earth orbit satellite constellations now provide broadband internet to virtually every location on Earth.',
      content: 'The combined coverage of multiple low Earth orbit satellite internet constellations has reached 99.9% global coverage, meaning virtually any location on Earth can now access broadband internet. This milestone includes previously unreachable areas such as remote polar regions, open ocean, and isolated mountain communities. Average download speeds from satellite internet have improved to 350 Mbps with latency below 40 milliseconds, making it competitive with many ground-based broadband services. This development has significant implications for global education, healthcare, and economic development in underserved regions.',
      imageUrl: 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=800',
      communityId: 'communication',
      date: 'May 29, 2026',
      isTrending: false,
    ),
    ArticleModel(
      id: 'co3',
      title: 'Quantum Communication Network Spans Three Cities in China',
      description: 'Engineers establish an unhackable quantum key distribution network across 2,000 kilometers.',
      content: 'Communication engineers in China have successfully demonstrated a quantum key distribution network spanning three major cities across 2,000 kilometers, using a combination of fiber optic cables and satellite relay links. The network uses quantum entanglement to distribute encryption keys that are theoretically impossible to intercept without detection. Government agencies and financial institutions are the first users of the network. Engineers are now working on extending the range and increasing the key distribution rate to make the technology practical for wider commercial deployment.',
      imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=800',
      communityId: 'communication',
      date: 'May 21, 2026',
      isTrending: true,
    ),
    ArticleModel(
      id: 'co4',
      title: 'New Signal Processing Algorithm Doubles Wi-Fi Range Without Hardware Changes',
      description: 'A software update using advanced signal processing can double the effective range of existing Wi-Fi routers.',
      content: 'Communication engineers have developed a new signal processing algorithm that can double the effective range of existing Wi-Fi routers through a firmware update alone, requiring no hardware changes. The algorithm uses advanced beamforming techniques and interference cancellation to extract usable signals from noise levels previously considered too low to decode. In real-world tests across 200 households, the update extended average Wi-Fi coverage from 45 meters to 91 meters. The algorithm is compatible with all Wi-Fi 6 and Wi-Fi 6E routers and is expected to be distributed through standard firmware update channels.',
      imageUrl: 'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?w=800',
      communityId: 'communication',
      date: 'May 13, 2026',
      isTrending: false,
    ),
  ];

  static List<ArticleModel> getArticlesByCommunity(String communityId) {
    return articles.where((a) => a.communityId == communityId).toList();
  }

  static List<ArticleModel> getTrendingArticles() {
    return articles.where((a) => a.isTrending).toList();
  }

  static List<ArticleModel> searchArticles(String query) {
    return articles.where((a) =>
    a.title.toLowerCase().contains(query.toLowerCase()) ||
        a.description.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  static List<ArticleModel> getBookmarkedArticles() {
    return articles.where((a) => a.isBookmarked).toList();
  }

  static void toggleBookmark(String articleId) {
    int index = articles.indexWhere((a) => a.id == articleId);
    if (index != -1) {
      articles[index].isBookmarked = !articles[index].isBookmarked;
    }
  }
}