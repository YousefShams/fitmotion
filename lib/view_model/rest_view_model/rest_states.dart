abstract class RestState {}


class RestInitialState extends RestState {}

class RestLoadingState extends RestState {}

class RestSuccessState extends RestState {}

class RestUpdateTimerState extends RestState {}

class RestAddTimeState extends RestState {}

class RestSkipTimeState extends RestState {}

class RestTimerFinishState extends RestState {}