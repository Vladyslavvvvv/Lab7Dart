import 'package:flutter/material.dart';

void main() {
  double a = 33;
  double b = 43;
  double c = 62;

  double x = 3;

  double fLayer = x * (a + b + c);
  double sLayer = x * (b + c);
  double tLayer = x * (c);

  runApp(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        alignment: AlignmentDirectional.topStart,
        child: Stack(
          alignment: AlignmentDirectional.bottomEnd,
          textDirection: TextDirection.ltr,
          children: [
            Container(width: fLayer * 2, height: fLayer, color: Colors.yellow),

            Container(
              width: sLayer * 2,
              height: sLayer,
              decoration: BoxDecoration(
                color: Colors.green,
                border: Border.all(color: Colors.red, width: 1),
              ),
            ),

            Container(
              width: tLayer * 2,
              height: tLayer,
              decoration: BoxDecoration(
                color: Colors.blue,
                border: Border(
                  top: BorderSide(color: Colors.red, width: 1),
                  left: BorderSide(color: Colors.red, width: 1),
                ),
              ),
            ),

            Container(
              width: tLayer / 1.5,
              height: tLayer / 2,
              color: const Color.fromARGB(255, 170, 140, 180),
              child: Stack(
                children: [
                  Positioned(
                    top: 10 * x,
                    left: 15 * x,
                    child: Text(
                      'I love',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                        fontSize: 5 * x,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 15 * x,
                    left: 6 * x,
                    child: Text(
                      'programming',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                        fontSize: 5 * x,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
