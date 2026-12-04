local WeeklyCopiesRaidCtrl = class("WeeklyCopiesRaidCtrl", BaseCtrl)
WeeklyCopiesRaidCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  blur = {
    sNodeName = "t_fullscreen_blur_blue"
  },
  aniBlur = {
    sNodeName = "t_fullscreen_blur_blue",
    sComponentName = "Animator"
  },
  btnBlur = {
    sNodeName = "snapshot",
    sComponentName = "Button",
    callback = "OnBtnClick_ClosePop"
  },
  aniReward = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Animator"
  },
  RaidCount = {
    sNodeName = "---RaidCount---",
    sCtrlName = "Game.UI.WeeklyCopies.WeeklyCopiesRaidCountCtrl"
  },
  Reward = {
    sNodeName = "---Reward---",
    sCtrlName = "Game.UI.Raid.RaidRewardCtrl"
  }
}
WeeklyCopiesRaidCtrl._mapEventConfig = {
  RaidShowReward = "OnEvent_Reward",
  RaidShowPop = "OnEvent_RaidShowPop",
  RaidEnableClose = "OnEvent_EnableClose"
}

function WeeklyCopiesRaidCtrl:OpenCount()
  self.ctrlPop = self._mapNode.RaidCount
  self._mapNode.RaidCount:Open(self.nId)
end

function WeeklyCopiesRaidCtrl:OpenReward(tbReward, mapLevelBefore, mapChangeInfo)
  EventManager.Hit(EventId.SetTopBarVisible, false)
  self.ctrlPop = self._mapNode.Reward
  self._mapNode.Reward:Open(tbReward, mapLevelBefore, mapChangeInfo, self._mapNode.aniReward)
end

function WeeklyCopiesRaidCtrl:Awake()
  self.ctrlPop = nil
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.nId = tbParam[1]
  end
  self._mapNode.Reward.gameObject:SetActive(false)
  self._mapNode.RaidCount.gameObject:SetActive(false)
end

function WeeklyCopiesRaidCtrl:OnEnable()
  self._mapNode.blur:SetActive(true)
  self:OpenCount()
end

function WeeklyCopiesRaidCtrl:OnDisable()
end

function WeeklyCopiesRaidCtrl:OnDestroy()
end

function WeeklyCopiesRaidCtrl:OnEvent_Reward(tbReward, mapLevelBefore, mapChangeInfo)
  self._mapNode.btnBlur.interactable = false
  if self.ctrlPop then
    self.ctrlPop:PlayOutAni()
    self.ctrlPop = nil
  end
  self:AddTimer(1, 0.2, function()
    self:OpenReward(tbReward, mapLevelBefore, mapChangeInfo)
  end, true, true, true)
  EventManager.Hit(EventId.TemporaryBlockInput, 0.2)
end

function WeeklyCopiesRaidCtrl:OnEvent_RaidShowPop(bShow)
  if not bShow then
    self:OnBtnClick_ClosePop()
  else
    self.gameObject:SetActive(true)
    self._mapNode.blur:SetActive(true)
    self:OpenCount()
  end
end

function WeeklyCopiesRaidCtrl:OnBtnClick_ClosePop()
  EventManager.Hit(EventId.SetTopBarVisible, true)
  if self.ctrlPop then
    self.ctrlPop:PlayOutAni()
    self.ctrlPop = nil
  end
  self._mapNode.aniBlur:SetTrigger("tOut")
  self:AddTimer(1, 0.2, function()
    self._mapNode.blur:SetActive(false)
    EventManager.Hit(EventId.ClosePanel, PanelId.WeeklyCopiesRaid)
  end, true, true, true)
  EventManager.Hit(EventId.TemporaryBlockInput, 0.2)
end

function WeeklyCopiesRaidCtrl:OnEvent_EnableClose()
  self._mapNode.btnBlur.interactable = true
end

return WeeklyCopiesRaidCtrl
