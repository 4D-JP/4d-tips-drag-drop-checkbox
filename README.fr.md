# example-drag-drop-checkbox

[日本語](README.md) | [English](README.en.md) | **Français** | [Deutsch](README.de.md) | [Español](README.es.md)

Projet d'exemple 4D montrant comment **accepter un glisser-déposer depuis un objet de saisie en utilisant un bouton à la place d'une case à cocher**. Une case à cocher ne peut pas être une cible de dépôt.

![Capture d'écran](ss.png)

## Présentation

Le formulaire contient les objets suivants.

| Objet | Type | Rôle |
|---|---|---|
| `input` | Zone de saisie | Source du glisser. Affiche « ここからドラッグ » (« glisser d'ici ») et démarre le glisser |
| `cb` | Case à cocher (style personnalisé, icône à 4 images) | Ne peut pas être une cible de dépôt (à titre de comparaison) |
| `btn` | Bouton (style personnalisé) | Cible de dépôt (`dropping: custom`). Son apparence bascule au dépôt ou au clic |

Fonctionnement :

1. Au chargement du formulaire, `Form.src` reçoit le texte affiché, et `Resources/drag.png` est converti en miniature 64×64 conservée dans `Form.dragIcon`.
2. Au début du glisser depuis `input` (`On Begin Drag Over`), la valeur de la saisie et le nom de l'objet sont regroupés dans un objet, convertis en BLOB avec `VARIABLE TO BLOB`, puis placés dans le presse-papiers de glisser-déposer sous le type personnalisé `private.test.payload`. L'icône de glisser est définie avec `SET DRAG ICON`.
3. Pendant le survol de `btn` (`On Drag Over`), le code renvoie `0` (accepter) uniquement si `private.test.payload` existe dans le presse-papiers, sinon `-1` (refuser).
4. Au dépôt sur `btn` (`On Drop`), l'icône passe à `active.png`.
5. Au clic (`On Clicked`), `btn` alterne entre `active.png` et `normal.png`.

## Commandes et fonctionnalités principales

- `APPEND DATA TO PASTEBOARD` / `Pasteboard data size` — transmettre des données de type personnalisé par glisser-déposer
- `SET DRAG ICON` — définir l'icône affichée pendant le glisser
- `OBJECT Get data source formula` — lire la valeur de la source de données d'un objet
- `OBJECT SET FORMAT` / `OBJECT Get format` — changer dynamiquement l'icône du bouton
- `FORM Event` — aiguiller selon le type d'événement

## Structure

```
drag-and-drop/
├─ Project/
│  ├─ drag-and-drop.4DProject
│  └─ Sources/Forms/TEST/
│     ├─ form.4DForm              Définition du formulaire
│     ├─ method.4dm               Méthode formulaire (On Load)
│     └─ ObjectMethods/
│        ├─ input.4dm             Logique de la source du glisser
│        └─ btn.4dm               Logique de la cible de dépôt
└─ Resources/
   ├─ checkbox_states_48x192-2.png  Icône de la case à cocher (4 images)
   ├─ normal.png / active.png       Images du bouton (normal / actif)
   ├─ hover.png / disabled.png      Images des autres états
   └─ drag.png                      Icône de glisser
```

## Utilisation

1. Ouvrez `drag-and-drop/Project/drag-and-drop.4DProject` avec 4D (mode projet).
2. Exécutez le formulaire `TEST`.
3. Glissez « ここからドラッグ » à gauche sur l'icône « ボタン » (bouton) à droite : l'icône passe à l'aspect coché. Un clic sur le bouton la fait aussi basculer.

## Point essentiel : une case à cocher ne peut pas être une cible de dépôt

Dans 4D, seuls certains objets peuvent être des cibles de dépôt, et **les cases à cocher n'en font pas partie**. Cet exemple montre comment **faire se comporter un bouton de style personnalisé comme une case à cocher**.

| | Peut être source de glisser | Peut être cible de dépôt |
|---|---|---|
| Zone 4D Write Pro | ○ | ○ |
| Combo box | ○ | ○ |
| Zone de saisie | ○ | ○ |
| Liste hiérarchique | ○ | ○ |
| List box | ○ | ○ |
| Zone de plug-in | ○ | ○ |
| Bouton | – | ○ |
| Bouton image | – | ○ |
| Case à cocher | – | – |

- Références : [Déplaçable](https://developer.4d.com/docs/fr/FormObjects/propertiesAction#draggable) / [Déposable](https://developer.4d.com/docs/fr/FormObjects/propertiesAction#droppable)
- `cb` (case à cocher) a des événements de dépôt activés dans le formulaire, mais n'accepte pas les dépôts. Elle sert de comparaison.
- `btn` (bouton) accepte les dépôts et passe son icône à `active.png` (aspect coché) dans `On Drop`. Un clic alterne aussi entre `normal.png` et `active.png`, ce qui le fait fonctionner comme une case à cocher.

## Licence

[MIT License](LICENSE)
