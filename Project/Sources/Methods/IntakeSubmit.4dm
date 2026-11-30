#DECLARE($formFmID : Text; $json : Text)

// Called from the Answer form's web area via the $4d bridge
// (replaces FileMaker.PerformScript('記入終了', ...)).
// Stores one 結果 record plus one 回答 record per answered question,
// then closes the Answer form and returns to Home.

var $result : Object
$result:=JSON Parse($json)

var $form : Object
$form:=ds.問診票.query("fmID = :1"; $formFmID).first()
If ($form=Null)
	return
End if

var $res : Object
$res:=ds.結果.new()
If ($result.name#null)
	$res.名前:=$result.name
End if
$res.fk問診票:=$form.fmID
$res.問診票ID:=$form.ID
var $status : Object
$status:=$res.save()
If (Not($status.success))
	return
End if

ARRAY TEXT($keys; 0)
OB GET PROPERTY NAMES($result; $keys)
var $i : Integer
var $answer : Object
var $question : Object
For ($i; 1; Size of array($keys))
	If ($keys{$i}="name")
		continue
	End if
	$question:=ds.質問.query("fmID = :1"; $keys{$i}).first()
	$answer:=ds.回答.new()
	$answer.回答:=$result[$keys{$i}]
	$answer.fk結果:=$res.fmID
	$answer.結果ID:=$res.ID
	If ($question#Null)
		$answer.fk質問:=$question.fmID
		$answer.質問ID:=$question.ID
	End if
	$answer.save()
End for

// close the Answer form on the next event cycle (never from inside the
// synchronous $4d callback) and return to Home
If (Current form window#0)
	CALL FORM(Current form window; Formula(FmCloseAnswer))
End if
