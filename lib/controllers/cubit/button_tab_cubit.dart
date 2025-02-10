import '../../utilities/package_export.dart';

class ButtonTabCubit extends Cubit<int> {
  ButtonTabCubit() : super(0);

  void changeButtonTab(int val) => emit(val);
  void resetButtonTab() => emit(0);
}
