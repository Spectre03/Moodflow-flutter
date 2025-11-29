import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glassmorphic_card.dart';

class DailyTipsScreen extends StatefulWidget {
  const DailyTipsScreen({super.key});

  @override
  State<DailyTipsScreen> createState() => _DailyTipsScreenState();
}

class _DailyTipsScreenState extends State<DailyTipsScreen> with TickerProviderStateMixin {
  final Random _random = Random();
  late String _dailyQuote;
  late String _currentTip;
  late List<String> _quickTips;
  int _currentExerciseIndex = 0;
  late AnimationController _tipAnimationController;
  late Animation<double> _tipFadeAnimation;
  late AnimationController _breathingController;

  final List<Map<String, String>> _quotes = [
    {'quote': 'The only way out is through.', 'author': 'Robert Frost'},
    {'quote': 'Feelings are just visitors. Let them come and go.', 'author': 'Mooji'},
    {'quote': 'You are not your thoughts. You are the observer of your thoughts.', 'author': 'Amit Ray'},
    {'quote': 'Happiness is not by chance, but by choice.', 'author': 'Jim Rohn'},
    {'quote': 'Your emotions make you human. Even the unpleasant ones have a purpose.', 'author': 'Sabaa Tahir'},
    {'quote': 'The greatest weapon against stress is our ability to choose one thought over another.', 'author': 'William James'},
    {'quote': 'Be patient with yourself. Self-growth is tender; it\'s holy ground.', 'author': 'Stephen Covey'},
    {'quote': 'You don\'t have to control your thoughts. You just have to stop letting them control you.', 'author': 'Dan Millman'},
    {'quote': 'The wound is the place where the light enters you.', 'author': 'Rumi'},
    {'quote': 'Between stimulus and response there is a space. In that space is our power to choose.', 'author': 'Viktor Frankl'},
    {'quote': 'Your present circumstances don\'t determine where you can go; they merely determine where you start.', 'author': 'Nido Qubein'},
    {'quote': 'The curious paradox is that when I accept myself just as I am, then I can change.', 'author': 'Carl Rogers'},
  ];

  final List<String> _wellnessTips = [
    '🧠 Practice the 5-4-3-2-1 grounding technique: Name 5 things you see, 4 you can touch, 3 you hear, 2 you smell, and 1 you taste. This brings you back to the present moment.',
    '🫁 Take 5 deep belly breaths. Breathe in for 4 counts, hold for 4, exhale for 6. This activates your parasympathetic nervous system and reduces stress hormones.',
    '📝 Write down 3 things you\'re grateful for today. Gratitude rewires your brain to notice positive experiences and improves overall wellbeing.',
    '🚶 Move your body for just 10 minutes. A short walk or stretch releases endorphins, improves mood, and reduces anxiety naturally.',
    '💬 Connect with someone you care about. Even a 5-minute conversation can boost oxytocin and reduce feelings of loneliness.',
    '💝 Practice self-compassion. Talk to yourself like you would to a good friend. Self-criticism increases stress; self-kindness promotes healing.',
    '📱 Limit social media to 30 minutes today. Digital detox reduces comparison anxiety and improves sleep quality and focus.',
    '🎨 Do something creative for 15 minutes. Art, music, or writing activates different brain areas and provides therapeutic emotional outlets.',
    '☀️ Get sunlight for 15 minutes. Natural light helps regulate circadian rhythm, boosts vitamin D, and improves mood and sleep.',
    '💪 Try progressive muscle relaxation. Tense and release each muscle group from toes to head. This releases physical tension and calms the mind.',
    '🎵 Create a mood-boosting playlist. Music activates the brain\'s reward centers and can shift emotional states in minutes.',
    '🌊 Visualize a peaceful place for 5 minutes. Mental imagery activates similar brain regions as actual experiences, promoting relaxation.',
    '📖 Read for pleasure for 20 minutes. Reading reduces stress by 68% and provides a healthy escape from daily pressures.',
    '🧊 Use the ice cube technique for anxiety. Hold ice in your hand to activate your body\'s dive response and interrupt panic cycles.',
    '🌱 Practice mindful eating. Eat one meal today without distractions, savoring each bite. This improves digestion and reduces stress eating.',
    '💧 Drink 8 glasses of water today. Even mild dehydration affects mood, energy, and cognitive function.',
    '😴 Create a bedtime routine. Consistent sleep habits improve emotional regulation and mental health significantly.',
    '🎯 Set one small achievable goal today. Accomplishing even tiny tasks releases dopamine and builds momentum.',
    '🧘 Try the 4-7-8 breathing technique. Breathe in for 4, hold for 7, exhale for 8. This is a natural tranquilizer for the nervous system.',
    '🌿 Spend 20 minutes in nature. Green spaces reduce cortisol, lower blood pressure, and improve overall mental health.',
    '📵 Have a phone-free hour before bed. Blue light disrupts melatonin production; removing it improves sleep quality.',
    '🤗 Give yourself a hug. Physical touch, even self-administered, releases oxytocin and reduces stress.',
    '🎭 Practice the "name it to tame it" technique. Labeling emotions reduces their intensity by engaging the rational brain.',
    '⏰ Use the Pomodoro technique. Work for 25 minutes, break for 5. This prevents burnout and maintains focus.',
    '🌅 Watch the sunrise or sunset. Awe-inspiring moments increase feelings of connectedness and life satisfaction.',
  ];

  final List<String> _quickWellnessTips = [
    '💧 Drink water now',
    '🌅 Get morning sun',
    '📱 Phone break',
    '🎵 Play music',
    '📝 Journal 5 min',
    '🧘 Meditate 3 min',
    '🚶 Walk around',
    '😊 Smile practice',
    '🌿 Touch nature',
    '📞 Text a friend',
    '🎨 Doodle freely',
    '🛁 Wash your face',
    '📚 Read a page',
    '🙏 Say thanks',
    '💪 Stretch now',
    '🎯 Set 1 goal',
    '🌬️ Deep breath',
    '👀 Close eyes 1min',
    '🎶 Hum a tune',
    '✍️ Write feelings',
    '🧊 Cold water splash',
    '🌸 Smell something',
    '🤗 Self-hug',
    '⭐ Star gaze',
  ];

  final List<Map<String, dynamic>> _exercises = [
    {
      'name': 'Box Breathing',
      'icon': Icons.air,
      'description': 'A simple technique to calm your mind and reduce stress',
      'steps': [
        {'step': 'Breathe in', 'duration': '4 seconds', 'detail': 'Through your nose, fill your lungs completely'},
        {'step': 'Hold', 'duration': '4 seconds', 'detail': 'Keep the air in, relax your shoulders'},
        {'step': 'Breathe out', 'duration': '4 seconds', 'detail': 'Slowly exhale through your mouth'},
        {'step': 'Hold', 'duration': '4 seconds', 'detail': 'Empty lungs, pause before next breath'},
      ],
      'repeat': 'Repeat 4-6 times for best results',
      'benefits': 'Reduces anxiety, improves focus, lowers heart rate',
    },
    {
      'name': '4-7-8 Breathing',
      'icon': Icons.bedtime,
      'description': 'Natural tranquilizer for the nervous system, perfect before sleep',
      'steps': [
        {'step': 'Breathe in', 'duration': '4 seconds', 'detail': 'Quietly through your nose'},
        {'step': 'Hold breath', 'duration': '7 seconds', 'detail': 'Keep air in, stay relaxed'},
        {'step': 'Exhale fully', 'duration': '8 seconds', 'detail': 'Make a whoosh sound through mouth'},
      ],
      'repeat': 'Do 4 cycles, twice daily',
      'benefits': 'Promotes sleep, reduces anxiety, manages cravings',
    },
    {
      'name': 'Body Scan Meditation',
      'icon': Icons.self_improvement,
      'description': 'Release tension by bringing awareness to each body part',
      'steps': [
        {'step': 'Start at toes', 'duration': '30 seconds', 'detail': 'Notice sensations, relax muscles'},
        {'step': 'Move to legs', 'duration': '30 seconds', 'detail': 'Feel heaviness, release tension'},
        {'step': 'Scan torso', 'duration': '30 seconds', 'detail': 'Soften belly, relax chest'},
        {'step': 'Arms & hands', 'duration': '30 seconds', 'detail': 'Let go of gripping, soften'},
        {'step': 'Head & face', 'duration': '30 seconds', 'detail': 'Relax jaw, soften eyes'},
      ],
      'repeat': 'Practice daily, especially before bed',
      'benefits': 'Reduces muscle tension, improves body awareness, aids sleep',
    },
    {
      'name': '5-4-3-2-1 Grounding',
      'icon': Icons.nature_people,
      'description': 'Anchor yourself in the present moment using your senses',
      'steps': [
        {'step': 'See 5 things', 'duration': '1 minute', 'detail': 'Name them out loud or in your mind'},
        {'step': 'Touch 4 things', 'duration': '1 minute', 'detail': 'Notice textures and temperatures'},
        {'step': 'Hear 3 sounds', 'duration': '1 minute', 'detail': 'Listen carefully to your environment'},
        {'step': 'Smell 2 scents', 'duration': '1 minute', 'detail': 'Notice any aromas around you'},
        {'step': 'Taste 1 thing', 'duration': '1 minute', 'detail': 'Even if it\'s just your mouth'},
      ],
      'repeat': 'Use whenever feeling anxious or overwhelmed',
      'benefits': 'Stops panic attacks, reduces dissociation, increases mindfulness',
    },
    {
      'name': 'Loving-Kindness Meditation',
      'icon': Icons.favorite,
      'description': 'Cultivate compassion for yourself and others',
      'steps': [
        {'step': 'For yourself', 'duration': '2 minutes', 'detail': 'May I be happy, healthy, safe, at ease'},
        {'step': 'For loved one', 'duration': '2 minutes', 'detail': 'May you be happy, healthy, safe, at ease'},
        {'step': 'For neutral person', 'duration': '2 minutes', 'detail': 'May you be happy, healthy, safe, at ease'},
        {'step': 'For difficult person', 'duration': '2 minutes', 'detail': 'May you be happy, healthy, safe, at ease'},
        {'step': 'For all beings', 'duration': '2 minutes', 'detail': 'May all be happy, healthy, safe, at ease'},
      ],
      'repeat': 'Practice 3-4 times per week',
      'benefits': 'Increases empathy, reduces self-criticism, improves relationships',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadDailyContent();
    
    _tipAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _tipFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _tipAnimationController, curve: Curves.easeIn),
    );
    
    _tipAnimationController.forward();
    
    _breathingController = AnimationController(
      duration: const Duration(seconds: 16),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tipAnimationController.dispose();
    _breathingController.dispose();
    super.dispose();
  }

  void _loadDailyContent() {
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    final dailyRandom = Random(dayOfYear);
    
    final quoteData = _quotes[dailyRandom.nextInt(_quotes.length)];
    _dailyQuote = '${quoteData['quote']}\n\n— ${quoteData['author']}';
    _currentTip = _wellnessTips[dailyRandom.nextInt(_wellnessTips.length)];
    
    final shuffled = List<String>.from(_quickWellnessTips)..shuffle(_random);
    _quickTips = shuffled.take(6).toList();
  }

  void _nextTip() {
    _tipAnimationController.reverse().then((_) {
      setState(() {
        _currentTip = _wellnessTips[_random.nextInt(_wellnessTips.length)];
      });
      _tipAnimationController.forward();
    });
  }

  void _refreshQuickTips() {
    setState(() {
      final shuffled = List<String>.from(_quickWellnessTips)..shuffle(_random);
      _quickTips = shuffled.take(6).toList();
    });
  }

  void _nextExercise() {
    setState(() {
      _currentExerciseIndex = (_currentExerciseIndex + 1) % _exercises.length;
    });
  }

  void _previousExercise() {
    setState(() {
      _currentExerciseIndex = (_currentExerciseIndex - 1 + _exercises.length) % _exercises.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentExercise = _exercises[_currentExerciseIndex];
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark 
              ? AppTheme.backgroundGradientDark 
              : AppTheme.backgroundGradientLight,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                
                Text(
                  'Daily Wellness',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 8),
                
                Text(
                  'Nurture your mental wellbeing',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 32),
                
                // Daily Quote
                GlassmorphicCard(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.format_quote, color: Colors.white, size: 32),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        _dailyQuote,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontStyle: FontStyle.italic,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Wellness Tip with Next Button
                FadeTransition(
                  opacity: _tipFadeAnimation,
                  child: GlassmorphicCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(AppTheme.borderRadiusSmall),
                                  ),
                                  child: Icon(
                                    Icons.tips_and_updates,
                                    color: Theme.of(context).colorScheme.primary,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Wellness Tip',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: AppTheme.primaryGradient,
                                borderRadius: BorderRadius.circular(AppTheme.borderRadiusSmall),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: _nextTip,
                                  borderRadius: BorderRadius.circular(AppTheme.borderRadiusSmall),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    child: Row(
                                      children: const [
                                        Text(
                                          'Next Tip',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _currentTip,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Quick Actions with Refresh
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quick Wellness Actions',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh),
                      onPressed: _refreshQuickTips,
                      tooltip: 'Refresh tips',
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2.5,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: _quickTips.length,
                  itemBuilder: (context, index) {
                    return GlassmorphicCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Center(
                        child: Text(
                          _quickTips[index],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  },
                ),
                
                const SizedBox(height: 24),
                
                // Exercises Carousel
                GlassmorphicCard(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: AppTheme.primaryGradient,
                                  borderRadius: BorderRadius.circular(AppTheme.borderRadiusSmall),
                                ),
                                child: Icon(
                                  currentExercise['icon'] as IconData,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    currentExercise['name'] as String,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '${_currentExerciseIndex + 1} of ${_exercises.length}',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.chevron_left),
                                onPressed: _previousExercise,
                              ),
                              IconButton(
                                icon: const Icon(Icons.chevron_right),
                                onPressed: _nextExercise,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        currentExercise['description'] as String,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      ...(currentExercise['steps'] as List).asMap().entries.map((entry) {
                        final step = entry.value as Map<String, String>;
                        return _buildExerciseStep(
                          '${entry.key + 1}',
                          step['step']!,
                          step['duration']!,
                          step['detail']!,
                        );
                      }).toList(),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppTheme.borderRadiusSmall),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.repeat,
                                  size: 16,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  currentExercise['repeat'] as String,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  size: 16,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Benefits: ${currentExercise['benefits']}',
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExerciseStep(String number, String action, String duration, String detail) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      action,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      duration,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  detail,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
