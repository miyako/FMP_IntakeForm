#DECLARE($formID : Integer)

// Opens the Answer form (web area) for one 問診票.

var $form : Object
$form:=ds.問診票.get($formID)
If ($form=Null)
	return
End if

var $params : Object
$params:=New object("formID"; $formID)

var $title : Text
$title:=$form.タイトル

var $window : Integer
$window:=Open form window("Answer"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $window)
DIALOG("Answer"; $params; *)

// The web area only accepts WA OPEN URL once it is displayed, so the
// page load is queued into the form process (see AnswerLoadPage).
CALL FORM($window; Formula(DELAY PROCESS(Current process; 60)); *)
CALL FORM($window; Formula(AnswerLoadPage); *)
