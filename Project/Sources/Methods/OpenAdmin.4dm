#DECLARE()

// Opens the Admin form (管理者モード), guarded by the staff code
// (スタッフ確認コード) when one is set in the settings record.

var $settings : Object
$settings:=ds.問診票作成ツール.all().first()

If ($settings#Null) && ($settings.スタッフ確認コード#"")
	var $code : Text
	$code:=Request("スタッフ確認コードを入力してください。"; "")
	If (OK=0)
		return
	End if
	If ($code#$settings.スタッフ確認コード)
		ALERT("コードが違います。")
		return
	End if
End if

var $window : Integer
$window:=Open form window("Admin"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE("管理者モード"; $window)
DIALOG("Admin"; *)
