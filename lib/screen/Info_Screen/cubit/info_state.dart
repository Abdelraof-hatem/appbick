part of 'info_cubit.dart';

@immutable
sealed class InfoState {}

final class InfoInitial extends InfoState {}

final class InfoLoading extends InfoState {}

final class InfoSuccess extends InfoState {}

final class InfoErorr extends InfoState {}
