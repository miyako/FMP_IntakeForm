// Admin form method

If (Form event code=On Load)
	Form.forms:=BuildFormsCollection
End if

If (Form event code=On Activate)
	// a child editor may have changed the data; refresh the list when this
	// window becomes frontmost again
	Form.forms:=BuildFormsCollection
End if
