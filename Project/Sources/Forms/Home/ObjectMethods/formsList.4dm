// Home / formsList -- open the selected 問診票 for answering

If (Form event code=On Double Clicked)
	If (Form.selectedForm#Null)
		OpenAnswer(Form.selectedForm.ID)
	End if
End if
