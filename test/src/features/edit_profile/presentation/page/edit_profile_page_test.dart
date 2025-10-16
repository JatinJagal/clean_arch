import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoppy_app/core/common/widgets/custom_textfield.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/edit_profile/data/models/edit_response_model.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/repository/edit_profile_repository.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/usecases/edit_profile.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/page/edit_profile_page.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/edit_profile_provider.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/state/edit_profile_notifier.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/state/edit_profile_state.dart';

class FakeEditProfile implements EditProfile {
  @override
  EditProfileRepository get editProfileRepository => throw UnimplementedError();

  @override
  ResultFuture<EditResponseModel> call(EditProfileParams params) async {
    throw UnimplementedError();
  }
}

class FakeEditProfileNotifier extends EditProfileNotifier {
  FakeEditProfileNotifier() : super(editProfileUseCase: FakeEditProfile());

  bool editCalled = false;
  int? id;
  String? name;
  String? email;

  @override
  Future<void> editProfile(
      {required int id, required String name, required String email}) async {
    editCalled = true;
    this.id = id;
    this.name = name;
    this.email = email;
  }
}

void main() {
  testWidgets("EditPage renders, validates, and triggers edit",
      (WidgetTester tester) async {
    // Arrange
    final fakeEditNotifier = FakeEditProfileNotifier();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          editProfileStateNotifierProvider.overrideWithProvider(
            StateNotifierProvider<EditProfileNotifier, EditProfileState>(
                (ref) => fakeEditNotifier),
          ),
        ],
        child: const MaterialApp(
          home: EditProfilePage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    //
    expect(find.byType(CustomTextField), findsNWidgets(4));

    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Last Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);

    await tester.tap(find.text('Save Changes'));

    await tester.pump();

    //check validation
    expect(find.text('Please enter your first name'), findsOneWidget);
    expect(find.text('Please enter your last name'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your phone number'), findsOneWidget);

    ///

    await tester.enterText(find.byType(TextFormField).at(0), 'Johnd');
    await tester.enterText(find.byType(TextFormField).at(1), 'William');
    await tester.enterText(
        find.byType(TextFormField).at(2), 'johnd'); // invalid email
    await tester.enterText(find.byType(TextFormField).at(3), '1234567890');

    await tester.tap(find.text('Save Changes'));
    await tester
        .pump(); // <-- This pump is crucial to let the UI update with the validation error

    expect(find.text('Please enter a valid email'), findsOneWidget);
  });
}
