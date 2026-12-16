import 'package:lab_01/domain/exceptions/network_exception.dart';
import 'package:lab_01/features/common/error_view.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the three states of a request: loading, error and success.
class AsyncView<T> extends StatelessWidget {
  /// Creates the view.
  const AsyncView({
    required this.future,
    required this.builder,
    required this.onRetry,
    super.key,
  });

  /// The request whose state is shown.
  final Future<T> future;

  /// Builds the screen from the loaded data.
  final Widget Function(T data) builder;

  /// Called when the user presses the retry button.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (BuildContext context, AsyncSnapshot<T> snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final Object? error = snapshot.error;
        if (error != null) {
          return ErrorView(
            message: error is NetworkException
                ? error.message
                : 'Не вдалося завантажити дані.',
            onRetry: onRetry,
          );
        }
        return builder(snapshot.requireData);
      },
    );
  }
}
