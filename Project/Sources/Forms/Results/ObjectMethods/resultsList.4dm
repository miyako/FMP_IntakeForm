// Results / resultsList -- load the answers of the selected 結果

If (Form event code=On Selection Change)
	If (Form.selectedResult#Null)
		Form.answers:=BuildAnswersCollection(Form.selectedResult.ID)
	Else
		Form.answers:=New collection
	End if
End if
