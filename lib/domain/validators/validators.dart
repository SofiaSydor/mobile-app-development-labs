/// Business rules for the data typed by the user.
///
/// Each method returns an error text or null if the value is correct.
abstract final class Validators {
  static final RegExp _digit = RegExp(r'\d');
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');
  static final RegExp _time = RegExp(r'^([01]\d|2[0-3]):[0-5]\d$');

  /// The name must not be empty and must not contain digits.
  static String? name(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Введіть імʼя';
    }
    if (_digit.hasMatch(text)) {
      return 'Імʼя не може містити цифри';
    }
    return null;
  }

  /// The e-mail must contain "@" and a domain.
  static String? email(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Введіть електронну пошту';
    }
    if (!_email.hasMatch(text)) {
      return 'Невірна пошта (приклад: name@mail.com)';
    }
    return null;
  }

  /// The password must have at least 8 characters.
  static String? password(String? value) {
    final String text = value ?? '';
    if (text.isEmpty) {
      return 'Введіть пароль';
    }
    if (text.length < 8) {
      return 'Пароль: щонайменше 8 символів';
    }
    return null;
  }

  /// The repeated password must be equal to [original].
  static String? confirmPassword(String? value, String original) {
    if (value != original) {
      return 'Паролі не збігаються';
    }
    return null;
  }

  /// The title of the feeding must not be empty.
  static String? title(String? value) {
    if ((value?.trim() ?? '').isEmpty) {
      return 'Введіть назву';
    }
    return null;
  }

  /// The time must be in the format HH:mm.
  static String? time(String? value) {
    if (!_time.hasMatch(value?.trim() ?? '')) {
      return 'Формат часу: ГГ:ХХ (наприклад, 08:30)';
    }
    return null;
  }

  /// The portion must be a whole number from 1 to 500 grams.
  static String? grams(String? value) {
    final int? number = int.tryParse(value?.trim() ?? '');
    if (number == null || number < 1 || number > 500) {
      return 'Порція: ціле число від 1 до 500 г';
    }
    return null;
  }
}
