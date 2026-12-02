// FormEdit / 質問を削除 button

If (Form.selectedQuestion=Null)
	ALERT("質問を選択してください。")
	return 
End if 

CONFIRM("選択した質問を削除しますか？")

If (OK=0)
	return 
End if 

var $e : Object
$e:=ds.質問.get(Form.selectedQuestion.ID)
If ($e#Null)
	var $it : Object
	For each ($it; $e.細目リスト)
		$it.delete()
	End for each 
	$e.delete()
End if 

Form.editingID:=0
Form.qText:=""
Form.qType.index:=-1
Form.choices:=New collection
Form.questions:=BuildQuestionsCollection(Form.formID)
