#DECLARE()

// Called from the Answer form's web area via the $4d bridge
// (replaces FileMaker.PerformScript("ホームに移動")).
// Closes the Answer form and returns to Home.
If (Current form window#0)
	CALL FORM(Current form window; Formula(FmCloseAnswer))
End if
