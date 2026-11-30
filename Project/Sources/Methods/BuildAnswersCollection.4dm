#DECLARE($resultID : Integer) -> $answers : Collection

// Builds the 回答 list for one 結果 (creation order). Orphan answers
// (fk質問 pointing nowhere) fall back to the raw FileMaker key.

$answers:=New collection

var $e : Object
For each ($e; ds.回答.query("結果ID = :1"; $resultID).orderBy("ID asc"))
	var $q : Text
	$q:=$e.fk質問
	If ($e.質問ID#null)
		var $question : Object
		$question:=$e.質問
		If ($question#Null)
			$q:=$question.質問
		End if
	End if
	$answers.push(New object("質問"; $q; "回答"; $e.回答))
End for each
