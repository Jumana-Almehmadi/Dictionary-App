import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiCubit extends Cubit<BaseState> {
  final Dio _dio = Dio();

  DiCubit() : super(IntialState());

  Future<void> search(String word) async {
    emit(LoadingState());

    try {
      final response = await _dio.get(
        "https://api.dictionaryapi.dev/api/v2/entries/en/$word",
      );

      final data = response.data[0]; // take first item

      final mean =
          data["meanings"][0]["definitions"][0]["definition"] ??
          "No meaning found";

      final ex =
          data["meanings"][0]["definitions"][0]["example"] ??
          "No example available";

      emit(SuccessState(word, mean, ex));
    } catch (e) {
      emit(FailureState("Word not found "));
    }
  }
}

class BaseState {}

class IntialState extends BaseState {}

class SuccessState extends BaseState {
  final String word;
  final String mean;
  final String ex;

  SuccessState(this.word, this.mean, this.ex);
}

class LoadingState extends BaseState {}

class FailureState extends BaseState {
  final String errorMessage;

  FailureState(this.errorMessage);
}