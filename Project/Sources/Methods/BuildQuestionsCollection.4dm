#DECLARE($formID : Integer) -> $questions : Collection

// Builds the question list for the FormEdit editor (creation order).

$questions:=New collection

var $form : Object
$form:=ds.問診票.get($formID)
If ($form=Null)
	return
End if

var $e : Object
For each ($e; $form.質問リスト.orderBy("ID asc"))
	$questions.push(New object("ID"; $e.ID; "質問"; $e.質問; "タイプ"; $e.タイプ))
End for each
