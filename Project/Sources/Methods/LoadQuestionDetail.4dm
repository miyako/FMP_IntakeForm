#DECLARE()

// Loads the detail area (question text, type, choices) for Form.editingID.

Form.qText:=""
Form.qType.index:=-1
Form.choices:=New collection

If (Form.editingID=0)
	return
End if

var $e : Object
$e:=ds.質問.get(Form.editingID)
If ($e=Null)
	return
End if

Form.qText:=$e.質問
If ($e.タイプ#null)
	Form.qType.index:=Form.qType.values.indexOf($e.タイプ)
End if
Form.choices:=BuildChoicesCollection(Form.editingID)
