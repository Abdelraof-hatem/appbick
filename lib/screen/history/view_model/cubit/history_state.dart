part of 'history_cubit.dart';

@immutable
sealed class HistoryState {}

final class HistoryInitial extends HistoryState {}

final class HistoryLoading extends HistoryState {}

final class HistorySuccess extends HistoryState {
  HistorySuccess({required this.listData});
  final List<HistoryModel> listData;
}

final class HistoryErorr extends HistoryState {}
