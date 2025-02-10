import 'package:flutter_bloc/flutter_bloc.dart';

class TopBannerCubit extends Cubit<bool> {
  TopBannerCubit() : super(true);

  void changeBannerState(bool val) => emit(val);
  void resetBannerState(bool val) => emit(true);
}
