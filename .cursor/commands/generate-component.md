# Generate Component

## Purpose
Only use get_design_context tool to generate my Figma selection at {{links}} in Flutter, following the steps and checklist below.

## Parameters:
- `links`: A list of Figma links to fetch component design data from
- `name`: The name of the component

## Steps:

1. For each Figma link in {{links}}, use get_design_context tool to fetch all component design data and get the preview image

2. Search all fixed strings from ALL Figma designs and add them to `ja.i18n.json` file and translate them to English in `en.i18n.json` file following the instructions in @docs/technical/common_ui_coding_instructions.md

3. For images, based on the layer names in Figma and the file names in the assets/images folder, find the corresponding asset to implement the UI using the CommonImage widget.
   - There is no need to read the contents of the asset files — only the file names.
   - There is no need to download images from Figma.
   - If no matching file exists, use assets/images/app_icon_ios.png

4. Generate code for lib/ui/component/{{name}}/{{name}}.dart file following the instruction files:
   - For lib/ui/component/{{name}}/{{name}}.dart, follow the instructions in @docs/technical/common_ui_coding_instructions.md and @docs/technical/component_instructions.md
   - If multiple variants: Create ONE private base constructor with all possible parameters and ONE named constructor for EACH Figma link provided
   - If single variant: Create ONE constructor with flexible parameters
   - Each named constructor should be named based on constructor name if provided

5. Run `make fb && make ep` to generate the code before writing golden tests

6. Write golden tests for ALL constructor variants for lib/ui/component/{{name}}/{{name}}.dart at test/widget_test/ui/component/{{name}}/{{name}}_test.dart file following the instructions in @docs/technical/golden_test_instructions.md
   - Dummy data should be the same as the designs from Figma
   - Write as many cases as possible, especially long text cases, empty data

7. Run `flutter test test/widget_test/ui/component/{{name}}/{{name}}_test.dart --update-goldens --tags=golden` to generate golden images

8. Check the golden images are the same as the designs from Figma. 
   - Check fixed text are the same as the designs from Figma
   - Check dummy data are the same as the designs from Figma
   - Check the layout alignment is the same as the designs from Figma
   - Check TextStyle (font size, font weight, text color) of all text are the same as the designs from Figma
   - Check width, height, border (color, radius), shadow of all components are the same as the designs from Figma
   - There is no need to check the images/icons are the same as the designs from Figma

## Notes:

- Output of the golden tests must be the same as the designs from Figma
- Each named constructor represents one Figma design variant
- If only one Figma link provided, create a single flexible constructor

## Checklist

- [ ] Generated code for lib/ui/component/{{name}}/{{name}}.dart
- [ ] Generated code for test/widget_test/ui/component/{{name}}/{{name}}_test.dart is updated
- [ ] Ran `make fb && make ep` before generating golden images
- [ ] Golden images are generated at folder test/widget_test/ui/component/{{name}}/goldens
- [ ] Golden images are the same as the designs from Figma

