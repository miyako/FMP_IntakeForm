// Admin / 削除 button -- delete the selected 問診票 and its questions

If (Form.selectedForm=Null)
	ALERT("問診票を選択してください。")
	return 
End if 

CONFIRM("「"+Form.selectedForm.タイトル+"」を削除しますか？")

If (OK=0)
	return 
End if 

var $form : Object
$form:=ds.問診票.get(Form.selectedForm.ID)
If ($form=Null)
	return 
End if 

// delete children first (質問細目 under each 質問, then the 質問)
var $q : Object
var $it : Object
For each ($q; $form.質問リスト)
	For each ($it; $q.細目リスト)
		$it.delete()
	End for each 
	$q.delete()
End for each 
$form.delete()
