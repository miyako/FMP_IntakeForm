// FormEdit / 選択項目を削除 button

If (Form.selectedChoice=Null)
	ALERT("選択項目を選択してください。")
	return
End if

var $e : Object
$e:=ds.質問細目.get(Form.selectedChoice.ID)
If ($e#Null)
	$e.delete()
End if

Form.choices:=BuildChoicesCollection(Form.editingID)
