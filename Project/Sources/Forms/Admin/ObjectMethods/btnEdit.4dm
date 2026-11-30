// Admin / 編集 button

If (Form.selectedForm#Null)
	OpenFormEdit(Form.selectedForm.ID)
Else
	ALERT("問診票を選択してください。")
End if
