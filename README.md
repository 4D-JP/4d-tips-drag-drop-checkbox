# example-drag-drop-checkbox

**日本語** | [English](README.en.md) | [Français](README.fr.md) | [Deutsch](README.de.md) | [Español](README.es.md)

4D のフォームで、**入力オブジェクトからのドラッグ＆ドロップを、チェックボックスの代わりにボタンで受け付ける**方法を示すサンプルプロジェクトです。チェックボックスはドロップ先にできません。

![スクリーンショット](ss.png)

## 概要

フォームには次のオブジェクトがあります。

| オブジェクト | 種類 | 役割 |
|---|---|---|
| `input` | 入力 | ドラッグ元。「ここからドラッグ」と表示され、ドラッグを開始できます |
| `cb` | チェックボックス（カスタムスタイル、4 フレームのアイコン） | ドロップ先にできない（比較用） |
| `btn` | ボタン（カスタムスタイル） | ドロップ先（`dropping: custom`）。ドロップまたはクリックで見た目が切り替わります |

動作の流れ:

1. フォームのロード時に、`Form.src` へ表示文字列を設定し、`Resources/drag.png` を 64×64 のサムネイルにして `Form.dragIcon` に保持します。
2. `input` からドラッグを開始すると（`On Begin Drag Over`）、入力の値とオブジェクト名をオブジェクトにまとめ、`VARIABLE TO BLOB` でBLOB化して、独自の型 `private.test.payload` としてペーストボードに格納します。ドラッグアイコンは `SET DRAG ICON` で設定します。
3. `btn` の上にドラッグすると（`On Drag Over`）、ペーストボードに `private.test.payload` が存在する場合のみ `0`（受け入れ）、それ以外は `-1`（拒否）を返します。
4. `btn` にドロップすると（`On Drop`）、アイコンを `active.png` に切り替えます。
5. `btn` をクリックすると（`On Clicked`）、`active.png` と `normal.png` を交互に切り替えます。

## 主なコマンド・機能

- `APPEND DATA TO PASTEBOARD` / `Pasteboard data size` — 独自タイプのデータをドラッグ＆ドロップで受け渡す
- `SET DRAG ICON` — ドラッグ中のアイコンを指定
- `OBJECT Get data source formula` — オブジェクトのデータソースの値を取得
- `OBJECT SET FORMAT` / `OBJECT Get format` — ボタンのアイコン画像を動的に切り替え
- `FORM Event` — イベント種別に応じた処理の分岐

## 構成

```
drag-and-drop/
├─ Project/
│  ├─ drag-and-drop.4DProject
│  └─ Sources/Forms/TEST/
│     ├─ form.4DForm              フォーム定義
│     ├─ method.4dm               フォームメソッド（On Load）
│     └─ ObjectMethods/
│        ├─ input.4dm             ドラッグ元の処理
│        └─ btn.4dm               ドロップ先の処理
└─ Resources/
   ├─ checkbox_states_48x192-2.png  チェックボックス用（4 フレーム）
   ├─ normal.png / active.png       ボタン用の通常・アクティブ画像
   ├─ hover.png / disabled.png      その他の状態画像
   └─ drag.png                      ドラッグアイコン
```

## 使い方

1. 4D（プロジェクトモード）で `drag-and-drop/Project/drag-and-drop.4DProject` を開きます。
2. フォーム `TEST` を実行します。
3. 左の「ここからドラッグ」を右側の「ボタン」アイコンにドラッグ＆ドロップすると、アイコンがチェック済みの状態に変わります。ボタンはクリックでも切り替えられます。

## ポイント: チェックボックスはドロップ先にできない

4D では、ドロップ先にできるオブジェクトは決まっており、**チェックボックスは含まれません**。このサンプルは、その代わりに**カスタムスタイルのボタンでチェックボックスのように振る舞わせる**方法を示しています。

| | ドラッグ元にできる | ドロップ先にできる |
|---|---|---|
| 4D Write Pro エリア | ○ | ○ |
| コンボボックス | ○ | ○ |
| 入力 | ○ | ○ |
| 階層リスト | ○ | ○ |
| リストボックス | ○ | ○ |
| プラグインエリア | ○ | ○ |
| ボタン | － | ○ |
| ピクチャーボタン | － | ○ |
| チェックボックス | － | － |

- 参照: [ドラッグ有効](https://developer.4d.com/docs/ja/FormObjects/propertiesAction#ドラッグ有効) / [ドロップ有効](https://developer.4d.com/docs/ja/FormObjects/propertiesAction#ドロップ有効)
- フォーム上の `cb`（チェックボックス）にはドロップ関連のイベントが設定されていますが、ドロップは受け付けません。比較用の配置です。
- `btn`（ボタン）はドロップを受け付け、`On Drop` でアイコンを `active.png`（チェック済みの見た目）に切り替えます。クリックでも `normal.png` / `active.png` を交互に切り替えるので、チェックボックスのように使えます。

## ライセンス

[MIT License](LICENSE)
