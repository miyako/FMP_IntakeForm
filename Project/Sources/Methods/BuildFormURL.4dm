#DECLARE($formID : Integer) -> $url : Text

// Builds the data: URL for the Answer form's web area from the MainHTML
// template stored in the settings record. The template is the FileMaker
// sample's own template, kept verbatim in the data; this method applies a
// port shim that swaps FileMaker.PerformScript calls for the $4d bridge.

var $form : Object
$form:=ds.問診票.get($formID)
If ($form=Null)
	$url:=""
	return
End if

var $settings : Object
$settings:=ds.問診票作成ツール.all().first()
If ($settings=Null)
	$url:=""
	return
End if

var $qs : Object
$qs:=$form.質問リスト

var $q1 : Object
$q1:=$qs.query("並び順 # null")
var $rest : Object
$rest:=$qs.query("並び順 = null").orderBy("ID asc")

// build the ____-separated / ^^^^-joined data payload
var $parts : Collection
$parts:=New collection
var $choices : Text
var $q : Object
For each ($q; $q1)
	$choices:=""
	var $it : Object
	For each ($it; $q.細目リスト)
		$choices:=$choices+$it.項目名+Char(Line feed)
	End for each
	$parts.push($q.質問+"____"+$q.タイプ+"____"+$choices+"____"+$q.fmID)
End for each

For each ($q; $rest)
	$choices:=""
	var $it2 : Object
	For each ($it2; $q.細目リスト)
		$choices:=$choices+$it2.項目名+Char(Line feed)
	End for each
	$parts.push($q.質問+"____"+$q.タイプ+"____"+$choices+"____"+$q.fmID)
End for each

var $html : Text
$html:=$settings.MainHTML
// The FileMaker sample stores the whole Web Viewer data URL (prefix
// included) in MainHTML; strip the "data:...," prefix so only the page
// itself is re-encoded.
If (Position("data:"; $html)=1)
	$html:=Substring($html; Position(","; $html)+1)
End if
$html:=Replace string($html; "__TITLE__"; $form.タイトル)
$html:=Replace string($html; "__THISID__"; $form.fmID)
$html:=Replace string($html; "__DATA__"; $parts.join("^^^^"))

// port shim: FileMaker.PerformScript -> $4d bridge (web area, embedded engine)
$html:=Replace string($html; "FileMaker.PerformScript('記入終了',JSON.stringify(result));"; "$4d.IntakeSubmit(\""+$form.fmID+"\", JSON.stringify(result));")
$html:=Replace string($html; "FileMaker.PerformScript(\"ホームに移動\");"; "$4d.IntakeGoHome();")

var $b64 : Text
Base64 encode($html; $b64)
$url:="data:text/html;charset=utf-8;base64,"+$b64
