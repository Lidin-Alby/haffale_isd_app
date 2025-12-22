import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_state.dart';

class AddCubit extends Cubit<AddState> {
  AddCubit() : super(AddState());
  void toggleFloatingActionButton() {
    emit(AddState(isOpen: !state.isOpen));
  }
}
