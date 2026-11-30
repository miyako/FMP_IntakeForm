#DECLARE($formID : Integer) -> $results : Collection

// Builds the 結果 list for one 問診票 (creation order).

$results:=New collection

var $e : Object
For each ($e; ds.結果.query("問診票ID = :1"; $formID).orderBy("ID asc"))
	$results.push(New object("ID"; $e.ID; "名前"; $e.名前; "患者ID"; $e.患者ID))
End for each
