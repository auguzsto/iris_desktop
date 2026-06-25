import 'package:desktop/core/iris/iris.dart';
import 'package:desktop/core/iris/iris_result.dart';

class Patients {

  final String _irisClassname = "Domain.Patients";
  static String irisClassname = Patients()._irisClassname;
  
  
  static Future<IrisResult<int, Map<String, dynamic>>> all() async {
    return await Iris.classMethod(classname: Patients.irisClassname, method: "All");
  }

  static Future<IrisResult<int, Map<String, dynamic>>> add(String fullname) async {
    return await Iris.classMethod(classname: Patients.irisClassname, method: "Add", args: [fullname]);
  }

  static Future<IrisResult<int, Map<String, dynamic>>> delete(int id) async {
    return await Iris.classMethod(classname: Patients.irisClassname, method: "Delete", args: [id]);
  }
}