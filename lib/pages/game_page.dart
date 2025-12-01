import 'package:flutter/material.dart';
import 'package:frivia/providers/game_page_provider.dart';
import 'package:provider/provider.dart';

class GamePage extends StatelessWidget{
final String difficulty;
double? _deviceHeight, _deviceWidth;
GamePageProvider? _pageProvider;

GamePage({required this.difficulty});

@override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return ChangeNotifierProvider(
      create: (_context) => GamePageProvider(context: context, difficulty: difficulty),
      child: _buildUI(),
    );
  }

  Widget _buildUI(){
    return Builder(
      builder: (_context) {
        _pageProvider = _context.watch<GamePageProvider>();
        if(_pageProvider!.questions == null){
          return const Center(child: CircularProgressIndicator(color: Colors.white,),);
        } else {
          return Scaffold(
          appBar: AppBar(
            title: Text('Friviaaaa'),
          ),
          body: SafeArea(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: _deviceWidth! * 0.05,
                vertical: _deviceHeight! * 0.05,
              ),
              child: _gameUI(),
            ),
          ),
        );
        }
      }
    );
  }

  Widget _gameUI(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _difficulty(),
        _questionUI(), 
        Column(
          children: [
            _trueButton(),
            SizedBox(height: _deviceHeight! * 0.03),
            _falseButton(),
          ],
        ),
      ],
    );
  }
  Widget _difficulty(){
    return Text(
       difficulty,
       style: TextStyle(
        color: Colors.white,
        fontSize: 20,
       ),
    );
  }
   Widget _questionUI(){
    return Text(_pageProvider!.getCurrentQuestionText(), style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w400),);
   }

   Widget _trueButton(){
    return MaterialButton(
      onPressed: (){
        _pageProvider!.answerQuestion("True");
      },
      minWidth: _deviceWidth! * 0.8,
      height: _deviceHeight! * 0.1,
      color: Colors.green,
      child: Text("True", style: TextStyle(color: Colors.white, fontSize: 20),),
    );
   }

    Widget _falseButton(){
    return MaterialButton(
      onPressed: (){
        _pageProvider!.answerQuestion("False");
      },
      minWidth: _deviceWidth! * 0.8,
      height: _deviceHeight! * 0.1,
      color: Colors.red,
      child: Text("False", style: TextStyle(color: Colors.white, fontSize: 20),),
    );
   }
}