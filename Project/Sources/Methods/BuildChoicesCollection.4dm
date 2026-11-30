#DECLARE($questionID : Integer) -> $choices : Collection

// Builds the choice list for one question (creation order).

$choices:=New collection

var $e : Object
For each ($e; ds.質問細目.query("質問ID = :1"; $questionID).orderBy("ID asc"))
	$choices.push(New object("ID"; $e.ID; "項目名"; $e.項目名))
End for each
