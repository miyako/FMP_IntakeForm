// Admin / 結果 button

If (Form.selectedForm#Null)
	OpenResults(Form.selectedForm.ID)
Else
	ALERT("問診票を選択してください。")
End if
