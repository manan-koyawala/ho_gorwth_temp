import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class ExpansionCubit extends Cubit<int> {
  ExpansionCubit() : super(0);
  changeIndex(int val) => emit(val);
  resetIndex() => emit(0);
}
