// ignore_for_file: unused_import, unused_local_variable
import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:dart_core_extensions/src/time/duration_eta_extensions.dart';

void main() async {
  final m = {
    "name": 'thancoder',
    'age': 30,
    'height': 5.6,
    'isMeal': true,
    'sub_map': {'name': 'sub than'},
    // 'list': ['one'],
    'list':[
      {'name':'one'},
      {'name':'two'},
      {'name':'three'},
    ]
    // 'list': [true,false,true],
    // 'list': [1.1,2.3, ],
    // 'list_num': [1,2,3,4],
  };
  print(m.listOr<Map>('list',));
  
}
