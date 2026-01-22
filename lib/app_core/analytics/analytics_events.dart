/// Analytics events enum
enum AnalyticsEvent {
  appOpened,
  appClosed,
  screenViewed,
  buttonClicked,
  formSubmitted,
  loginAttempted,
  loginSuccess,
  logoutSuccess,
  errorOccurred,
  purchaseInitiated,
  purchaseCompleted,
}

/// Extension for event name
extension AnalyticsEventExtension on AnalyticsEvent {
  String get eventName {
    switch (this) {
      case AnalyticsEvent.appOpened:
        return 'app_opened';
      case AnalyticsEvent.appClosed:
        return 'app_closed';
      case AnalyticsEvent.screenViewed:
        return 'screen_viewed';
      case AnalyticsEvent.buttonClicked:
        return 'button_clicked';
      case AnalyticsEvent.formSubmitted:
        return 'form_submitted';
      case AnalyticsEvent.loginAttempted:
        return 'login_attempted';
      case AnalyticsEvent.loginSuccess:
        return 'login_success';
      case AnalyticsEvent.logoutSuccess:
        return 'logout_success';
      case AnalyticsEvent.errorOccurred:
        return 'error_occurred';
      case AnalyticsEvent.purchaseInitiated:
        return 'purchase_initiated';
      case AnalyticsEvent.purchaseCompleted:
        return 'purchase_completed';
    }
  }
}
