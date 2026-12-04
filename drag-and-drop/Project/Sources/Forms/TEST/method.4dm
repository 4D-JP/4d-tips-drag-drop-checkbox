var $event : Object

$event:=FORM Event

Case of 
	: ($event.code=On Load)
		
		Form.src:="ここからドラッグ"
		
		var $icon : Picture
		READ PICTURE FILE(File("/RESOURCES/drag.png").platformPath; $icon)
		CREATE THUMBNAIL($icon; $icon; 64; 64)
		Form.dragIcon:=$icon
		
End case 