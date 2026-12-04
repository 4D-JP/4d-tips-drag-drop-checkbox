# example-drag-drop-checkbox

[日本語](README.md) | [English](README.en.md) | [Français](README.fr.md) | [Deutsch](README.de.md) | **Español**

Proyecto de ejemplo de 4D que muestra cómo **aceptar un arrastrar y soltar desde un objeto de entrada usando un botón en lugar de una casilla de verificación**. Una casilla de verificación no puede ser un destino de soltado.

![Captura de pantalla](ss.png)

## Descripción general

El formulario contiene los siguientes objetos.

| Objeto | Tipo | Función |
|---|---|---|
| `input` | Entrada | Origen del arrastre. Muestra «ここからドラッグ» («arrastrar desde aquí») e inicia el arrastre |
| `cb` | Casilla de verificación (estilo personalizado, icono de 4 fotogramas) | No puede ser destino de soltado (a modo de comparación) |
| `btn` | Botón (estilo personalizado) | Destino de soltado (`dropping: custom`). Su aspecto cambia al soltar o al hacer clic |

Funcionamiento:

1. Al cargar el formulario, `Form.src` recibe el texto mostrado y `Resources/drag.png` se convierte en una miniatura de 64×64 guardada en `Form.dragIcon`.
2. Al iniciar el arrastre desde `input` (`On Begin Drag Over`), el valor de la entrada y el nombre del objeto se agrupan en un objeto, se convierten en BLOB con `VARIABLE TO BLOB` y se almacenan en el portapapeles de arrastre con el tipo personalizado `private.test.payload`. El icono de arrastre se define con `SET DRAG ICON`.
3. Al pasar por encima de `btn` (`On Drag Over`), devuelve `0` (aceptar) solo si `private.test.payload` existe en el portapapeles; de lo contrario, `-1` (rechazar).
4. Al soltar sobre `btn` (`On Drop`), el icono cambia a `active.png`.
5. Al hacer clic (`On Clicked`), `btn` alterna entre `active.png` y `normal.png`.

## Comandos y funciones principales

- `APPEND DATA TO PASTEBOARD` / `Pasteboard data size` — transmitir datos de tipo personalizado mediante arrastrar y soltar
- `SET DRAG ICON` — definir el icono mostrado durante el arrastre
- `OBJECT Get data source formula` — leer el valor del origen de datos de un objeto
- `OBJECT SET FORMAT` / `OBJECT Get format` — cambiar dinámicamente el icono del botón
- `FORM Event` — bifurcar según el tipo de evento

## Estructura

```
drag-and-drop/
├─ Project/
│  ├─ drag-and-drop.4DProject
│  └─ Sources/Forms/TEST/
│     ├─ form.4DForm              Definición del formulario
│     ├─ method.4dm               Método de formulario (On Load)
│     └─ ObjectMethods/
│        ├─ input.4dm             Lógica del origen del arrastre
│        └─ btn.4dm               Lógica del destino de soltado
└─ Resources/
   ├─ checkbox_states_48x192-2.png  Icono de la casilla (4 fotogramas)
   ├─ normal.png / active.png       Imágenes del botón (normal / activo)
   ├─ hover.png / disabled.png      Imágenes de otros estados
   └─ drag.png                      Icono de arrastre
```

## Uso

1. Abra `drag-and-drop/Project/drag-and-drop.4DProject` con 4D (modo proyecto).
2. Ejecute el formulario `TEST`.
3. Arrastre «ここからドラッグ» de la izquierda hasta el icono «ボタン» (botón) de la derecha: el icono cambia al aspecto marcado. También se alterna al hacer clic en el botón.

## Punto clave: una casilla de verificación no puede ser destino de soltado

En 4D solo ciertos objetos pueden ser destinos de soltado, y **las casillas de verificación no son uno de ellos**. Este ejemplo muestra cómo **hacer que un botón de estilo personalizado se comporte como una casilla de verificación**.

| | Puede ser origen de arrastre | Puede ser destino de soltado |
|---|---|---|
| Área 4D Write Pro | ○ | ○ |
| Combo box | ○ | ○ |
| Entrada | ○ | ○ |
| Lista jerárquica | ○ | ○ |
| List box | ○ | ○ |
| Área de plug-in | ○ | ○ |
| Botón | – | ○ |
| Botón imagen | – | ○ |
| Casilla de verificación | – | – |

- Referencias: [Arrastrable](https://developer.4d.com/docs/es/FormObjects/propertiesAction#arrastrable) / [Soltable](https://developer.4d.com/docs/es/FormObjects/propertiesAction#soltable)
- `cb` (casilla de verificación) tiene eventos de soltado activados en el formulario, pero no acepta soltados. Está ahí a modo de comparación.
- `btn` (botón) acepta soltados y cambia su icono a `active.png` (aspecto marcado) en `On Drop`. Un clic también alterna entre `normal.png` y `active.png`, por lo que funciona como una casilla de verificación.

## Licencia

[MIT License](LICENSE)
