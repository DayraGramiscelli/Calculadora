import 'package:calculadora/enums/operation_type.dart';
import 'package:calculadora/widgets/button_widget.dart';
import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  late String displayNumber;
  OperationTypeEnum? operationType;

  @override
  void initState() {
    displayNumber = '0';
    super.initState();
  }

  void setOperationType(OperationTypeEnum newType) {
    setState(() {
      operationType = newType;
      displayNumber += newType.symbol;
    });
  }

  void clear() {
    setState(() {
      displayNumber = '0';
      operationType = null;
    });
  }

  void addNumber(String stringNumber) {
    setState(() {
      displayNumber += stringNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora')),
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.maxFinite,
            color: Colors.black12,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Text(
                displayNumber,
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(height: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ButtonWidget(
                    text: 'C',
                    color: Colors.red,
                    onPressed: () {
                      clear();
                    },
                  ),
                  ButtonWidget(
                    text: '\u232B',
                    color: Colors.orange,
                    onPressed: () {},
                  ),
                  ButtonWidget(
                    text: '/',
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () {
                      setOperationType(OperationTypeEnum.division);
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  ButtonWidget(
                    text: '7',
                    onPressed: () {
                      addNumber('7');
                    },
                  ),
                  ButtonWidget(text: '8', onPressed: () {
                      addNumber('8');}),
                  ButtonWidget(text: '9', onPressed: () {
                      addNumber('9');}),
                  ButtonWidget(
                    text: 'x',
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () {
                      setOperationType(OperationTypeEnum.multiplication);
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  ButtonWidget(text: '4', onPressed: () {
                      addNumber('4');}),
                  ButtonWidget(text: '5', onPressed: () {
                      addNumber('5');}),
                  ButtonWidget(text: '6', onPressed: () {
                      addNumber('6');}),
                  ButtonWidget(
                    text: '-',
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () {
                      setOperationType(OperationTypeEnum.subtraction);
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  ButtonWidget(text: '1', onPressed: () {
                      addNumber('1');}),
                  ButtonWidget(text: '2', onPressed: () {
                      addNumber('2');}),
                  ButtonWidget(text: '3', onPressed: () {
                      addNumber('3');}),
                  ButtonWidget(
                    text: '+',
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () {
                      setOperationType(OperationTypeEnum.addition);
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  ButtonWidget(text: '0', onPressed: () {
                      addNumber('0');}),
                  ButtonWidget(text: ',', onPressed: () {
                      addNumber(',');}),
                  ButtonWidget(
                    text: '=',
                    color: Colors.green,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
