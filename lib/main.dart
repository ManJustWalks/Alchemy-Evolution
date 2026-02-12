import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const AlchemyGame());

class AlchemyGame extends StatelessWidget {
  const AlchemyGame({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark(useMaterial3: true),
    home: const GameScreen(),
  );
}

class ElementData {
  final int id;
  final String name, icon;
  ElementData(this.id, this.name, this.icon);
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final List<ElementData> _lib = [
    ElementData(0, "Огонь", "🔥"), ElementData(1, "Вода", "💧"),
    ElementData(2, "Земля", "🌱"), ElementData(3, "Воздух", "💨"),
    ElementData(4, "Лава", "🌋"), ElementData(5, "Пар", "♨️"),
    ElementData(6, "Грязь", "💩"), ElementData(7, "Пыль", "🧹"),
    ElementData(8, "Энергия", "⚡"), ElementData(9, "Дождь", "🌦️"),
    ElementData(10, "Море", "🌊"), ElementData(11, "Жизнь", "🧬"),
    ElementData(12, "Бактерия", "🦠"), ElementData(13, "Камень", "🪨"),
    ElementData(14, "Металл", "🔗"), ElementData(15, "Песок", "⏳"),
    ElementData(16, "Стекло", "💎"), ElementData(17, "Растение", "🌿"),
    ElementData(18, "Дерево", "🌳"), ElementData(19, "Уголь", "🪵"),
    ElementData(20, "Оружие", "🗡️"), ElementData(21, "Инструмент", "🛠️"),
    ElementData(22, "Глина", "🧱"), ElementData(23, "Керамика", "🏺"),
    ElementData(24, "Человек", "👤"), ElementData(25, "Спирт", "🍷"),
    ElementData(26, "Порох", "💣"), ElementData(27, "Птица", "🐦"),
    ElementData(28, "Яйцо", "🥚"), ElementData(29, "Рыба", "🐟"),
    ElementData(30, "Водоросли", "🍀"), ElementData(31, "Гриб", "🍄"),
    ElementData(32, "Меч", "⚔️"), ElementData(33, "Электричество", "🔌"),
    ElementData(34, "Труп", "💀"), ElementData(35, "Зомби", "🧟"),
    ElementData(36, "Солнце", "☀️"), ElementData(37, "Облако", "☁️"),
    ElementData(38, "Небо", "🌌"), ElementData(39, "Бумага", "📄"),
    ElementData(40, "Книга", "📖"), ElementData(41, "Часы", "⌚"),
    ElementData(42, "Ракета", "🚀"), ElementData(43, "Золото", "💰"),
    ElementData(44, "Феникс", "🐦‍🔥"), ElementData(45, "Сталь", "🔩"),
    ElementData(46, "Автомобиль", "🚗"), ElementData(47, "Компьютер", "💻"),
    ElementData(48, "ИИ", "🤖"), ElementData(49, "Атом", "⚛️"),
    ElementData(50, "Вулкан", "🌋"), ElementData(51, "Остров", "🏝️"),
    ElementData(52, "Пляж", "🏖️"), ElementData(54, "Хлеб", "🍞"),
    ElementData(56, "Дом", "🏠"), ElementData(57, "Город", "🏙️"),
    ElementData(59, "Луна", "🌙"),
  ];

  late List<ElementData> _unlocked = _lib.sublist(0, 4);
  List<ElementData?> _slots = [null, null, null];
  ElementData? _currentRes;
  bool _isNew = false;

  final Map<String, int> _recipes = {
    "0+2": 4, "0+1": 5, "1+2": 6, "2+3": 7, "0+3": 8, "1+3": 9, "1+1": 10,
    "0+11": 8, "8+11": 12, "4+1": 13, "0+13": 14, "3+13": 15, "0+15": 16,
    "17+2": 18, "0+18": 19, "14+14": 45, "14+24": 21, "6+2": 22, "0+22": 23,
    "11+22": 24, "5+12": 25, "19+0": 26, "3+11": 27, "27+27": 28, "1+11": 29,
    "1+17": 30, "2+12": 31, "14+20": 32, "8+14": 33, "0+24": 34, "12+34": 35,
    "3+8": 36, "3+9": 37, "3+37": 38, "18+21": 39, "39+39": 40, "15+16": 41,
    "14+26": 42, "14+36": 43, "0+27": 44, "45+21": 46, "33+45": 47, "47+11": 48,
    "13+13": 50, "10+2": 51, "15+51": 52, "1+2": 17, "13+22": 56, "56+56": 57, "36+13": 59,
  };

  int _pot(ElementData el) => _recipes.entries.where((r) => r.key.split('+').contains(el.id.toString()) && !_unlocked.any((u) => u.id == r.value)).length;

  bool _canMix() {
    var ids = _slots.whereType<ElementData>().map((e) => e.id).toList()..sort();
    return ids.length >= 2 && _recipes.containsKey(ids.join("+")) && !_unlocked.any((e) => e.id == _recipes[ids.join("+")]);
  }

  void _mix() {
    var ids = _slots.whereType<ElementData>().map((e) => e.id).toList()..sort();
    int? resId = _recipes[ids.join("+")];
    if (resId != null) {
      setState(() {
        _currentRes = _lib[resId];
        _unlocked.insert(0, _currentRes!);
        _isNew = true;
        HapticFeedback.mediumImpact();
      });
      Future.delayed(const Duration(milliseconds: 600), () => setState(() => _isNew = false));
    }
    setState(() => _slots = [null, null, null]);
    _unlocked.removeWhere((el) => el.id > 3 && _pot(el) == 0);
  }

  @override
  Widget build(BuildContext context) {
    bool ok = _canMix();
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Stack(children: [
        Column(children: [
          const SizedBox(height: 60),
          Text("${_unlocked.length} / ${_lib.length}", style: const TextStyle(fontSize: 10, color: Colors.white24)),
          Expanded(flex: 3, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) => Row(children: [
              _slot(i), if (i < 2) Container(width: 20, height: 2, color: ok ? Colors.amber : Colors.white10),
            ]))),
            const SizedBox(height: 40),
            ElevatedButton(onPressed: ok ? _mix : null, child: const Text("СИНТЕЗ")),
          ])),
          Expanded(flex: 2, child: _grid()),
        ]),
        if (_isNew) _overlay(),
      ]),
    );
  }

  Widget _slot(int i) => GestureDetector(
    onTap: () => setState(() => _slots[i] = null),
    child: Container(
      width: 70, height: 90, margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white10)),
      child: Center(child: Text(_slots[i]?.icon ?? "", style: const TextStyle(fontSize: 30))),
    ),
  );

  Widget _grid() => GridView.builder(
    padding: const EdgeInsets.all(20),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5, mainAxisSpacing: 10, crossAxisSpacing: 10),
    itemCount: _unlocked.length,
    itemBuilder: (context, i) {
      final el = _unlocked[i];
      int p = _pot(el);
      return InkWell(
        onTap: () => setState(() { int idx = _slots.indexOf(null); if (idx != -1) _slots[idx] = el; }),
        child: Stack(clipBehavior: Clip.none, children: [
          Container(decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(8)), child: Center(child: Text(el.icon, style: const TextStyle(fontSize: 24)))),
          Positioned(right: -2, top: -2, child: CircleAvatar(radius: 7, backgroundColor: Colors.amber, child: Text(p.toString(), style: const TextStyle(fontSize: 7, color: Colors.black, fontWeight: FontWeight.bold)))),
        ]),
      );
    },
  );

  Widget _overlay() => Container(
    color: Colors.black.withOpacity(0.9), width: double.infinity,
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text("ОТКРЫТИЕ!", style: TextStyle(color: Colors.amber, letterSpacing: 5)),
      Text(_currentRes!.icon, style: const TextStyle(fontSize: 100)),
      Text(_currentRes!.name.toUpperCase(), style: const TextStyle(fontSize: 20)),
    ]),
  );
}
