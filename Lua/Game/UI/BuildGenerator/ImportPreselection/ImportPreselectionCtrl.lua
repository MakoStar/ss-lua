local ImportPreselectionCtrl = class("ImportPreselectionCtrl", BaseCtrl)
ImportPreselectionCtrl._mapNodeConfig = {
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_Import_Title"
  },
  txtCodeDesc = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_Import_Input"
  },
  input = {
    sComponentName = "TMP_InputField",
    callback = "OnValueChanged_Import"
  },
  btnClose = {sComponentName = "UIButton", callback = "ClosePanel"},
  btnClose1 = {sComponentName = "UIButton", callback = "ClosePanel"},
  btnConfirm2 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Confirm"
  },
  animator = {
    sNodeName = "---Import---",
    sComponentName = "Animator"
  }
}
ImportPreselectionCtrl._mapEventConfig = {}

function ImportPreselectionCtrl:Refresh()
  NovaAPI.SetTMPInputFieldText(self._mapNode.input, "")
end

function ImportPreselectionCtrl:PlayInAni()
  self.gameObject:SetActive(true)
  self._mapNode.animator:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
end

function ImportPreselectionCtrl:PlayOutAni(callback)
  self._mapNode.animator:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, callback, true, true, true)
end

function ImportPreselectionCtrl:ClosePanel()
  local function cb()
    EventManager.Hit(EventId.ClosePanel, PanelId.BuildGeneratorImportPreselectionPanel)
  end
  
  self:PlayOutAni(cb)
end

function ImportPreselectionCtrl:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.callback = tbParam[1]
    self.bNeedHint = tbParam[2]
  end
  self:Refresh()
  self:PlayInAni()
end

function ImportPreselectionCtrl:OnEnable()
end

function ImportPreselectionCtrl:OnDisable()
end

function ImportPreselectionCtrl:OnDestroy()
end

function ImportPreselectionCtrl:OnValueChanged_Import(_, sContent)
  if sContent == nil or sContent == "" then
    return
  end
  local sFiltered = string.gsub(sContent, "[^A-Za-z0-9+/=]", "")
  if sFiltered ~= sContent then
    NovaAPI.SetTMPInputFieldText(self._mapNode.input, sFiltered)
  end
end

function ImportPreselectionCtrl:OnBtnClick_Confirm(btn)
  local sCode = NovaAPI.GetTMPInputFieldText(self._mapNode.input)
  
  local function confirmCallback()
    if self.callback ~= nil and type(self.callback) == "function" then
      self.callback(sCode)
    end
    self:ClosePanel()
  end
  
  if sCode == "" or sCode == nil then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_EmptyCode"))
    return
  end
  if self.bNeedHint == true then
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("BuildGenerator_ImportTips"),
      callbackConfirm = confirmCallback
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  else
    confirmCallback()
  end
end

return ImportPreselectionCtrl
