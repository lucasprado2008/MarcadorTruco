import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int clicksSecretos = 0;
  int pontosNos = 0, pontosEles = 0, partidasNos = 0, partidasEles = 0;
  @override
  Widget build(BuildContext context) {
    bool horizontal =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          actions: [IconButton(onPressed: reiniciar, icon: Icon(Icons.refresh))],
          title: Text(
            'Marcador de Truco ♥️♦️♠️♣️',
            style: TextStyle(color: Colors.red),
          ),
          backgroundColor: const Color.fromARGB(255, 150, 150, 150),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: horizontal
             ?Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: conteudo(),
            )
            : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: conteudo(),
            )
          ),
        ),
      ),
    );
  }

  void aumentaUm() {
    setState(() {
      pontosNos++;

      if (pontosNos >= 12) {
        pontosNos = 0;
        pontosEles = 0;
        partidasNos++;
      }
    });
  }

  void aumentaTres() {
    setState(() {
      pontosNos = pontosNos + 3;

      if (pontosNos >= 12) {
        pontosNos = 0;
        pontosEles = 0;
        partidasNos++;
      }
    });
  }

  void diminuiUm() {
    setState(() {
      if (pontosNos > 0) {
        pontosNos--;
      }
    });
  }

  void aumentaUmE() {
    setState(() {
      pontosEles++;

      if (pontosEles >= 12) {
        pontosEles = 0;
        pontosNos = 0;
        partidasEles++;
      }
    });
  }

  void aumentaTresE() {
    setState(() {
      pontosEles = pontosEles + 3;

      if (pontosEles >= 12) {
        pontosEles = 0;
        pontosNos = 0;
        partidasEles++;
      }
    });
  }

  void diminuiUmE() {
    setState(() {
      if (pontosEles > 0) {
        pontosEles--;
      }
    });
  }

  List<Widget> conteudo() {
    return [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Nós',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text('Pontuação: $pontosNos', style: TextStyle(fontSize: 18)),
              Row(
                spacing: 16,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: aumentaUm,
                    child: Text(
                      '+1',
                      style: TextStyle(color: Colors.lightGreen),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: aumentaTres,
                    child: Text('+3', style: TextStyle(color: Colors.green)),
                  ),
                  ElevatedButton(
                    onPressed: diminuiUm,
                    child: Text('-1', style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Text('Partidas: $partidasNos', style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () => onTapClick(),
                child: 
              Text(
                'Eles',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              )),
              Text('Pontuação: $pontosEles', style: TextStyle(fontSize: 18)),
              Row(
                spacing: 16,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: aumentaUmE,
                    child: Text(
                      '+1',
                      style: TextStyle(color: Colors.lightGreen),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: aumentaTresE,
                    child: Text('+3', style: TextStyle(color: Colors.green)),
                  ),
                  ElevatedButton(
                    onPressed: diminuiUmE,
                    child: Text('-1', style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Text('Partidas: $partidasEles', style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    ];
  }

  void onTapClick() {
    clicksSecretos++;
    if (clicksSecretos >= 5) {
      setState(() {
        Timer.periodic(Duration(minutes: 5), 
        (timer) {
         if (pontosNos - pontosEles > 2){
          setState(() {
            pontosEles ++;
          });
         } 
        });
      });
    }
  }

  void reiniciar() {
    setState(() {
      pontosEles = 0;
      pontosNos = 0;
      partidasEles = 0;
      partidasNos = 0;
    });
  }
}
