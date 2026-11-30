// Answer form method

If (Form event code=On Load)
	// The page itself is loaded by AnswerLoadPage, queued by OpenAnswer
	// after the first display cycle (WA OPEN URL during On Load has no
	// effect in 4D 21.2).
	Form.pageLoaded:=False
End if
