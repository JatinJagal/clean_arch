import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoppy_app/core/common/widgets/custom_textfield.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/auth/data/models/login_response.dart';
import 'package:shoppy_app/src/features/auth/domain/repository/auth_repositorie.dart';
import 'package:shoppy_app/src/features/auth/domain/usecases/login_user.dart';
import 'package:shoppy_app/src/features/auth/presentation/pages/login_page.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/auth_provider.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_notifier.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_state.dart';

class FakeLoginUser implements LoginUser {
  @override
  AuthRepository get authRepository => throw UnimplementedError();

  @override
  ResultFuture<LoginResponse> call(LoginParams params) async {
    throw UnimplementedError();
  }
}

class FakeAuthNotifier extends AuthNotifier {
  FakeAuthNotifier() : super(loginUserCase: FakeLoginUser());

  bool loginCalled = false;
  String? username;
  String? password;

  @override
  Future<void> loginUser(String userName, String password) async {
    loginCalled = true;
    username = userName;
    this.password = password;
  }
}

void main() {
  testWidgets('LoginPage renders, validates, and triggers login',
      (WidgetTester tester) async {
    final fakeNotifier = FakeAuthNotifier();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Override the authStateNotifierProvider with our fake notifier
          authStateNotifierProvider.overrideWithProvider(
            StateNotifierProvider<AuthNotifier, AuthState>(
                (ref) => fakeNotifier),
          ),
        ],
        child: const MaterialApp(
          home: LoginPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(CustomTextField), findsNWidgets(2));
    expect(find.text('Enter your username'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);

    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(find.text('Please enter your username'), findsOneWidget); //
    expect(find.text('Please enter your password'), findsOneWidget);

    // Enter valid username and short password
    await tester.enterText(find.byType(TextFormField).at(0), 'testuser'); //
    await tester.enterText(find.byType(TextFormField).at(1), '123');
    await tester.tap(find.text('Sign In'));
    await tester.pump();

    // Should show password length error
    expect(find.text('Password must be at least 6 characters'), findsOneWidget);

    // // Enter valid username and password
    await tester.enterText(find.byType(TextFormField).at(0), 'testuser');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Sign In'));
    await tester.pump();

    // Should call loginUser on notifier
    expect(fakeNotifier.loginCalled, isTrue);
    expect(fakeNotifier.username, 'testuser');
    expect(fakeNotifier.password, '123456');
  });
}
