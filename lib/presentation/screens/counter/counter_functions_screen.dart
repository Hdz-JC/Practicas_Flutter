import 'package:flutter/material.dart';

class CounterFunctionsScreen extends StatefulWidget {
  const CounterFunctionsScreen({super.key});

  @override
  State<CounterFunctionsScreenState> createState() => _CounterFunctionsScreenState();
}

class _CounterFunctionsScreenState extends State<CounterFunctionsScreen>{
  int clickCounter = 0;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conuter Functions'),
        actions: [
          IconButton(
            icon: const Icon(Icon.refres_rounded),
            onPressed: (){
              setState(() {
                clickCounter = 0;
              });
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$clickCounter',
            style: const TextStyle(
              fontSize: 160,fontWeight: FontWeight.w100)),
              )

              Text('Click${clickCounter == 1? '' : 's'}'),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomButton(
            icon: Icons.exposure_minus_1_outlined,
            onPressed: (){
              if (clickCounter ==0) return;
              clickCounter--;
              setState(() {});
            },
          ),
          const SizedBox(height: 10),
          CustomButton(
            icon:
          )
        ],
      ),
    )
  }
}
  
