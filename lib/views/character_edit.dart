import 'package:flutter/material.dart';
import 'package:tfields/extensions.dart';
import 'package:tfields/logging.dart';
import 'package:tfields/widgets.dart';
import 'package:thlaby3_save_editor/mixins/breakablechanges.dart';
import 'package:thlaby3_save_editor/save.dart';
import 'package:thlaby3_save_editor/save/character.dart';
import 'package:thlaby3_save_editor/save/enums/character.dart';
import 'package:thlaby3_save_editor/widgets/forms/groups/character.dart';

class CharacterValidationMessage {
  final String message;
  final void Function()? fixFunction;

  CharacterValidationMessage({required this.message, this.fixFunction});
}

/// A view to house the form for a character's internal data
class CharacterEditWidget extends StatefulWidget {
  /// The character that will be managed
  final Character character;

  const CharacterEditWidget({required this.character, super.key});

  @override
  State<CharacterEditWidget> createState() => CharacterEditState();
}

class CharacterEditState extends State<CharacterEditWidget>
    with
        TLoggable,
        SaveEditor,
        TDialogDisplayer<CharacterEditWidget>,
        TDiscardableChanges<CharacterEditWidget>,
        BreakableChanges<CharacterEditWidget> {
  /// The instance of the form
  late final CharacterForm _characterForm;

  @override
  bool get hasChanges => _characterForm.hasChanges;

  @override
  Future<void> saveChanges() async {
    await log(TLogLevel.debug, 'Saving character data changes');
    // Check if there are invalid fields, properly show them to user
    if (!_characterForm.validate()) {
      await log(TLogLevel.warning, 'Attempting to save invalid data');
      List<String> messages = _characterForm.errorSaveWarningMessages;
      bool doSave = await showSaveWarningDialog(
        'Some validation errors were detected, and some of them might require '
        'an action to be taken in order to save:\n\n$messages\n\n '
        'Please make sure you are fine with the actions above',
        breaking: false,
      );
      if (!doSave) {
        return;
      }
      await log(TLogLevel.info, 'User consented to invalid data');
    }

    // Automatically fix any training skills learned above the current level,
    // refunding their points before the new data is built
    _characterForm.unlearnInvalidSkills();

    // Get save file reference and commit changes to forms
    CharacterData newData = _characterForm.makeEntity(null);
    await log(TLogLevel.debug, 'New character data: $newData');
    saveFile.characterData[widget.character.index] = newData;
    // Saving the form values will already apply any necessary fixes to the
    // save file based on what was wrong (e.g.: unlock main/sub equips)
    _characterForm.saveValues();

    // Refresh widget to get rid of the save symbol
    setState(() {});
    await log(TLogLevel.info, 'Saved character data changes');
  }

  @override
  void initState() {
    super.initState();

    _characterForm = CharacterForm(
      enabled: true,
      setState: setState,
      character: widget.character,
      saveFile: saveFile,
    );

    // Call setState one last time after build runs for the first time
    // This causes the hasChanges and hasErrors to show up from initState
    //WidgetsBinding.instance.addPostFrameCallback(
    //  (_) => _characterForm.recalculateLimits(),
    //);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !hasChanges,
      onPopInvokedWithResult: onPopInvoked,
      child: TCommonScaffold(
        title: "Edit ${widget.character.name.upperCaseFirstChar()}'s data",
        floatingActionButton: saveButton,
        padding: const EdgeInsets.fromLTRB(20, 0, 250, 0),
        background: Opacity(
          opacity: 0.8,
          child: Image.asset(
            'img/characterStand/StandL_${widget.character.filename}.png',
            alignment: Alignment.bottomRight,
            fit: BoxFit.fitHeight,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        children: <Widget>[
          CharacterFormWidget(form: _characterForm),
        ],
      ),
    );
  }
}
