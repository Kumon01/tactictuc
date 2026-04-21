import 'package:flutter/material.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> board = List.filled(9, '');
  bool isPlayerXTurn = true;
  String gameStatus = 'Player X Turn';
  int playerXScore = 0;
  int playerOScore = 0;
  String? winner;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0004FF), 
              Color(0xFF641EB5), 
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              _buildScoreBoard(),
              
              const SizedBox(height: 15),

              _buildGameStatus(),
              
              const SizedBox(height: 20),

              Expanded(
                child: Center(
                  child: _buildGameBoard(),
                ),
              ),

              if (winner != null) _buildPlayAgainButton(),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreBoard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF7B68EE).withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    playerXScore.toString(),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'Player X',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF7B68EE).withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    playerOScore.toString(),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'Player O',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameStatus() {
    Color statusColor;
    
    if (winner == 'X') {
      statusColor = const Color(0xFFFF6B9D); 
    } else if (winner == 'O') {
      statusColor = const Color(0xFF7B68EE); 
    } else if (winner == 'DRAW') {
      statusColor = const Color(0xFF00D9FF); 
    } else {
      statusColor = const Color(0xFF7B68EE).withOpacity(0.7);
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        gameStatus,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildGameBoard() {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF7B68EE).withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
        ),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemCount: 9,
          itemBuilder: (context, index) {
            return _buildGridCell(index);
          },
        ),
      ),
    );
  }

  Widget _buildGridCell(int index) {
    return GestureDetector(
      onTap: () => _handleCellTap(index),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF9B8CFF).withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: board[index].isEmpty
              ? const SizedBox() 
              : Text(
                  board[index],
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: board[index] == 'X' 
                        ? const Color(0xFFFF1744)
                        : const Color(0xFF2196F3), 
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildPlayAgainButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: _resetGame,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00FF88),
            foregroundColor: const Color(0xFF0004FF),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            'play again',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }

  void _handleCellTap(int index) {
    if (board[index] != '' || winner != null) return;

    setState(() {
      board[index] = isPlayerXTurn ? 'X' : 'O';

      _checkWinner();
      
      if (winner == null) {
        isPlayerXTurn = !isPlayerXTurn;
        gameStatus = isPlayerXTurn ? 'Player X Turn' : 'Player O Turn';
      }
    });
  }

  void _checkWinner() {
    const winPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], 
      [0, 3, 6], [1, 4, 7], [2, 5, 8], 
      [0, 4, 8], [2, 4, 6], 
    ];

    for (var pattern in winPatterns) {
      String a = board[pattern[0]];
      String b = board[pattern[1]];
      String c = board[pattern[2]];

      if (a != '' && a == b && b == c) {
        setState(() {
          winner = a;
          gameStatus = 'Player $a Wins!';

          if (a == 'X') {
            playerXScore++;
          } else {
            playerOScore++;
          }
        });
        return;
      }
    }

    if (!board.contains('')) {
      setState(() {
        winner = 'DRAW';
        gameStatus = 'DRAW!';
      });
    }
  }

  void _resetGame() {
    setState(() {
      board = List.filled(9, '');
      isPlayerXTurn = true;
      gameStatus = 'Player X Turn';
      winner = null;
    });
  }
}