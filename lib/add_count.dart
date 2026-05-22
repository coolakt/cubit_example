
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_cubit.dart';

class AddCount extends StatelessWidget {
  const AddCount({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text("Add count"),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(onPressed: (){
              context.read<CounterCubit>().incrementEvent();
            }, icon: Icon(Icons.add)),
            IconButton(onPressed: (){
              context.read<CounterCubit>().decrementEvent();
            }, icon: Icon(Icons.remove))
          ],
        ),
      ),
    ));
  }
}
