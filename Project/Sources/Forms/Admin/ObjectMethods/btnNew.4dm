// Admin / 新規 button -- create a new 問診票 and open the editor

var $e : Object
$e:=ds.問診票.new()
$e.タイトル:="新しい問診票"
$e.save()

OpenFormEdit($e.ID)
