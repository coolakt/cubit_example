import 'package:cubit_example/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState>{
  CounterCubit() : super(CounterState(count: 0));

  incrementEvent(){
    emit(CounterState(count: state.count+1));
  }

  decrementEvent(){
    if(state.count>0){
      emit(CounterState(count: state.count-1)
      );
    }
  }
}