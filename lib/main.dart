import 'package:flutter/material.dart';

void main() {
  runApp(PayrollTaxApp());
}

class PayrollTaxApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Payroll & Tax Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false, // Remove debug banner
      home: PayrollCalculator(),
    );
  }
}

class PayrollCalculator extends StatefulWidget {
  @override
  _PayrollCalculatorState createState() => _PayrollCalculatorState();
}

class _PayrollCalculatorState extends State<PayrollCalculator> {
  final TextEditingController _salaryController = TextEditingController();
  double _grossSalary = 0.0;
  double _tax = 0.0;
  double _netSalary = 0.0;
  String _errorMessage = '';

  void _calculateTaxAndSalary() {
    double salary = double.tryParse(_salaryController.text) ?? -1.0;

    if (salary == -1.0) {
      setState(() {
        _errorMessage = 'Please enter a valid number';
      });
      return;
    }

    setState(() {
      _errorMessage = '';
    });

    double tax = 0.0;

    if (salary <= 5000) {
      tax = salary * 0.10;
    }
    else if (salary <= 10000) {
      tax = 5000 * 0.10 + (salary - 5000) * 0.15;
    }
    else {
      tax = 5000 * 0.10 + 5000 * 0.15 + (salary - 10000) * 0.20;
    }

    double netSalary = salary - tax;

    setState(() {
      _grossSalary = salary;
      _tax = tax;
      _netSalary = netSalary;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Payroll & Tax Calculator', textAlign: TextAlign.center),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Enter Gross Salary:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Container(
                width: 250,
                child: TextField(
                  controller: _salaryController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'Enter salary amount',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  ),
                  style: TextStyle(fontSize: 18),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calculateTaxAndSalary,
                child: Text('Calculate', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  textStyle: TextStyle(fontSize: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              SizedBox(height: 20),
              if (_errorMessage.isNotEmpty)
                Text(
                  _errorMessage,
                  style: TextStyle(color: Colors.red, fontSize: 18),
                ),
              if (_errorMessage.isEmpty && _grossSalary > 0)
                Column(
                  children: [
                    SizedBox(height: 20),
                    Text('Gross Salary: \$$_grossSalary', style: TextStyle(fontSize: 22)),
                    SizedBox(height: 10),
                    Text('Tax Deducted: \$$_tax', style: TextStyle(fontSize: 22)),
                    SizedBox(height: 10),
                    Text('Net Salary: \$$_netSalary', style: TextStyle(fontSize: 22)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
