local StarTowerAutoDecisionImportCtrl = class("StarTowerAutoDecisionImportCtrl", BaseCtrl)
StarTowerAutoDecisionImportCtrl._mapNodeConfig = {
  inputImport = {
    sComponentName = "TMP_InputField",
    callback = "OnValueChanged_Import"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_ImportPlan"
  },
  txtCodeDesc = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_ImportPlan_PlaceHolder"
  },
  txtImportPlanTip = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_ImportPlan_Tip"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Confirm"
  },
  btnConfirm2 = {sComponentName = "UIButton", callback = "Confirm"},
  btnClose = {sComponentName = "UIButton", callback = "Close"},
  btnCloseImport = {sComponentName = "UIButton", callback = "Close"},
  animWindow = {
    sNodeName = "---Import---",
    sComponentName = "Animator"
  }
}

function StarTowerAutoDecisionImportCtrl:Open(onImport)
  self.onImport = onImport
  NovaAPI.SetTMPInputFieldText(self._mapNode.inputImport, "")
  self.gameObject:SetActive(true)
  self._mapNode.animWindow:Play("t_window_04_t_in")
end

function StarTowerAutoDecisionImportCtrl:OnValueChanged_Import(_, sContent)
  if not sContent or sContent == "" then
    return
  end
  local sFiltered = string.gsub(sContent, "[^A-Za-z0-9+/=]", "")
  if sFiltered ~= sContent then
    NovaAPI.SetTMPInputFieldText(self._mapNode.inputImport, sFiltered)
  end
end

function StarTowerAutoDecisionImportCtrl:Confirm()
  local sCode = NovaAPI.GetTMPInputFieldText(self._mapNode.inputImport)
  if self.onImport and self.onImport(sCode) then
    self:Close()
  else
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_CodeImportErr"))
  end
end

function StarTowerAutoDecisionImportCtrl:Close()
  self.onImport = nil
  self.gameObject:SetActive(false)
end

return StarTowerAutoDecisionImportCtrl
