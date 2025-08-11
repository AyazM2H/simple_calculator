import 'package:calculator/widget/cal_Button.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String input = '0', output = '0', operator = '0';
  double num1 = 0, num2 = 0;

  void calculationfunction(String value) {
    setState(() {
      if (value == 'C') {
        input = '0';
        output = '0';
        operator = '';
        num1 = 0;
        num2 = 0;
      }else if(value == '='){
        num2 = double.parse(input);
        if(operator == '+'){
          output = (num1 + num2).toString();
        }else if(operator == '-'){
          output = (num1 - num2).toString();
        }else if(operator == 'x'){
          output = (num1 * num2).toString();
        }else if(operator == '÷'){
          output = num2 != 0 ? (num1 / num2).toString(): 'Error';
        }
      }else if(['+','-','x','÷'].contains(value)){
        num1 = double.parse(input);
        operator = value;
        input = '';
      }else{
        if(input == '0'){
          input = value;
        }else{
          input += value;
        }
        output = input;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Calculator',
          style: TextStyle(fontSize: 30, color: Colors.black),
        ),
      ),

      backgroundColor: Colors.white,

      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Container(
                alignment: Alignment.bottomRight,
                child: Text(
                  output,
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: [
              calculatorButton(onClick: () => calculationfunction('7'), text: '7'),
              calculatorButton(onClick: () => calculationfunction('8'), text: '8'),
              calculatorButton(onClick: () => calculationfunction('9'), text: '9'),
              calculatorButton(
                onClick: () => calculationfunction('÷'),
                text: '÷',
                background_color: Colors.black,
                text_color: Colors.blue,
                stroke_color: Colors.blue,
              ),
            ],
          ),
          Row(
            children: [
              calculatorButton(onClick: () => calculationfunction('4'), text: '4'),
              calculatorButton(onClick: () => calculationfunction('5'), text: '5'),
              calculatorButton(onClick: () => calculationfunction('6'), text: '6'),
              calculatorButton(
                onClick: () => calculationfunction('x'),
                text: 'x',
                background_color: Colors.black,
                text_color: Colors.blue,
                stroke_color: Colors.blue,
              ),
            ],
          ),
          Row(
            children: [
              calculatorButton(onClick: () => calculationfunction('1'), text: '1'),
              calculatorButton(onClick: () => calculationfunction('2'), text: '2'),
              calculatorButton(onClick: () => calculationfunction('3'), text: '3'),
              calculatorButton(
                onClick: () => calculationfunction('-'),
                text: '-',
                background_color: Colors.black,
                text_color: Colors.blue,
                stroke_color: Colors.blue,
              ),
            ],
          ),
          Row(
            children: [
              calculatorButton(
                onClick: () => calculationfunction('C'),
                text: 'C',
                background_color: Colors.red,
                text_color: Colors.white,
              ),
              calculatorButton(onClick: () => calculationfunction('0'), text: '0'),
              calculatorButton(
                onClick: () => calculationfunction('='),
                text: '=',
                background_color: Colors.orange,
                text_color: Colors.white,
              ),
              calculatorButton(
                onClick: () => calculationfunction('+'),
                text: '+',
                background_color: Colors.black,
                text_color: Colors.blue,
                stroke_color: Colors.blue,
              ),
            ],
          ),
          SizedBox(height: 45),
        ],
      ),
    );
  }
}
