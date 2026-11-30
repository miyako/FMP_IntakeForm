#DECLARE($formID : Integer)

// Opens the Results form showing the 結果 of one 問診票.

var $params : Object
$params:=New object("formID"; $formID)

var $window : Integer
$window:=Open form window("Results"; Plain form window; Horizontally centered; Vertically centered)
DIALOG("Results"; $params; *)
