#DECLARE -> $forms : Collection

// Builds the collection that feeds the 問診票 list boxes on Home and Admin:
// one object per form with its title and question count.

$forms:=New collection
var $e : Object
For each ($e; ds.問診票.all().orderBy("ID asc"))
	$forms.push(New object( \
		"ID"; $e.ID; \
		"タイトル"; $e.タイトル; \
		"質問数"; $e.質問リスト.length))
End for each
