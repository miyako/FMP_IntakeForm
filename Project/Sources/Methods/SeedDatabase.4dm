#DECLARE()

// Seeds the database from Resources/seed.json on first launch.
// The seed is a verbatim extraction of the FileMaker sample's tables
// (see scripts/build_seed.py and Documentation/PORT-NOTES.md).

If (ds.問診票.getCount()>0)
	return  // already seeded
End if

var $seedFile : 4D.File
$seedFile:=Folder("/RESOURCES").file("seed.json")
If (Not($seedFile.exists))
	ALERT("Resources/seed.json が見つかりません。")
	return
End if

var $seed : Object
$seed:=JSON Parse($seedFile.getText())

// ---- 問診票作成ツール (settings, single record) ----
var $e : Object
$e:=ds.問診票作成ツール.new()
$e.fmID:=$seed.settings.PrimaryKey
If ($seed.settings.スタッフ確認コード#null)
	$e.スタッフ確認コード:=$seed.settings.スタッフ確認コード
End if
$e.MainHTML:=$seed.settings.MainHTML
var $logoFile : 4D.File
$logoFile:=Folder("/RESOURCES").file("logo.jpg")
If ($logoFile.exists)
	var $logo : Picture
	READ PICTURE FILE($logoFile.platformPath; $logo)
	$e.logo:=$logo
End if
$e.save()

// ---- 問診票 (forms) ----
var $formMap : Object
$formMap:=New object
var $f : Object
For each ($f; $seed.forms)
	$e:=ds.問診票.new()
	$e.fmID:=$f.PrimaryKey
	$e.タイトル:=$f.タイトル
	$e.save()
	$formMap[$f.PrimaryKey]:=$e.ID
End for each

// ---- 質問 (questions) ----
var $questionMap : Object
$questionMap:=New object
var $q : Object
For each ($q; $seed.questions)
	$e:=ds.質問.new()
	$e.fmID:=$q.PrimaryKey
	$e.fk問診票:=$q.fk問診票
	If ($q.fk問診票#null)
		$e.問診票ID:=$formMap[$q.fk問診票]
	End if
	$e.タイプ:=$q.タイプ
	$e.質問:=$q.質問
	If ($q.選択項目#null)
		$e.選択項目:=$q.選択項目
	End if
	$e.並び順:=$q.並び順
	$e.save()
	$questionMap[$q.PrimaryKey]:=$e.ID
End for each

// ---- 質問細目 (question items / choices) ----
var $it : Object
For each ($it; $seed.items)
	$e:=ds.質問細目.new()
	$e.fmID:=$it.PrimaryKey
	$e.項目名:=$it.項目名
	$e.fk質問:=$it.fk質問
	If ($it.fk質問#null)
		$e.質問ID:=$questionMap[$it.fk質問]
	End if
	$e.save()
End for each

// ---- 結果 (submissions) ----
var $resultMap : Object
$resultMap:=New object
var $r : Object
For each ($r; $seed.results)
	$e:=ds.結果.new()
	$e.fmID:=$r.PrimaryKey
	$e.名前:=$r.名前
	$e.患者ID:=$r.患者ID
	$e.fk問診票:=$r.fk問診票
	If ($r.fk問診票#null)
		$e.問診票ID:=$formMap[$r.fk問診票]
	End if
	$e.fk質問:=$r.fk質問
	$e.save()
	$resultMap[$r.PrimaryKey]:=$e.ID
End for each

// ---- 回答 (answers) ----
var $a : Object
For each ($a; $seed.answers)
	$e:=ds.回答.new()
	$e.fmID:=$a.PrimaryKey
	$e.回答:=$a.回答
	$e.fk結果:=$a.fk結果
	If ($a.fk結果#null)
		$e.結果ID:=$resultMap[$a.fk結果]
	End if
	$e.fk質問:=$a.fk質問
	If ($a.fk質問#null)
		$e.質問ID:=$questionMap[$a.fk質問]
	End if
	If ($a.質問作成スタンプ#null)
		$e.質問作成スタンプ:=$a.質問作成スタンプ
	End if
	$e.save()
End for each
