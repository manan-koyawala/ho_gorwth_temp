import 'package:flutter_bloc/flutter_bloc.dart';

class ScrollCubit extends Cubit<ScrollVisibilityState> {
  ScrollCubit() : super(ScrollVisibilityState(false));

  // Method to update the visibility based on scroll position
  void updateVisibility(double offset, double screenHeight) {
    if (offset >= (screenHeight / 5)) {
      emit(ScrollVisibilityState(true)); // FAB visible
    } else {
      emit(ScrollVisibilityState(false)); // FAB hidden
    }
  }

  void resetVisibility() {
    emit(ScrollVisibilityState(false));
  }
}

// State for scroll visibility
class ScrollVisibilityState {
  final bool isFabVisible;

  ScrollVisibilityState(this.isFabVisible);
}
