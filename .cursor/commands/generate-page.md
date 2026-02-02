# Generate Page

## Purpose
Only use get_design_context tool to generate my Figma selection at {{link}} in Flutter, following the steps and checklist below.

## Parameters:
- `link`: The Figma link to fetch screen design data from
- `name`: The name of the screen

## Steps:

1. Use get_design_context tool to fetch design data and get the preview image (from the Figma link in {{link}}).

2. Search all fixed strings in the Figma design and add them to `ja.i18n.json` file and translate them to English in `en.i18n.json` file following the instructions in @docs/technical/common_ui_coding_instructions.md

3. For images, based on the layer names in Figma and the file names in the assets/images folder, find the corresponding asset to implement the UI using the CommonImage widget.
   - There is no need to read the contents of the asset files — only the file names.
   - There is no need to download images from Figma.
   - If no matching file exists, use assets/images/app_icon_ios.png

4. Generate code for lib/ui/page/{{name}}/{{name}}_page.dart, lib/ui/page/{{name}}/view_model/{{name}}, lib/ui/page/{{name}}/view_model/{{name}}_state.dart files following the instruction files:
   - For lib/ui/page/{{name}}/{{name}}_page.dart, follow the instructions in @docs/technical/common_ui_coding_instructions.md and @docs/technical/page_instructions.md
   - For lib/ui/page/{{name}}/view_model/{{name}}_state.dart, follow the instructions in @docs/technical/model_classes_and_enum_instructions.md
   - For lib/ui/page/{{name}}/view_model/{{name}}, follow the instructions in @docs/technical/view_model_instructions.md
   - For all of the above files, follow the instructions in @docs/technical/state_management_instructions.md and the spec file in lib/ui/page/{{name}}/{{name}}_spec.md

5. Run `make fb && make ep` to generate the code before writing golden tests

6. Write golden tests for lib/ui/page/{{name}}/{{name}}_page.dart at test/widget_test/ui/page/{{name}}/{{name}}_page_test.dart file following the instructions in @docs/technical/golden_test_instructions.md
   - Dummy data should be the same as the design from Figma
   - Write as many cases as possible, especially long text cases, empty data

7. Run `flutter test test/widget_test/ui/page/{{name}}/{{name}}_page_test.dart --update-goldens --tags=golden` to generate golden images

8. Check the golden images are the same as the design from Figma. 
   - Check fixed text are the same as the design from Figma
   - Check dummy data are the same as the design from Figma
   - Check the layout alignment is the same as the design from Figma
   - Check TextStyle (font size, font weight, text color) of all text are the same as the design from Figma
   - Check width, height, border (color, radius), shadow of all components are the same as the design from Figma
   - There is no need to check the images/icons are the same as the design from Figma


## Notes:

- Output of the golden tests must be the same as the design from Figma

## Checklist

- [ ] Generated code for lib/ui/page/{{name}}/{{name}}_page.dart
- [ ] Generated code for lib/ui/page/{{name}}/view_model/{{name}}_view_model.dart
- [ ] Generated code for lib/ui/page/{{name}}/view_model/{{name}}_state.dart is updated
- [ ] Generated code for test/widget_test/ui/page/{{name}}/{{name}}_page_test.dart is updated
- [ ] Ran `make fb && make ep` before generating golden images
- [ ] Golden images are generated at folder test/widget_test/ui/page/{{name}}/goldens
- [ ] Golden images are the same as the design from Figma
