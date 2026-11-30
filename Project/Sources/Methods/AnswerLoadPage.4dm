//%attributes = {"invisible":true}

// Loads the selected 問診票 page into the Answer form's web area.
// Runs in the Answer form's process, queued by OpenAnswer with CALL FORM
// after the form's first display cycle: WA OPEN URL executed during
// On Load has no effect (the area is not yet displayed), so the page
// must be loaded from here.

var $url : Text
$url:=BuildFormURL(Form.formID)
If ($url#"")
	WA OPEN URL(*; "webArea"; $url)
End if
