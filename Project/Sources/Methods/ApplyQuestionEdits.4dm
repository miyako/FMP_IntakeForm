#DECLARE()

// Applies the question detail edits (Form.qText / Form.qType) to the
// question currently being edited (Form.editingID).

If (Form.editingID=0)
	return
End if

var $e : Object
$e:=ds.質問.get(Form.editingID)
If ($e=Null)
	return
End if

$e.質問:=Form.qText
If (Form.qType.index>=0)
	$e.タイプ:=Form.qType.values[Form.qType.index]
End if
$e.save()
