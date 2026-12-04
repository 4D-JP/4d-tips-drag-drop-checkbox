# example-drag-drop-checkbox

[日本語](README.md) | [English](README.en.md) | [Français](README.fr.md) | **Deutsch** | [Español](README.es.md)

Ein 4D-Beispielprojekt, das zeigt, wie man **Drag & Drop von einem Eingabeobjekt statt mit einer Checkbox mit einer Schaltfläche entgegennimmt**. Eine Checkbox kann kein Drop-Ziel sein.

![Screenshot](ss.png)

## Überblick

Das Formular enthält die folgenden Objekte.

| Objekt | Typ | Aufgabe |
|---|---|---|
| `input` | Eingabe | Drag-Quelle. Zeigt „ここからドラッグ“ („von hier ziehen“) und startet das Ziehen |
| `cb` | Checkbox (benutzerdefinierter Stil, Icon mit 4 Zuständen) | Kann kein Drop-Ziel sein (zum Vergleich) |
| `btn` | Schaltfläche (benutzerdefinierter Stil) | Drop-Ziel (`dropping: custom`). Das Aussehen wechselt beim Ablegen oder Klicken |

Ablauf:

1. Beim Laden des Formulars erhält `Form.src` den Anzeigetext, und `Resources/drag.png` wird als 64×64-Miniatur in `Form.dragIcon` abgelegt.
2. Beim Start des Ziehens von `input` (`On Begin Drag Over`) werden der Eingabewert und der Objektname in einem Objekt zusammengefasst, mit `VARIABLE TO BLOB` in ein BLOB umgewandelt und unter dem eigenen Typ `private.test.payload` im Pasteboard abgelegt. Das Drag-Icon wird mit `SET DRAG ICON` gesetzt.
3. Beim Überfahren von `btn` (`On Drag Over`) wird nur dann `0` (akzeptieren) zurückgegeben, wenn `private.test.payload` im Pasteboard vorhanden ist, sonst `-1` (ablehnen).
4. Beim Ablegen auf `btn` (`On Drop`) wechselt das Icon zu `active.png`.
5. Beim Klicken (`On Clicked`) wechselt `btn` zwischen `active.png` und `normal.png`.

## Wichtige Befehle und Funktionen

- `APPEND DATA TO PASTEBOARD` / `Pasteboard data size` — Daten eines eigenen Typs per Drag & Drop übergeben
- `SET DRAG ICON` — Icon während des Ziehens festlegen
- `OBJECT Get data source formula` — Wert der Datenquelle eines Objekts lesen
- `OBJECT SET FORMAT` / `OBJECT Get format` — Icon der Schaltfläche dynamisch wechseln
- `FORM Event` — nach Ereignistyp verzweigen

## Struktur

```
drag-and-drop/
├─ Project/
│  ├─ drag-and-drop.4DProject
│  └─ Sources/Forms/TEST/
│     ├─ form.4DForm              Formulardefinition
│     ├─ method.4dm               Formularmethode (On Load)
│     └─ ObjectMethods/
│        ├─ input.4dm             Logik der Drag-Quelle
│        └─ btn.4dm               Logik des Drop-Ziels
└─ Resources/
   ├─ checkbox_states_48x192-2.png  Checkbox-Icon (4 Zustände)
   ├─ normal.png / active.png       Schaltflächenbilder (normal / aktiv)
   ├─ hover.png / disabled.png      Bilder für weitere Zustände
   └─ drag.png                      Drag-Icon
```

## Verwendung

1. Öffnen Sie `drag-and-drop/Project/drag-and-drop.4DProject` mit 4D (Projektmodus).
2. Führen Sie das Formular `TEST` aus.
3. Ziehen Sie „ここからドラッグ“ links auf das Icon „ボタン“ (Schaltfläche) rechts: Das Icon wechselt zum aktivierten Aussehen. Ein Klick auf die Schaltfläche schaltet es ebenfalls um.

## Kernpunkt: Eine Checkbox kann kein Drop-Ziel sein

In 4D können nur bestimmte Objekte Drop-Ziele sein, und **Checkboxen gehören nicht dazu**. Dieses Beispiel zeigt, wie sich **eine Schaltfläche im benutzerdefinierten Stil wie eine Checkbox verhalten** kann.

| | Kann Drag-Quelle sein | Kann Drop-Ziel sein |
|---|---|---|
| 4D-Write-Pro-Bereich | ○ | ○ |
| Kombinationsfeld | ○ | ○ |
| Eingabe | ○ | ○ |
| Hierarchische Liste | ○ | ○ |
| Listbox | ○ | ○ |
| Plug-in-Bereich | ○ | ○ |
| Schaltfläche | – | ○ |
| Bildschaltfläche | – | ○ |
| Checkbox | – | – |

- Referenzen: [Ziehbar](https://developer.4d.com/docs/FormObjects/propertiesAction#draggable) / [Ablegbar](https://developer.4d.com/docs/FormObjects/propertiesAction#droppable)
- Für `cb` (Checkbox) sind im Formular Drop-Ereignisse eingestellt, sie nimmt aber keine Drops an. Sie dient dem Vergleich.
- `btn` (Schaltfläche) nimmt Drops an und setzt das Icon in `On Drop` auf `active.png` (aktiviertes Aussehen). Ein Klick wechselt ebenfalls zwischen `normal.png` und `active.png`, sodass sie wie eine Checkbox funktioniert.

## Lizenz

[MIT License](LICENSE)
