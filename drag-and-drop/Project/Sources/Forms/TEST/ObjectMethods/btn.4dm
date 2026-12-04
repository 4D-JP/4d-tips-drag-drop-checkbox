var $event : Object

$event:=FORM Event

Case of 
	: ($event.code=On Drag Over)
		
		$0:=(Pasteboard data size("private.test.payload")>0) ? 0 : -1
		
	: ($event.code=On Drop)
		
		OBJECT SET FORMAT(*; $event.objectName; ";path:/RESOURCES/active.png")
		
	: ($event.code=On Clicked)
		
		If (OBJECT Get format(*; $event.objectName)="@active.png@")
			OBJECT SET FORMAT(*; $event.objectName; ";path:/RESOURCES/normal.png")
		Else 
			OBJECT SET FORMAT(*; $event.objectName; ";path:/RESOURCES/active.png")
		End if 
		
End case 