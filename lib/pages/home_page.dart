import 'package:flutter/material.dart';
import 'package:frivia/pages/game_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  double? _deviceHeight, _deviceWidth;
  double _currentDifficulty = 1.0;
  final Map<double, String> _difficultyMap = {
    1.0: 'easy',
    2.0: 'medium',
    3.0: 'hard',
  };
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    _deviceWidth = MediaQuery.of(context).size.width;
    _deviceHeight = MediaQuery.of(context).size.height;

    return Scaffold(
        body: SafeArea(
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _titleUI(),
          _sliderUI(),
          _startButton(),
        ],
      )),
    ));
  }

  Widget _titleUI() {
    return Column(
      children: [
        Text(
          'Frivia',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          _difficultyMap[_currentDifficulty]!,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _sliderUI() {
    return Slider(
      value: _currentDifficulty,
      min: _difficultyMap.keys.first,
      max: _difficultyMap.keys.last,
      divisions: 2,
      onChanged: (double value) {
        setState(() {
          _currentDifficulty = value;
        });
      },
    );
  }

  Widget _startButton() {
    return MaterialButton(
      color: Colors.blue,
      minWidth: _deviceWidth! * 0.8,
      height: _deviceHeight! * 0.1,
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (BuildContext _context) {
            return GamePage(difficulty: _difficultyMap[_currentDifficulty]!.toLowerCase());
          }),
        );
      },
      child: Text(
        'Start Game',
        style: TextStyle(color: Colors.white, fontSize: 25),
      ),
    );
  }
}
