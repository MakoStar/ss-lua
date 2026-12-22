local SoldierContinueTipsCtrl = class("SoldierContinueTipsCtrl", BaseCtrl)
SoldierContinueTipsCtrl._mapNodeConfig = {
  anim = {
    sNodeName = "goTipsPreview",
    sComponentName = "Animator"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Title"
  },
  txt_Tips = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Continue_Tips"
  },
  txtBtnContinue = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Continue_Btn"
  },
  txtBtnCancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_GiveUp_Btn"
  },
  btnContinue = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Continue"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_GiveUp"
  },
  btnCloseTipPopUp = {sComponentName = "UIButton", callback = "Close"},
  btnClose = {sComponentName = "UIButton", callback = "Close"},
  snapshot = {sComponentName = "UIButton", callback = "Close"}
}

function SoldierContinueTipsCtrl:OnEnable()
  self:Close()
end

function SoldierContinueTipsCtrl:OnDisable()
  self:Close()
end

function SoldierContinueTipsCtrl:Show()
  self._mapNode.btnContinue.gameObject:SetActive(true)
  self._mapNode.btnCancel.gameObject:SetActive(true)
  self.gameObject:SetActive(true)
  self._mapNode.anim:Play("t_window_04_t_in")
end

function SoldierContinueTipsCtrl:Close()
  self._mapNode.anim:Play("t_window_04_t_out")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.2)
  self:AddTimer(1, 0.2, function()
    if self.gameObject == nil or IsNull(self.gameObject) then
      return
    end
    self.gameObject:SetActive(false)
  end, true, true, true)
end

function SoldierContinueTipsCtrl:OnBtnClick_Continue()
  if not self.gameObject.activeSelf then
    return
  end
  self:Close()
  PlayerData.SoldierData:EnterSoldier()
end

function SoldierContinueTipsCtrl:OnBtnClick_GiveUp()
  if not self.gameObject.activeSelf then
    return
  end
  self:Close()
  PlayerData.SoldierData:SendGiveUp()
end

return SoldierContinueTipsCtrl
