local TraceHuntRaidCtrl = class("TraceHuntRaidCtrl", BaseCtrl)
TraceHuntRaidCtrl._mapNodeConfig = {
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Title"
  },
  txtFastDesc1 = {sComponentName = "TMP_Text"},
  txtFastDesc2 = {sComponentName = "TMP_Text"},
  ScoreStar = {nCount = 7, sComponentName = "Button"},
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  txtBtnCancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Cancel"
  },
  btnConfirm1 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "TraceHunt_Btn_Raid"
  },
  imgRaidIcon = {sComponentName = "Image"},
  txtRaidCount = {sComponentName = "TMP_Text"},
  btnAgain = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_Again"
  },
  againSelect = {},
  texAgainTip = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_LoginWarning"
  }
}
TraceHuntRaidCtrl._mapEventConfig = {}

function TraceHuntRaidCtrl:Open(mapData)
  self.mapData = mapData
  self.bFullStar = PlayerData.TraceHunt:CheckRaidFullStar(mapData.nBossId)
  self.bClickAgain = not PlayerData.TraceHunt:GetRaidWarning(self.bFullStar)
  self._mapNode.againSelect:SetActive(self.bClickAgain)
  self:Refresh()
  self:PlayInAni()
end

function TraceHuntRaidCtrl:Refresh()
  local mapData = self.mapData
  if mapData == nil then
    return
  end
  local nHard = PlayerData.TraceHunt:GetHelpBossHard()
  local sDifficulty = ConfigTable.GetUIText("TraceHunt_Difficulty" .. nHard) or ""
  local sBossName = self:GetBossName(mapData.nBossId)
  local nStar = PlayerData.TraceHunt:GetBossDifficultyMaxStar(mapData.nBossId, nHard)
  local nMaxStar = PlayerData.TraceHunt:GetMaxStar()
  NovaAPI.SetTMPText(self._mapNode.txtFastDesc1, orderedFormat(ConfigTable.GetUIText("TraceHunt_RaidWindow_MaxStarDesc") or "", sBossName, sDifficulty))
  if nStar >= nMaxStar then
    local mapItemCfg = ConfigTable.GetData_Item(ConfigTable.GetConfigNumber("TraceHuntPermitItemTid"))
    NovaAPI.SetTMPText(self._mapNode.txtFastDesc2, orderedFormat(ConfigTable.GetUIText("TraceHunt_RaidWindow_RaidConfirm") or "", mapItemCfg and mapItemCfg.Title))
  else
    local mapItemCfg = ConfigTable.GetData_Item(AllEnum.CoinItemId.TraceHunt)
    NovaAPI.SetTMPText(self._mapNode.txtFastDesc2, orderedFormat(ConfigTable.GetUIText("TraceHunt_RaidWindow_RewardWarning") or "", mapItemCfg and mapItemCfg.Title))
  end
  for i = 1, 7 do
    self._mapNode.ScoreStar[i].gameObject:SetActive(nMaxStar >= i)
    if nMaxStar >= i then
      self._mapNode.ScoreStar[i].interactable = nStar >= i
    end
  end
  local nId = ConfigTable.GetConfigNumber("TraceHuntPermitItemTid")
  local nCost = PlayerData.TraceHunt:GetHuntCostCount()
  local nHasCoin = PlayerData.TraceHunt:GetHuntTokenCount()
  self:SetSprite_Coin(self._mapNode.imgRaidIcon, nId)
  NovaAPI.SetTMPText(self._mapNode.txtRaidCount, math.ceil(nCost))
  NovaAPI.SetTMPColor(self._mapNode.txtRaidCount, nCost <= nHasCoin and Blue_Normal or Red_Unable)
end

function TraceHuntRaidCtrl:GetBossName(nBossId)
  local mapBossCfg = ConfigTable.GetData("TraceHuntBoss", nBossId)
  if not mapBossCfg then
    return ""
  end
  local mData = ConfigTable.GetData("Monster", mapBossCfg.MonsterId)
  if not mData then
    return ""
  end
  local mSkin = ConfigTable.GetData("MonsterSkin", mData.FAId)
  if not mSkin then
    return ""
  end
  local mManual = ConfigTable.GetData("MonsterManual", mSkin.MonsterManual)
  return mManual and mManual.Name or ""
end

function TraceHuntRaidCtrl:PlayInAni()
  self.gameObject:SetActive(true)
  self.ani:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
end

function TraceHuntRaidCtrl:PlayOutAni()
  self.ani:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, "Close", true, true, true)
end

function TraceHuntRaidCtrl:Close()
  self.gameObject:SetActive(false)
  self.mapData = nil
end

function TraceHuntRaidCtrl:Awake()
  self.ani = self.gameObject.transform:GetComponent("Animator")
  self.mapData = nil
  self.bClickAgain = false
end

function TraceHuntRaidCtrl:OnEnable()
end

function TraceHuntRaidCtrl:OnDisable()
end

function TraceHuntRaidCtrl:OnDestroy()
end

function TraceHuntRaidCtrl:OnBtnClick_Cancel(btn)
  EventManager.Hit("TraceHuntRaidClosePop")
end

function TraceHuntRaidCtrl:OnBtnClick_Confirm(btn)
  if self.mapData == nil then
    return
  end
  EventManager.Hit("TraceHuntRaidConfirm", self.mapData)
end

function TraceHuntRaidCtrl:OnBtnClick_Again()
  self.bClickAgain = not self.bClickAgain
  self._mapNode.againSelect:SetActive(self.bClickAgain)
  PlayerData.TraceHunt:SetRaidWarning(self.bFullStar, not self.bClickAgain)
end

return TraceHuntRaidCtrl
