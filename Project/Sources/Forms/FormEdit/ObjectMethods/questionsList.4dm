// FormEdit / questionsList -- load the selected question into the editor

If (Form event code=On Selection Change)
	ApplyQuestionEdits
	If (Form.selectedQuestion#Null)
		Form.editingID:=Form.selectedQuestion.ID
		LoadQuestionDetail
	End if
End if
