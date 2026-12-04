# example-drag-drop-checkbox

[日本語](README.md) | **English** | [Français](README.fr.md) | [Deutsch](README.de.md) | [Español](README.es.md)

A 4D sample project showing how to **accept a drag and drop from an input object using a button instead of a checkbox**. A checkbox cannot be a drop target.

![Screenshot](ss.png)

## Overview

The form contains the following objects.

| Object | Type | Role |
|---|---|---|
| `input` | Input | Drag source. Shows "ここからドラッグ" ("drag from here") and starts the drag |
| `cb` | Checkbox (custom style, 4-frame icon) | Cannot be a drop target (for comparison) |
| `btn` | Button (custom style) | Drop target (`dropping: custom`). Its appearance toggles on drop or click |

How it works:

1. On form load, `Form.src` receives the display text, and `Resources/drag.png` is turned into a 64×64 thumbnail kept in `Form.dragIcon`.
2. When the drag starts from `input` (`On Begin Drag Over`), the input value and object name are packed into an object, converted to a BLOB with `VARIABLE TO BLOB`, and stored on the pasteboard under the custom type `private.test.payload`. The drag icon is set with `SET DRAG ICON`.
3. While dragging over `btn` (`On Drag Over`), it returns `0` (accept) only if `private.test.payload` exists on the pasteboard, otherwise `-1` (reject).
4. On drop on `btn` (`On Drop`), the icon switches to `active.png`.
5. On click (`On Clicked`), `btn` toggles between `active.png` and `normal.png`.

## Key commands and features

- `APPEND DATA TO PASTEBOARD` / `Pasteboard data size` — pass custom-type data through drag and drop
- `SET DRAG ICON` — set the icon shown while dragging
- `OBJECT Get data source formula` — read the value of an object's data source
- `OBJECT SET FORMAT` / `OBJECT Get format` — switch the button icon dynamically
- `FORM Event` — branch on the event type

## Structure

```
drag-and-drop/
├─ Project/
│  ├─ drag-and-drop.4DProject
│  └─ Sources/Forms/TEST/
│     ├─ form.4DForm              Form definition
│     ├─ method.4dm               Form method (On Load)
│     └─ ObjectMethods/
│        ├─ input.4dm             Drag source logic
│        └─ btn.4dm               Drop target logic
└─ Resources/
   ├─ checkbox_states_48x192-2.png  Checkbox icon (4 frames)
   ├─ normal.png / active.png       Button normal / active images
   ├─ hover.png / disabled.png      Other state images
   └─ drag.png                      Drag icon
```

## Usage

1. Open `drag-and-drop/Project/drag-and-drop.4DProject` with 4D (project mode).
2. Run the `TEST` form.
3. Drag "ここからドラッグ" on the left onto the "ボタン" (button) icon on the right: the icon switches to its checked look. Clicking the button also toggles it.

## Key point: a checkbox cannot be a drop target

In 4D, only certain objects can be drop targets, and **checkboxes are not among them**. This sample shows how to **make a custom-style button behave like a checkbox** instead.

| | Can be drag source | Can be drop target |
|---|---|---|
| 4D Write Pro area | ○ | ○ |
| Combo box | ○ | ○ |
| Input | ○ | ○ |
| Hierarchical list | ○ | ○ |
| List box | ○ | ○ |
| Plug-in area | ○ | ○ |
| Button | – | ○ |
| Picture button | – | ○ |
| Checkbox | – | – |

- References: [Draggable](https://developer.4d.com/docs/FormObjects/propertiesAction#draggable) / [Droppable](https://developer.4d.com/docs/FormObjects/propertiesAction#droppable)
- `cb` (checkbox) on the form has drop-related events set, but it does not accept drops. It is there for comparison.
- `btn` (button) accepts drops and switches its icon to `active.png` (the checked look) in `On Drop`. Clicking also toggles between `normal.png` and `active.png`, so it works like a checkbox.

## License

[MIT License](LICENSE)
