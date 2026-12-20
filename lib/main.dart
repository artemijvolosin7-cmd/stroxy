import 'package:flutter/material.dart';

const proteinColor = Color(0xFF82C93C);
const fatColor = Color(0xFFFFB84C);
const carbsColor = Color(0xFF6EA8FE);
const waterColor = Color(0xFF56CCF2);
const dangerColor = Color(0xFFFF6B81);

void main() {
  runApp(const StroxyApp());
}

/* =========================================================
   МОДЕЛИ ДАННЫХ
   ========================================================= */

class Goals {
  const Goals({
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carbs,
    required this.water,
  });

  final double calories;
  final double protein;
  final double fat;
  final double carbs;
  final int water;

  static const demo = Goals(
    calories: 2200,
    protein: 150,
    fat: 80,
    carbs: 220,
    water: 2000,
  );
}

class Product {
  const Product({
    required this.name,
    required this.emoji,
    required this.kcal,
    required this.protein,
    required this.fat,
    required this.carbs,
  });

  final String name;
  final String emoji;

  // Значения указаны на 100 граммов продукта.
  final double kcal;
  final double protein;
  final double fat;
  final double carbs;
}

class FoodEntry {
  FoodEntry({
    required this.product,
    required this.grams,
    required this.meal,
  }) : id = DateTime.now().microsecondsSinceEpoch.toString();

  final String id;
  final Product product;
  final double grams;
  final String meal;

  double get kcal => product.kcal * grams / 100;
  double get protein => product.protein * grams / 100;
  double get fat => product.fat * grams / 100;
  double get carbs => product.carbs * grams / 100;
}

class NutritionSummary {
  const NutritionSummary({
    required this.kcal,
    required this.protein,
    required this.fat,
    required this.carbs,
  });

  final double kcal;
  final double protein;
  final double fat;
  final double carbs;
}

NutritionSummary summarize(Iterable<FoodEntry> entries) {
  double kcal = 0;
  double protein = 0;
  double fat = 0;
  double carbs = 0;

  for (final entry in entries) {
    kcal += entry.kcal;
    protein += entry.protein;
    fat += entry.fat;
    carbs += entry.carbs;
  }

  return NutritionSummary(
    kcal: kcal,
    protein: protein,
    fat: fat,
    carbs: carbs,
  );
}

const demoProducts = <Product>[
  Product(
    name: 'Куриная грудка',
    emoji: '🍗',
    kcal: 165,
    protein: 31,
    fat: 3.6,
    carbs: 0,
  ),
  Product(
    name: 'Рис варёный',
    emoji: '🍚',
    kcal: 130,
    protein: 2.7,
    fat: 0.3,
    carbs: 28,
  ),
  Product(
    name: 'Гречка варёная',
    emoji: '🥣',
    kcal: 110,
    protein: 4.2,
    fat: 1.1,
    carbs: 21,
  ),
  Product(
    name: 'Овсяные хлопья',
    emoji: '🌾',
    kcal: 370,
    protein: 13,
    fat: 7,
    carbs: 62,
  ),
  Product(
    name: 'Яйцо варёное',
    emoji: '🥚',
    kcal: 155,
    protein: 13,
    fat: 11,
    carbs: 1.1,
  ),
  Product(
    name: 'Творог 5%',
    emoji: '🥛',
    kcal: 121,
    protein: 17,
    fat: 5,
    carbs: 1.8,
  ),
  Product(
    name: 'Греческий йогурт',
    emoji: '🍶',
    kcal: 73,
    protein: 9,
    fat: 2,
    carbs: 4,
  ),
  Product(
    name: 'Банан',
    emoji: '🍌',
    kcal: 89,
    protein: 1.1,
    fat: 0.3,
    carbs: 22.8,
  ),
  Product(
    name: 'Яблоко',
    emoji: '🍎',
    kcal: 52,
    protein: 0.3,
    fat: 0.2,
    carbs: 13.8,
  ),
  Product(
    name: 'Авокадо',
    emoji: '🥑',
    kcal: 160,
    protein: 2,
    fat: 14.7,
    carbs: 8.5,
  ),
  Product(
    name: 'Лосось',
    emoji: '🐟',
    kcal: 208,
    protein: 20,
    fat: 13,
    carbs: 0,
  ),
  Product(
    name: 'Миндаль',
    emoji: '🌰',
    kcal: 579,
    protein: 21,
    fat: 50,
    carbs: 22,
  ),
  Product(
    name: 'Огурец',
    emoji: '🥒',
    kcal: 15,
    protein: 0.7,
    fat: 0.1,
    carbs: 3.6,
  ),
  Product(
    name: 'Помидор',
    emoji: '🍅',
    kcal: 18,
    protein: 0.9,
    fat: 0.2,
    carbs: 3.9,
  ),
  Product(
    name: 'Картофель варёный',
    emoji: '🥔',
    kcal: 87,
    protein: 1.9,
    fat: 0.1,
    carbs: 20,
  ),
];

/* =========================================================
   ТЕМЫ ПРИЛОЖЕНИЯ
   ========================================================= */

ThemeData buildAppTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;

  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF78B93E),
    brightness: brightness,
  ).copyWith(
    primary: isDark
        ? const Color(0xFFB5FF63)
        : const Color(0xFF2E7D32),
    onPrimary: isDark
        ? const Color(0xFF102000)
        : Colors.white,
    surface: isDark
        ? const Color(0xFF131924)
        : Colors.white,
    onSurface: isDark
        ? const Color(0xFFF7F9FC)
        : const Color(0xFF111827),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: isDark
        ? const Color(0xFF090C12)
        : const Color(0xFFF5F7FA),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark
          ? const Color(0xFF1B2332)
          : const Color(0xFFF0F3F7),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: scheme.primary,
          width: 1.5,
        ),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
    ),
  );
}

/* =========================================================
   КОРНЕВОЙ ВИДЖЕТ
   ========================================================= */

class StroxyApp extends StatefulWidget {
  const StroxyApp({super.key});

  @override
  State<StroxyApp> createState() => _StroxyAppState();
}

class _StroxyAppState extends State<StroxyApp> {
  bool isDark = true;
  bool showOnboarding = true;
  Goals goals = Goals.demo;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'STROXY-LUX-MAX',
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: showOnboarding
          ? OnboardingFlow(
              onComplete: (newGoals) {
                setState(() {
                  goals = newGoals;
                  showOnboarding = false;
                });
              },
            )
          : AppShell(
              goals: goals,
              isDark: isDark,
              onThemeChanged: (value) {
                setState(() {
                  isDark = value;
                });
              },
            ),
    );
  }
}

/* =========================================================
   ОСНОВНАЯ НАВИГАЦИЯ И СОСТОЯНИЕ
   ========================================================= */

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.goals,
    required this.isDark,
    required this.onThemeChanged,
  });

  final Goals goals;
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int currentTab = 0;
  int water = 0;

  final List<FoodEntry> entries = [];

  Future<void> openFoodFlow() async {
    final product = await showModalBottomSheet<Product>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ProductSearchSheet(),
    );

    if (!mounted || product == null) {
      return;
    }

    final entry = await showModalBottomSheet<FoodEntry>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddProductSheet(product: product),
    );

    if (!mounted || entry == null) {
      return;
    }

    setState(() {
      entries.add(entry);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${entry.product.name} добавлен в дневник',
          ),
        ),
      );
  }

  void deleteEntry(FoodEntry entry) {
    setState(() {
      entries.removeWhere((item) => item.id == entry.id);
    });
  }

  void changeWater(int amount) {
    setState(() {
      water = (water + amount).clamp(0, 10000).toInt();
    });
  }

  @override
  Widget build(BuildContext context) {
    final nutrition = summarize(entries);

    final pages = [
      DashboardPage(
        goals: widget.goals,
        nutrition: nutrition,
        entries: entries,
        water: water,
        onWaterChanged: changeWater,
        onAdd: openFoodFlow,
        onOpenDiary: () {
          setState(() {
            currentTab = 1;
          });
        },
      ),
      DiaryPage(
        entries: entries,
        onDelete: deleteEntry,
        onAdd: openFoodFlow,
      ),
      StatsPage(
        goals: widget.goals,
        nutrition: nutrition,
      ),
      ProfilePage(
        goals: widget.goals,
        isDark: widget.isDark,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: currentTab,
          children: pages,
        ),
      ),
      floatingActionButton:
          currentTab == 0 || currentTab == 1
              ? FloatingActionButton.extended(
                  onPressed: openFoodFlow,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text(
                    'Добавить еду',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentTab,
        onDestinationSelected: (index) {
          setState(() {
            currentTab = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Дневник',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Статистика',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}

/* =========================================================
   ПЕРВЫЙ ЗАПУСК, ЦЕЛЬ И АНКЕТА
   ========================================================= */

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({
    super.key,
    required this.onComplete,
  });

  final ValueChanged<Goals> onComplete;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final formKey = GlobalKey<FormState>();

  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  int step = 0;
  String goal = 'maintain';
  String sex = 'male';
  double activity = 1.375;

  Goals? result;

  @override
  void dispose() {
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }

  double parseNumber(String value) {
    return double.parse(value.replaceAll(',', '.'));
  }

  double roundTo(double value, double step) {
    return (value / step).round() * step;
  }

  void calculate() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    final age = parseNumber(ageController.text).round();
    final height = parseNumber(heightController.text);
    final weight = parseNumber(weightController.text);

    // Ориентировочная формула Миффлина — Сан Жеора.
    final basalMetabolism = 10 * weight +
        6.25 * height -
        5 * age +
        (sex == 'male' ? 5 : -161);

    final goalMultiplier = switch (goal) {
      'lose' => 0.85,
      'gain' => 1.10,
      _ => 1.0,
    };

    double calculatedCalories =
        basalMetabolism * activity * goalMultiplier;

    if (calculatedCalories < 1200) {
      calculatedCalories = 1200;
    }

    final calories = roundTo(calculatedCalories, 10);

    final proteinMultiplier =
        goal == 'maintain' ? 1.6 : 1.8;

    final protein = roundTo(
      weight * proteinMultiplier,
      5,
    );

    final fat = roundTo(weight * 0.9, 5);

    double calculatedCarbs =
        (calories - protein * 4 - fat * 9) / 4;

    if (calculatedCarbs < 0) {
      calculatedCarbs = 0;
    }

    final carbs = roundTo(calculatedCarbs, 5);

    final water = ((weight * 35 / 100).round() * 100)
        .clamp(1200, 4000)
        .toInt();

    setState(() {
      result = Goals(
        calories: calories,
        protein: protein,
        fat: fat,
        carbs: carbs,
        water: water,
      );
      step = 3;
    });
  }

  void next() {
    if (step == 0 || step == 1) {
      setState(() {
        step++;
      });
      return;
    }

    if (step == 2) {
      calculate();
      return;
    }

    if (result != null) {
      widget.onComplete(result!);
    }
  }

  String goalTitle() {
    return switch (goal) {
      'lose' => 'Похудение',
      'gain' => 'Набор массы',
      _ => 'Поддержание веса',
    };
  }

  Widget buildStep() {
    final theme = Theme.of(context);

    switch (step) {
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                Icons.monitor_heart_outlined,
                size: 38,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'Питайся\nосознанно',
              style: TextStyle(
                fontSize: 36,
                height: 1.12,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'STROXY поможет понимать свой рацион '
              'и двигаться к цели без хаотичных ограничений.',
              style: TextStyle(
                fontSize: 15,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 26),
            const AppCard(
              child: Column(
                children: [
                  OnboardingInfoRow(
                    icon: Icons.local_fire_department_outlined,
                    title: 'Калории — это энергия',
                    text:
                        'Подсчёт показывает, сколько энергии '
                        'ты получаешь из еды.',
                  ),
                  SizedBox(height: 20),
                  OnboardingInfoRow(
                    icon: Icons.track_changes_rounded,
                    title: 'Баланс зависит от цели',
                    text:
                        'Дефицит помогает снижать вес, баланс — '
                        'поддерживать, а профицит — набирать массу.',
                  ),
                  SizedBox(height: 20),
                  OnboardingInfoRow(
                    icon: Icons.restaurant_outlined,
                    title: 'Нет запрещённых продуктов',
                    text:
                        'Важны общий рацион, БЖУ, регулярность '
                        'и твоё самочувствие.',
                  ),
                ],
              ),
            ),
          ],
        );

      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Какая у тебя цель?',
              style: TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'От цели зависит ориентировочная дневная норма.',
            ),
            const SizedBox(height: 26),
            OnboardingGoalOption(
              icon: Icons.trending_down_rounded,
              title: 'Похудение',
              subtitle: 'Небольшой дефицит калорий',
              selected: goal == 'lose',
              onTap: () {
                setState(() {
                  goal = 'lose';
                });
              },
            ),
            const SizedBox(height: 12),
            OnboardingGoalOption(
              icon: Icons.balance_rounded,
              title: 'Поддержание веса',
              subtitle: 'Питание примерно на уровне расхода',
              selected: goal == 'maintain',
              onTap: () {
                setState(() {
                  goal = 'maintain';
                });
              },
            ),
            const SizedBox(height: 12),
            OnboardingGoalOption(
              icon: Icons.trending_up_rounded,
              title: 'Набор массы',
              subtitle: 'Небольшой профицит калорий',
              selected: goal == 'gain',
              onTap: () {
                setState(() {
                  goal = 'gain';
                });
              },
            ),
          ],
        );

      case 2:
        return Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Расскажи о себе',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Эти параметры нужны для примерного расчёта '
                'суточного расхода энергии.',
              ),
              const SizedBox(height: 24),
              const SmallLabel('ПОЛ ДЛЯ ФОРМУЛЫ'),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Мужской',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      selected: sex == 'male',
                      onSelected: (_) {
                        setState(() {
                          sex = 'male';
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ChoiceChip(
                      label: const SizedBox(
                        width: double.infinity,
                        child: Text(
                          'Женский',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      selected: sex == 'female',
                      onSelected: (_) {
                        setState(() {
                          sex = 'female';
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              OnboardingNumberField(
                controller: ageController,
                label: 'Возраст',
                suffix: 'лет',
                min: 10,
                max: 100,
              ),
              const SizedBox(height: 12),
              OnboardingNumberField(
                controller: heightController,
                label: 'Рост',
                suffix: 'см',
                min: 130,
                max: 230,
              ),
              const SizedBox(height: 12),
              OnboardingNumberField(
                controller: weightController,
                label: 'Текущий вес',
                suffix: 'кг',
                min: 35,
                max: 300,
              ),
              const SizedBox(height: 20),
              const SmallLabel('ПОВСЕДНЕВНАЯ АКТИВНОСТЬ'),
              const SizedBox(height: 10),
              DropdownButtonFormField<double>(
                value: activity,
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.directions_walk_rounded,
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 1.2,
                    child: Text('Минимальная'),
                  ),
                  DropdownMenuItem(
                    value: 1.375,
                    child: Text('Лёгкая · 1–3 тренировки'),
                  ),
                  DropdownMenuItem(
                    value: 1.55,
                    child: Text('Средняя · 3–5 тренировок'),
                  ),
                  DropdownMenuItem(
                    value: 1.725,
                    child: Text('Высокая · 6–7 тренировок'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      activity = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Возраст: от 10 до 100 лет. '
                'Расчёт является ориентировочным. '
                'Для детей и подростков нормы питания '
                'следует определять вместе с врачом '
                'или другим специалистом.',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ],
          ),
        );

      default:
        final value = result!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Твоя стартовая норма',
              style: TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text('Цель: ${goalTitle()}'),
            const SizedBox(height: 24),
            AppCard(
              child: Column(
                children: [
                  const SmallLabel('ОРИЕНТИР НА ДЕНЬ'),
                  const SizedBox(height: 14),
                  Text(
                    '${value.calories.round()}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.5,
                    ),
                  ),
                  const Text('ккал'),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      OnboardingResultValue(
                        value: '${value.protein.round()} г',
                        label: 'Белки',
                        color: proteinColor,
                      ),
                      OnboardingResultValue(
                        value: '${value.fat.round()} г',
                        label: 'Жиры',
                        color: fatColor,
                      ),
                      OnboardingResultValue(
                        value: '${value.carbs.round()} г',
                        label: 'Углеводы',
                        color: carbsColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.water_drop_rounded,
                        color: waterColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Вода: примерно ${value.water} мл',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Это стартовый ориентир, а не медицинское назначение. '
              'Следи за самочувствием и динамикой веса. '
              'При заболеваниях, беременности или расстройствах '
              'пищевого поведения норму лучше обсудить со специалистом.',
              style: TextStyle(
                fontSize: 12,
                height: 1.55,
              ),
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final buttonText = switch (step) {
      0 => 'Начать настройку',
      1 => 'Продолжить',
      2 => 'Рассчитать норму',
      _ => 'Открыть STROXY',
    };

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 20, 4),
              child: Row(
                children: [
                  if (step > 0)
                    IconButton(
                      onPressed: () {
                        setState(() {
                          step--;
                        });
                      },
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                      ),
                    )
                  else
                    const SizedBox(width: 48),
                  Expanded(
                    child: Text(
                      'STROXY',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: step > 0
                        ? Text(
                            '$step/3',
                            textAlign: TextAlign.center,
                          )
                        : null,
                  ),
                ],
              ),
            ),
            if (step > 0)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: step / 3,
                    minHeight: 4,
                  ),
                ),
              ),
            Expanded(
              child: SingleChildScrollView(
                key: ValueKey(step),
                padding: const EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  24,
                ),
                child: buildStep(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                20,
                10,
                20,
                14,
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 53,
                    child: FilledButton(
                      onPressed: next,
                      child: Text(
                        buttonText,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  if (step == 0)
                    TextButton(
                      onPressed: () {
                        widget.onComplete(Goals.demo);
                      },
                      child: const Text(
                        'Пропустить и открыть демо',
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingInfoRow extends StatelessWidget {
  const OnboardingInfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class OnboardingGoalOption extends StatelessWidget {
  const OnboardingGoalOption({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: selected
          ? theme.colorScheme.primary.withOpacity(0.10)
          : theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withOpacity(0.08),
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.circle_outlined,
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface.withOpacity(0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingNumberField extends StatelessWidget {
  const OnboardingNumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.suffix,
    required this.min,
    required this.max,
  });

  final TextEditingController controller;
  final String label;
  final String suffix;
  final double min;
  final double max;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
      ),
      validator: (value) {
        final number = double.tryParse(
          (value ?? '').replaceAll(',', '.'),
        );

        if (number == null) {
          return 'Введите значение';
        }

        if (number < min || number > max) {
          return 'Допустимо: от ${min.round()} '
              'до ${max.round()}';
        }

        return null;
      },
    );
  }
}

class OnboardingResultValue extends StatelessWidget {
  const OnboardingResultValue({
    super.key,
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}

/* =========================================================
   ГЛАВНАЯ СТРАНИЦА
   ========================================================= */

class DashboardPage extends StatelessWidget {
  const DashboardPage({
    super.key,
    required this.goals,
    required this.nutrition,
    required this.entries,
    required this.water,
    required this.onWaterChanged,
    required this.onAdd,
    required this.onOpenDiary,
  });

  final Goals goals;
  final NutritionSummary nutrition;
  final List<FoodEntry> entries;
  final int water;
  final ValueChanged<int> onWaterChanged;
  final VoidCallback onAdd;
  final VoidCallback onOpenDiary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final remaining = goals.calories - nutrition.kcal;

    final calorieProgress =
        (nutrition.kcal / goals.calories)
            .clamp(0.0, 1.0)
            .toDouble();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
      children: [
        Text(
          'STROXY',
          style: TextStyle(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Прогресс за день',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          todayLabel(),
          style: TextStyle(
            color: theme.colorScheme.onSurface.withOpacity(0.55),
          ),
        ),
        const SizedBox(height: 22),
        AppCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SmallLabel('КАЛОРИИ ЗА ДЕНЬ'),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary
                          .withOpacity(0.12),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'Цель ${goals.calories.round()}',
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 190,
                height: 190,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 180,
                      height: 180,
                      child: CircularProgressIndicator(
                        value: calorieProgress,
                        strokeWidth: 15,
                        backgroundColor: theme
                            .colorScheme.onSurface
                            .withOpacity(0.08),
                        valueColor: AlwaysStoppedAnimation(
                          remaining >= 0
                              ? theme.colorScheme.primary
                              : dangerColor,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${remaining.abs().round()}',
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.5,
                            color: remaining >= 0
                                ? theme.colorScheme.onSurface
                                : dangerColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          remaining >= 0
                              ? 'ккал осталось'
                              : 'ккал сверх цели',
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.colorScheme.onSurface
                                .withOpacity(0.55),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface
                      .withOpacity(0.035),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: DayStat(
                        value: nutrition.kcal.round().toString(),
                        label: 'Съедено, ккал',
                      ),
                    ),
                    Expanded(
                      child: DayStat(
                        value: goals.calories.round().toString(),
                        label: 'Норма, ккал',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: MacroCard(
                title: 'Белки',
                current: nutrition.protein,
                goal: goals.protein,
                color: proteinColor,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: MacroCard(
                title: 'Жиры',
                current: nutrition.fat,
                goal: goals.fat,
                color: fatColor,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: MacroCard(
                title: 'Углеводы',
                current: nutrition.carbs,
                goal: goals.carbs,
                color: carbsColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: waterColor.withOpacity(0.13),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.water_drop_rounded,
                      color: waterColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Вода',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Цель: ${goals.water} мл',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$water мл',
                    style: const TextStyle(
                      color: waterColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ProgressLine(
                value: (water / goals.water)
                    .clamp(0.0, 1.0)
                    .toDouble(),
                color: waterColor,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        onWaterChanged(-250);
                      },
                      child: const Text('− 250 мл'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: waterColor,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () {
                        onWaterChanged(250);
                      },
                      child: const Text('+ 250 мл'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Последние продукты',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: onOpenDiary,
                    child: const Text('Дневник'),
                  ),
                ],
              ),
              if (entries.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.restaurant_outlined,
                        size: 38,
                        color: theme.colorScheme.onSurface
                            .withOpacity(0.3),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Здесь появится добавленная еда',
                      ),
                      const SizedBox(height: 10),
                      TextButton.icon(
                        onPressed: onAdd,
                        icon: const Icon(Icons.add),
                        label: const Text('Добавить продукт'),
                      ),
                    ],
                  ),
                )
              else
                ...entries.reversed.take(3).map(
                      (entry) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Text(
                          entry.product.emoji,
                          style: const TextStyle(fontSize: 25),
                        ),
                        title: Text(entry.product.name),
                        subtitle: Text(
                          '${entry.meal} · '
                          '${entry.grams.round()} г',
                        ),
                        trailing: Text(
                          '${entry.kcal.round()} ккал',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ],
    );
  }
}

/* =========================================================
   ДНЕВНИК ПИТАНИЯ
   ========================================================= */

class DiaryPage extends StatelessWidget {
  const DiaryPage({
    super.key,
    required this.entries,
    required this.onDelete,
    required this.onAdd,
  });

  final List<FoodEntry> entries;
  final ValueChanged<FoodEntry> onDelete;
  final VoidCallback onAdd;

  static const meals = [
    'Завтрак',
    'Обед',
    'Ужин',
    'Перекус',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 110),
      children: [
        const PageHeading(
          title: 'Дневник питания',
          subtitle: 'Свайпни продукт влево, чтобы удалить',
        ),
        const SizedBox(height: 20),
        for (final meal in meals) ...[
          MealSection(
            meal: meal,
            entries: entries
                .where((entry) => entry.meal == meal)
                .toList(),
            onDelete: onDelete,
          ),
          const SizedBox(height: 12),
        ],
        if (entries.isEmpty)
          Center(
            child: TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Добавить первый продукт'),
            ),
          ),
      ],
    );
  }
}

class MealSection extends StatelessWidget {
  const MealSection({
    super.key,
    required this.meal,
    required this.entries,
    required this.onDelete,
  });

  final String meal;
  final List<FoodEntry> entries;
  final ValueChanged<FoodEntry> onDelete;

  @override
  Widget build(BuildContext context) {
    final total = entries.fold<double>(
      0,
      (sum, entry) => sum + entry.kcal,
    );

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  meal,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                '${total.round()} ккал',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (entries.isEmpty)
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Пока нет продуктов'),
              ),
            )
          else
            ...entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Dismissible(
                  key: ValueKey(entry.id),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) {
                    onDelete(entry);
                  },
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: dangerColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.delete_outline,
                      color: Colors.white,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.035),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Text(
                          entry.product.emoji,
                          style: const TextStyle(fontSize: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                entry.product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${entry.grams.round()} г',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${entry.kcal.round()}\nккал',
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/* =========================================================
   ПОИСК ПРОДУКТОВ
   ========================================================= */

class ProductSearchSheet extends StatefulWidget {
  const ProductSearchSheet({super.key});

  @override
  State<ProductSearchSheet> createState() =>
      _ProductSearchSheetState();
}

class _ProductSearchSheetState
    extends State<ProductSearchSheet> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final normalizedQuery = query.trim().toLowerCase();

    final products = demoProducts.where((product) {
      return product.name
          .toLowerCase()
          .contains(normalizedQuery);
    }).toList();

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.82,
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: Column(
          children: [
            const SheetHandle(),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 12, 0),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Добавить продукт',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
              child: TextField(
                autofocus: true,
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
                decoration: const InputDecoration(
                  hintText: 'Название продукта',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
            Expanded(
              child: products.isEmpty
                  ? const Center(
                      child: Text('Ничего не найдено'),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        12,
                        0,
                        12,
                        24,
                      ),
                      itemCount: products.length,
                      separatorBuilder: (_, __) {
                        return const Divider(
                          height: 1,
                          indent: 70,
                        );
                      },
                      itemBuilder: (context, index) {
                        final product = products[index];

                        return ListTile(
                          contentPadding:
                              const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: theme
                                .colorScheme.primary
                                .withOpacity(0.1),
                            child: Text(
                              product.emoji,
                              style: const TextStyle(
                                fontSize: 23,
                              ),
                            ),
                          ),
                          title: Text(
                            product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            '${product.kcal.round()} ккал на 100 г\n'
                            'Б ${formatNumber(product.protein)} · '
                            'Ж ${formatNumber(product.fat)} · '
                            'У ${formatNumber(product.carbs)}',
                          ),
                          isThreeLine: true,
                          trailing: const Icon(
                            Icons.add_circle_outline,
                          ),
                          onTap: () {
                            Navigator.pop(context, product);
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/* =========================================================
   ВЫБОР ГРАММОВКИ И ДОБАВЛЕНИЕ
   ========================================================= */

class AddProductSheet extends StatefulWidget {
  const AddProductSheet({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  State<AddProductSheet> createState() =>
      _AddProductSheetState();
}

class _AddProductSheetState extends State<AddProductSheet> {
  final gramsController = TextEditingController(text: '100');

  String meal = 'Завтрак';

  static const meals = [
    'Завтрак',
    'Обед',
    'Ужин',
    'Перекус',
  ];

  double get grams {
    return double.tryParse(
          gramsController.text.replaceAll(',', '.'),
        ) ??
        0;
  }

  @override
  void dispose() {
    gramsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final product = widget.product;

    final factor = grams / 100;
    final valid = grams > 0 && grams <= 5000;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(28),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SheetHandle(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor:
                        theme.colorScheme.primary.withOpacity(0.1),
                    child: Text(
                      product.emoji,
                      style: const TextStyle(fontSize: 27),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${product.kcal.round()} ккал на 100 г',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const SmallLabel('ПРИЁМ ПИЩИ'),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: meals.map((item) {
                  return ChoiceChip(
                    label: Text(item),
                    selected: meal == item,
                    onSelected: (_) {
                      setState(() {
                        meal = item;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 22),
              const SmallLabel('ВЕС ПРОДУКТА'),
              const SizedBox(height: 10),
              TextField(
                controller: gramsController,
                autofocus: true,
                onChanged: (_) {
                  setState(() {});
                },
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  suffixText: 'г',
                  hintText: '100',
                ),
              ),
              if (gramsController.text.isNotEmpty && !valid)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'Введите вес от 1 до 5000 г',
                    style: TextStyle(color: dangerColor),
                  ),
                ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary
                      .withOpacity(0.08),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    PreviewValue(
                      value: '${(product.kcal * factor).round()}',
                      label: 'ккал',
                    ),
                    PreviewValue(
                      value: formatNumber(
                        product.protein * factor,
                      ),
                      label: 'белки, г',
                    ),
                    PreviewValue(
                      value: formatNumber(
                        product.fat * factor,
                      ),
                      label: 'жиры, г',
                    ),
                    PreviewValue(
                      value: formatNumber(
                        product.carbs * factor,
                      ),
                      label: 'углеводы, г',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: valid
                      ? () {
                          Navigator.pop(
                            context,
                            FoodEntry(
                              product: product,
                              grams: grams,
                              meal: meal,
                            ),
                          );
                        }
                      : null,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text(
                    'Добавить в дневник',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* =========================================================
   СТАТИСТИКА
   ========================================================= */

class StatsPage extends StatelessWidget {
  const StatsPage({
    super.key,
    required this.goals,
    required this.nutrition,
  });

  final Goals goals;
  final NutritionSummary nutrition;

  @override
  Widget build(BuildContext context) {
    final remaining = goals.calories - nutrition.kcal;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const PageHeading(
          title: 'Статистика',
          subtitle: 'Сводка за сегодня',
        ),
        const SizedBox(height: 20),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SmallLabel('СЪЕДЕНО'),
              const SizedBox(height: 12),
              Text(
                '${nutrition.kcal.round()} ккал',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                remaining >= 0
                    ? 'Осталось ${remaining.round()} ккал'
                    : 'Сверх цели на '
                        '${remaining.abs().round()} ккал',
              ),
              const SizedBox(height: 16),
              Text(
                'Б ${formatNumber(nutrition.protein)} г · '
                'Ж ${formatNumber(nutrition.fat)} г · '
                'У ${formatNumber(nutrition.carbs)} г',
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const AppCard(
          child: Column(
            children: [
              Icon(
                Icons.insights_rounded,
                size: 38,
              ),
              SizedBox(height: 12),
              Text(
                'Графики за неделю и месяц',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Появятся после подключения истории по датам',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/* =========================================================
   ПРОФИЛЬ
   ========================================================= */

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.goals,
    required this.isDark,
    required this.onThemeChanged,
  });

  final Goals goals;
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const PageHeading(
          title: 'Профиль',
          subtitle: 'Цели и внешний вид',
        ),
        const SizedBox(height: 20),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SmallLabel('ДНЕВНАЯ НОРМА'),
              const SizedBox(height: 12),
              Text(
                '${goals.calories.round()} ккал',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Б ${goals.protein.round()} г · '
                'Ж ${goals.fat.round()} г · '
                'У ${goals.carbs.round()} г',
              ),
              const SizedBox(height: 5),
              Text('Вода: ${goals.water} мл'),
            ],
          ),
        ),
        const SizedBox(height: 14),
        AppCard(
          padding: EdgeInsets.zero,
          child: SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 6,
            ),
            secondary: Icon(
              isDark
                  ? Icons.dark_mode_rounded
                  : Icons.light_mode_rounded,
            ),
            title: const Text('Тёмная тема'),
            subtitle: const Text(
              'Переключение светлого и тёмного оформления',
            ),
            value: isDark,
            onChanged: onThemeChanged,
          ),
        ),
        const SizedBox(height: 24),
        const Center(
          child: Text(
            'STROXY-LUX-MAX · 0.1.0 Alpha',
          ),
        ),
      ],
    );
  }
}

/* =========================================================
   ОБЩИЕ КОМПОНЕНТЫ
   ========================================================= */

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.onSurface.withOpacity(0.07),
        ),
      ),
      child: child,
    );
  }
}

class PageHeading extends StatelessWidget {
  const PageHeading({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(subtitle),
      ],
    );
  }
}

class SmallLabel extends StatelessWidget {
  const SmallLabel(
    this.text, {
    super.key,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Theme.of(context)
            .colorScheme
            .onSurface
            .withOpacity(0.5),
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    );
  }
}

class DayStat extends StatelessWidget {
  const DayStat({
    super.key,
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}

class MacroCard extends StatelessWidget {
  const MacroCard({
    super.key,
    required this.title,
    required this.current,
    required this.goal,
    required this.color,
  });

  final String title;
  final double current;
  final double goal;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${current.round()} г',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            'из ${goal.round()} г',
            style: const TextStyle(fontSize: 10),
          ),
          const SizedBox(height: 10),
          ProgressLine(
            value: goal == 0
                ? 0
                : (current / goal)
                    .clamp(0.0, 1.0)
                    .toDouble(),
            color: color,
          ),
        ],
      ),
    );
  }
}

class ProgressLine extends StatelessWidget {
  const ProgressLine({
    super.key,
    required this.value,
    required this.color,
  });

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 7,
        backgroundColor: Theme.of(context)
            .colorScheme
            .onSurface
            .withOpacity(0.08),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 5,
      margin: const EdgeInsets.only(
        top: 10,
        bottom: 10,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .onSurface
            .withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class PreviewValue extends StatelessWidget {
  const PreviewValue({
    super.key,
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 9),
          ),
        ],
      ),
    );
  }
}

/* =========================================================
   ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ
   ========================================================= */

String formatNumber(double value) {
  if (value == value.roundToDouble()) {
    return value.toInt().toString();
  }

  return value.toStringAsFixed(1);
}

String todayLabel() {
  const months = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ];

  final now = DateTime.now();

  return 'Сегодня, ${now.day} ${months[now.month - 1]}';
}
