import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:run/Controller/Control.dart';
import 'package:run/Core/Colors.Dart';
import 'package:run/Core/Sizes.dart';
import 'package:run/Core/Strings.dart';
import 'package:run/view/Infocard.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

// -------------------------Main app
class _MyApp extends State<MyApp> {
  _MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(create: (_) => DiCubit(), child: const Discreen()),
    );
  }
}

class Discreen extends StatefulWidget {
  const Discreen({super.key});

  @override
  State<Discreen> createState() => _DiscreenState();
}

class _DiscreenState extends State<Discreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DiCubit>();

    return Scaffold(
      backgroundColor: jejeColors.sWhite,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: jejeColors.periwinkleBlue,
        title: RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: Sizes.s20,
              fontWeight: FontWeight.bold,
              //color: jejeColors.pinkBlush,
            ),
            children: [
              TextSpan(
                text: "Jumana's ",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 255, 255, 255),
                ),
              ),
              const TextSpan(text: "Dictionary"),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              onSubmitted: (value) => cubit.search(value.trim()),
              decoration: InputDecoration(
                hintText: "Write a word ... ",
                filled: true,
                fillColor: jejeColors.pinkBlush,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Sizes.s16),
                ),

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
            SizedBox(height: Sizes.s16),
            Expanded(
              child: BlocBuilder<DiCubit, BaseState>(
                builder: (context, state) {
                  if (state is LoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is FailureState) {
                    return Center(
                      child: Text(
                        state.errorMessage,
                        style: TextStyle(color: Colors.redAccent),
                      ),
                    );
                  } else if (state is SuccessState) {
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          InfoCard(
                            title: strings.word,
                            value: state.word,
                            backgroundColor: jejeColors.purple,
                          ),
                          const SizedBox(height: 16),
                          InfoCard(
                            title: strings.meaning,
                            value: state.mean,
                            backgroundColor: jejeColors.periwinkleBlue,
                          ),
                          const SizedBox(height: 16),
                          InfoCard(
                            title: strings.ex,
                            value: state.ex,
                            backgroundColor: jejeColors.softYellow,
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Center(
                      child: Text(
                        strings.searchtext,
                        style: TextStyle(color: jejeColors.stoneGrey),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
