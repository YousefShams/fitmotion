
extension CurrentDayExt on DateTime {

  int get dayIndex {
    return (weekday+1)%7;
  }

}