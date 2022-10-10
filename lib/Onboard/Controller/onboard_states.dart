abstract class OnboardStates {
}

class OnboardInitialState extends OnboardStates {}
class OnboardCounterIncrementState extends OnboardStates {}
class OnboardCounterDecrementState extends OnboardStates {}

class DatabaseLoadingState extends OnboardStates {}
class DatabaseSuccessState extends OnboardStates {
}
class DatabaseErrorState extends OnboardStates {}