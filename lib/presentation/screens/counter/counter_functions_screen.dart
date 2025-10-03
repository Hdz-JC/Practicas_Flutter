import 'package:flutter/material.dart';

class CounterFunctionsScreen extends StatefulWidget
{
  const CounterFunctionsScreen({super.key});

  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}

class _CounterFunctionsScreenState extends State<CounterFunctionsScreen>
{
  int clickCounter = 0;

  @override
  Widget build(BuildContext context)
  {
    return Scaffold
    (
      appBar: appBarHdz(),
      body: bodyHdz(clickCounter),
      floatingActionButton: logicaBotones(),
    );
  }

  //Funcion AppBar
  appBarHdz(){
    return AppBar(title: const Text('Contador modificado por Hdz',
    style: TextStyle(fontSize:20,fontWeight: FontWeight.bold),),
        actions: 
        [
          IconButton
          (
            icon: const Icon(Icons.refresh_rounded),
            onPressed: ()
            {
              setState(() 
              {
                resetCounter();
              });
            },
          )
        ]
    );
  }

  bodyHdz(int clickCounter){
    return Center
      (
        child: Column
        (
          mainAxisAlignment: MainAxisAlignment.center,
          children: 
          [
            Text('$clickCounter',
            style: TextStyle(
              fontSize: 160, fontWeight: FontWeight.w100)),

              Text('Click${clickCounter == 1 ? '' : 's'}',
              style: TextStyle(fontSize: 25))
          ],
        ),
      );
  }

  logicaBotones(){
    return Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: 
        [
          CustomButton
          (
            icon: Icons.refresh_rounded,
            onPressed: ()
            {
              resetCounter();
            },
          ),
          const SizedBox(height: 10),
          CustomButton
          (
            icon: Icons.exposure_minus_1_outlined,
            onPressed: ()
            {
              decrementCounter();
            },
          ),
          const SizedBox(height: 10),
          CustomButton
          (
            icon: Icons.exposure_plus_1_outlined,
            onPressed: ()
            {
              incrementCounter();
            },
          ),
        ],
      );
  }

  void resetCounter(){
    clickCounter = 0;
    setState(() {});
  }

  void decrementCounter(){
    if(clickCounter == 0) return;
    clickCounter--;
    setState(() {});
  }

  void incrementCounter(){
    clickCounter++;
    setState(() {});
  }
    
}



class CustomButton extends StatelessWidget
{
  final IconData icon;
  final VoidCallback? onPressed;

  const CustomButton
  ({
    super.key,
    required this.icon,
    required this.onPressed
  });

  @override
  Widget build(BuildContext context)
  {
    return FloatingActionButton
    (
      enableFeedback: true,
      elevation: 5,
      onPressed: onPressed,
      child: Icon(icon),
    );
  }

  

}

