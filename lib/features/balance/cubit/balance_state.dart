part of 'balance_cubit.dart';

abstract class BalanceState {}

class BalanceInitial extends BalanceState {}

class NetworkFailed extends BalanceState {
  final String msg;
  NetworkFailed(this.msg);
}

//get_balance
class GetBalanceLoading extends BalanceState {}

class GetBalanceSuccess extends BalanceState {
  BalanceModel? data;
  GetBalanceSuccess(this.data);
}

class GetBalanceFailed extends BalanceState {
  var error;
  GetBalanceFailed(this.error);
}
