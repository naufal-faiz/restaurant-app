sealed class AddReviewResultState {}

class AddReviewNoneState extends AddReviewResultState {}

class AddReviewLoadingState extends AddReviewResultState {}

class AddReviewLoadedState extends AddReviewResultState {
  final String data;
  AddReviewLoadedState(this.data);
}

class AddReviewErrorState extends AddReviewResultState {
  final String message;
  AddReviewErrorState(this.message);
}
