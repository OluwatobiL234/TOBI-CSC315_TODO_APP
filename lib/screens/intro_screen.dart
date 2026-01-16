import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({Key? key}) : super(key: key);

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  PageController _controller = PageController();
  bool onLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
          children: [
            PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  onLastPage = (index == 2);
                  print("$index, $onLastPage");
                });
              },
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
            colors: [Colors.green, Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                  ),
                  child: Image.asset('assets/images/running.png'),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Colors.green, Colors.white],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight)
                  ),
                  child: Image.asset('assets/images/jumping.png'),
                ),
                Container(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [Colors.green, Colors.white],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight)
                  ),
                  child: Image.asset('assets/images/cleaning.png'),
                )
              ],
            ),
            Container(
              alignment: Alignment(0, 0.85),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, 'tasks');
                    },
                    child: Text(
                      'skip',
                      style: TextStyle(color: Colors.grey,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                    ),
                  ),
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 3,
                    effect: SwapEffect(
                        dotColor: Colors.grey,
                        activeDotColor: Colors.green,
                        type: SwapType.yRotation),
                  ),
                  onLastPage
                      ? GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, 'tasks');
                      },
                      child: Text('done', style: TextStyle(color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,)))
                      : GestureDetector(
                    onTap: () {
                      _controller.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeIn);
                    },
                    child: Icon(
                      Icons.arrow_forward,
                      color: Colors.grey,
                    ),
                  )
                ],
              ),
            )
          ],
        ));
  }
}