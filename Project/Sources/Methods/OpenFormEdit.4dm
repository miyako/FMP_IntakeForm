#DECLARE($formID : Integer)

// Opens the FormEdit form for one 問診票.

var $params : Object
$params:=New object("formID"; $formID)

var $window : Integer
$window:=Open form window("FormEdit"; Plain form window; Horizontally centered; Vertically centered)
DIALOG("FormEdit"; $params; *)
