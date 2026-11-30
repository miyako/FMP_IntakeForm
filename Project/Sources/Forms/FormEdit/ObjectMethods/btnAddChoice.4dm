// FormEdit / 追加 button -- add a choice to the question being edited

If (Form.editingID=0)
	ALERT("質問を選択してください。")
	return
End if

If (Form.newChoice="")
	return
End if

var $e : Object
$e:=ds.質問細目.new()
$e.項目名:=Form.newChoice
$e.fk質問:=ds.質問.get(Form.editingID).fmID
$e.質問ID:=Form.editingID
$e.save()

Form.newChoice:=""
Form.choices:=BuildChoicesCollection(Form.editingID)
