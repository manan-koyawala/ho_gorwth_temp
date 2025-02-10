import 'package:flutter_bloc/flutter_bloc.dart';

class DotIndicatorCubit extends Cubit<int> {
  DotIndicatorCubit() : super(0);

  void changeIndicator(int val) => emit(val);
  void resetIndicator(int val) => emit(0);
}
