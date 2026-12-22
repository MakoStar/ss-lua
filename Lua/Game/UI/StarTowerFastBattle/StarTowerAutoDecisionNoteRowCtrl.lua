local Row = class("StarTowerAutoDecisionNoteRowCtrl", BaseCtrl)
Row._mapNodeConfig = {
  obj_On = {},
  obj_Off = {},
  btn_AddMusical = {sComponentName = "UIButton", callback = "Pick"},
  btn_Reselect = {sComponentName = "UIButton", callback = "Pick"},
  btn_Delete = {sComponentName = "UIButton", callback = "Delete"},
  txtBtnAddMusical = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_NotePriority_Add"
  },
  txtMusicalTitle1 = {sComponentName = "TMP_Text"},
  iconMusical = {sComponentName = "Image"},
  btnChoose = {
    nCount = 3,
    sComponentName = "UIButton",
    callback = "Choose"
  },
  txtChoose = {nCount = 3, sComponentName = "TMP_Text"},
  Checkmark = {nCount = 3, sComponentName = "Animator"},
  Mask = {nCount = 3}
}

function Row:Refresh(owner, nRow, rule, bShowAdd)
  self.owner = owner
  self.nRow = nRow
  local nodes = self._mapNode
  self.gameObject:SetActive(rule ~= nil or bShowAdd)
  nodes.obj_On:SetActive(rule ~= nil)
  nodes.obj_Off:SetActive(bShowAdd)
  if not rule then
    return
  end
  local cfg = ConfigTable.GetData("SubNoteSkill", rule.nNoteId)
  NovaAPI.SetTMPText(nodes.txtMusicalTitle1, cfg.Name)
  self:SetPngSprite(nodes.iconMusical, cfg.Icon)
  for i, nMode in ipairs(owner.tbNoteModes) do
    NovaAPI.SetTMPText(nodes.txtChoose[i], owner.tbNoteModeText[i] or "")
    nodes.Mask[i]:SetActive(false)
    nodes.Checkmark[i]:Play(nMode == rule.nMode and "checkmark_in" or "checkmark_out", -1, 1)
  end
end

function Row:Pick()
  self.owner:PickNoteForRow(self.nRow)
end

function Row:Delete()
  table.remove(self.owner.mapCurPreset.tbNoteRules, self.nRow)
  self.owner:RefreshNoteRules()
end

function Row:Choose(_, nIndex)
  self.owner.mapCurPreset.tbNoteRules[self.nRow].nMode = self.owner.tbNoteModes[nIndex]
  self.owner:RefreshNoteRules()
end

return Row
