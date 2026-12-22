local TrainingResultCtrl = class("TrainingResultCtrl", BaseCtrl)
local WwiseManager = CS.WwiseAudioManager.Instance
TrainingResultCtrl._mapNodeConfig = {
  txtDamageTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_TotalDamage"
  },
  txtDpsTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_Dps"
  },
  txtTimeTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_ElapsedTime"
  },
  txtTimeValue = {sComponentName = "TMP_Text"},
  txtDamageValue = {sComponentName = "TMP_Text"},
  txtDpsValue = {sComponentName = "TMP_Text"},
  goMainlineNameSuc = {},
  Mask = {
    sComponentName = "CanvasGroup"
  },
  ButtonClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  }
}

function TrainingResultCtrl:OnEnable()
  local tbParam = self:GetPanelParam()
  local nTime, nDamage, tbChar = tbParam[1], tbParam[2], tbParam[3]
  local training = PlayerData.Training
  training:UploadTrainingEvent("2")
  local node = self._mapNode
  NovaAPI.SetTMPText(node.txtTimeValue, training:FormatBattleTime(nTime))
  NovaAPI.SetTMPText(node.txtDamageValue, training:FormatStat(nDamage))
  NovaAPI.SetTMPText(node.txtDpsValue, training:FormatDps(nDamage, nTime))
  node.goMainlineNameSuc:SetActive(false)
  node.Mask.gameObject:SetActive(false)
  self.bProcessingClose = false
  EventManager.Hit(EventId.AvgBubbleShutDown)
  WwiseManager:PostEvent("ui_loading_combatSFX_mute", nil, false)
  WwiseManager:PostEvent("char_common_all_pause")
  WwiseManager:PostEvent("mon_common_all_pause")
  WwiseManager:SetState("level", "None")
  WwiseManager:SetState("combat", "None")
  WwiseManager:PlaySound("ui_roguelike_victory")
  WwiseManager:SetState("system", "victory")
  PlayerData.Voice:PlayBattleResultVoice(tbChar, true)
  EventManager.Hit(EventId.TemporaryBlockInput, 4)
  self:AddTimer(1, 3, function()
    PlayerData.SideBanner:TryOpenSideBanner()
  end, true, true, true)
end

function TrainingResultCtrl:OnDisable()
  PlayerData.Voice:StopCharVoice()
  if self.seqClose then
    self.seqClose:Kill()
    self.seqClose = nil
  end
end

function TrainingResultCtrl:OnBtnClick_Close()
  if self.bProcessingClose then
    return
  end
  self.bProcessingClose = true
  local mask = self._mapNode.Mask
  NovaAPI.SetCanvasGroupAlpha(mask, 0)
  mask.gameObject:SetActive(true)
  self.seqClose = DOTween.Sequence()
  self.seqClose:Append(mask:DOFade(1, 0.5))
  self.seqClose:AppendCallback(function()
    self.seqClose = nil
    NovaAPI.EnterModule("MainMenuModuleScene", true, 17)
  end)
  self.seqClose:SetUpdate(true)
end

return TrainingResultCtrl
