// FormEdit form method

If (Form event code=On Load)
	Form.entity:=ds.問診票.get(Form.formID)
	Form.title:=Form.entity.タイトル
	Form.qType:=New object
	Form.qType.values:=New collection("一択"; "複数"; "自由")
	Form.qType.index:=-1
	Form.questions:=BuildQuestionsCollection(Form.formID)
	Form.editingID:=0
End if
