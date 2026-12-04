var $event : Object

$event:=FORM Event

Case of 
	: ($event.code=On Begin Drag Over)
		
		var $f : 4D.Function
		$f:=OBJECT Get data source formula(*; $event.objectName)
		
		var $payload : Object
		$payload:={value: $f.call(Null); objectName: $event.objectName}
		var $data : Blob
		VARIABLE TO BLOB($payload; $data)
		APPEND DATA TO PASTEBOARD("private.test.payload"; $data)
		
		var $icon : Picture
		$icon:=Form.dragIcon
		SET DRAG ICON($icon)
		
End case 