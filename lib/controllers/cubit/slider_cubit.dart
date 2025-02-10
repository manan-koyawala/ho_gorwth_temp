import 'package:flutter_bloc/flutter_bloc.dart';

class SliderCubit extends Cubit<int> {
  SliderCubit() : super(0);

  void changeIndicator(int val) => emit(val);
  void resetIndicator(int val) => emit(0);
}
// mylearning detailed page slider
