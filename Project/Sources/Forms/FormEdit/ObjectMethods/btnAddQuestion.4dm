// FormEdit / 質問を追加 button

ApplyQuestionEdits

var $e : Object
$e:=ds.質問.new()
$e.fk問診票:=Form.entity.fmID
$e.問診票ID:=Form.entity.ID
$e.タイプ:="一択"
$e.質問:="新しい質問"
$e.save()

Form.questions:=BuildQuestionsCollection(Form.formID)
