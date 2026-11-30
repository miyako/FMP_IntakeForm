// FormEdit / 保存 button (standard action: accept)

ApplyQuestionEdits

var $e : Object
$e:=ds.問診票.get(Form.formID)
If ($e#Null)
	$e.タイトル:=Form.title
	$e.save()
End if
