// Admin / adminList -- double-click edits the selected 問診票

If (Form event code=On Double Clicked)
	If (Form.selectedForm#Null)
		OpenFormEdit(Form.selectedForm.ID)
	End if
End if
