import 'package:cubit_example/add_count.dart';
import 'package:cubit_example/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_state.dart';
class HomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    print("built called");
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Text("Cubit Counter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text("You have pushed this button many times"),
            BlocBuilder<CounterCubit, CounterState>(builder: (_, state){
              return Text("${state.count}");
            })
            //Text("${context.watch<CounterCubit>().state}"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(
                context, MaterialPageRoute(
                builder: (context)=> AddCount()
            ));
          },
          child: Icon(Icons.keyboard_arrow_right_rounded),
          ),
    ));
  }
}
