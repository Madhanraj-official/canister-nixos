import 'package:flutter/material.dart';

class {{*camel_case_file*}} extends StatefulWidget {
  const {{*camel_case_file*}}({Key? key}) : super(key: key);

  @override
  _{{*camel_case_file*}}State createState() => _{{*camel_case_file*}}State();
}

class _{{*camel_case_file*}}State extends State<{{*camel_case_file*}}> {
  @override
  Widget build(BuildContext context) {
    // {{*cursor*}}
    return Scaffold(
      appBar: AppBar(title: Text('{{*camel_case_file*}}')),
      body: Container(),
    );
  }
}
{{*end*}}