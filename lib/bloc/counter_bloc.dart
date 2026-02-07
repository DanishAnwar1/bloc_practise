import 'package:bloc_practise/bloc/counter_events.dart';
import 'package:bloc_practise/bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvents, CounterState> {
  CounterBloc() : super(CounterState(countervalue: 0)) {
    on<IncrementEvent>((event, emit) {
      emit(CounterState(countervalue: state.countervalue + 1));
    });
    on<DecrementEvent>((event, emit) {
      emit(CounterState(countervalue: state.countervalue - 1));
    });
  }
}
