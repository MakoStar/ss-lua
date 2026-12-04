local InfinityTowerSeasonSelectTowerCtrl = class("InfinityTowerSeasonSelectTowerCtrl", BaseCtrl)
local SEASON_TOWER_ID = 8
local LEVEL_COUNT = 5
local STAR_COUNT = 4
local PageType = {
  List = 1,
  BossSelect = 2,
  LvInfo = 3
}
InfinityTowerSeasonSelectTowerCtrl._mapNodeConfig = {
  ImgBG = {sNodeName = "----BG----", sComponentName = "Image"},
  TopBarPanel = {
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  txt_SeasonTitle = {sComponentName = "TMP_Text"},
  imgSeasonNum = {},
  txt_SeasonNum = {sComponentName = "TMP_Text"},
  txt_SeasonTime = {sComponentName = "TMP_Text"},
  rtList = {},
  rtLevel = {
    nCount = LEVEL_COUNT,
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerSeasonLevelItem"
  },
  rtBossSelect = {},
  rtLvBoss = {
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerSeasonLvInfoCtrl"
  },
  txtHighPoint = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_HighPoint"
  },
  txtPointNum = {sComponentName = "TMP_Text"},
  txtCupPointNum = {sComponentName = "TMP_Text"},
  rtBossLeft = {
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerSeasonBossItem"
  },
  rtBossRight = {
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerSeasonBossItem"
  },
  goEnemyInfo = {
    sCtrlName = "Game.UI.MainlineEx.MainlineMonsterInfoCtrl"
  },
  btnReward = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Reward"
  },
  TMPBtnReward = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_SeasonReward"
  },
  goRewardView = {
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerSeasonRewardCtrl"
  },
  goRatingView = {
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerSeasonRatingCtrl"
  },
  rtSeasonTitle = {},
  txt_RewardFill = {
    sComponentName = "TMP_Text",
    sLanguageId = "IceCreamTruck_LevelAward"
  },
  btnNodeRewardItem = {sComponentName = "Button", nCount = STAR_COUNT},
  btnItem = {nCount = STAR_COUNT, sComponentName = "UIButton"},
  Rewarditem = {
    nCount = STAR_COUNT,
    sCtrlName = "Game.UI.TemplateEx.TemplateItemCtrl"
  },
  btnSeasonRewardDesc = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_RewardDesc"
  },
  goRedDotReward = {}
}
InfinityTowerSeasonSelectTowerCtrl._mapEventConfig = {
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_Home",
  Infinity_Season_ShowBossSelect = "OnEvent_ShowBossSelect",
  Infinity_Season_ShowLvInfo = "OnEvent_ShowLvInfo",
  Infinity_Season_ShowMonsterInfo = "OnEvent_ShowMonsterInfo",
  MonsterInfoClosed = "OnEvent_MonsterInfoClosed"
}
InfinityTowerSeasonSelectTowerCtrl._mapRedDotConfig = {
  [RedDotDefine.Map_InfinityTowerSeasonReward] = {
    sNodeName = "goRedDotReward"
  }
}

function InfinityTowerSeasonSelectTowerCtrl:Awake()
  self.nPage = PageType.List
  self.bLvInfoFromBossSelect = false
  self.anim = self.gameObject:GetComponent("Animator")
end

function InfinityTowerSeasonSelectTowerCtrl:FadeIn()
  EventManager.Hit(EventId.SetTransition)
  self:PlayInAnim()
end

function InfinityTowerSeasonSelectTowerCtrl:FadeOut()
end

function InfinityTowerSeasonSelectTowerCtrl:OnEnable()
  local tbParam = self:GetPanelParam()
  self.nSeasonId = tbParam and tbParam[1]
  self:Refresh()
  self:ShowPage(self.nPage)
  self:RefreshCurPage()
end

function InfinityTowerSeasonSelectTowerCtrl:OnDisable()
  self:StopSeasonTimer()
end

function InfinityTowerSeasonSelectTowerCtrl:OnDestroy()
end

function InfinityTowerSeasonSelectTowerCtrl:OnRelease()
end

function InfinityTowerSeasonSelectTowerCtrl:PlayInAnim()
  if self.anim ~= nil and self.anim:IsNull() == false then
    self.anim:Play("InfinityTowerSeasonSelectT_in", 0, 0)
  end
end

function InfinityTowerSeasonSelectTowerCtrl:ShowPage(nPage)
  if nPage ~= PageType.LvInfo then
    self._mapNode.rtLvBoss:UnLoadRabbit()
  end
  self.nPage = nPage
  self._mapNode.rtList:SetActive(nPage == PageType.List)
  self._mapNode.rtSeasonTitle:SetActive(nPage == PageType.List)
  self._mapNode.rtBossSelect:SetActive(nPage == PageType.BossSelect)
  self._mapNode.rtLvBoss.gameObject:SetActive(nPage == PageType.LvInfo)
  self:RefreshRewardBtn()
end

function InfinityTowerSeasonSelectTowerCtrl:IsSeasonEnd()
  local nSeasonId = self.nSeasonId or PlayerData.InfinityTower:GetCurrentSeasonId()
  local seasonControlData = ConfigTable.GetData("InfinityTowerSeasonControl", nSeasonId)
  if seasonControlData == nil then
    return true
  end
  local nEndTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(seasonControlData.EndTime)
  return nEndTime <= CS.ClientManager.Instance.serverTimeStamp
end

function InfinityTowerSeasonSelectTowerCtrl:RefreshRewardBtn()
  local bShow = self.nPage ~= PageType.LvInfo and not self:IsSeasonEnd()
  self._mapNode.btnReward.gameObject:SetActive(bShow)
end

function InfinityTowerSeasonSelectTowerCtrl:Refresh()
  self:RefreshSeasonInfo()
  self:RefreshLevelList()
end

function InfinityTowerSeasonSelectTowerCtrl:RefreshLevelList()
  local nSeasonId = self.nSeasonId or PlayerData.InfinityTower:GetCurrentSeasonId()
  local tbStage = PlayerData.InfinityTower:GetSeasonStageList(nSeasonId)
  for i = 1, LEVEL_COUNT do
    self._mapNode.rtLevel[i]:InitLevel(i, nSeasonId, tbStage[i])
  end
end

function InfinityTowerSeasonSelectTowerCtrl:RefreshSeasonInfo()
  local towerData = ConfigTable.GetData("InfinityTower", SEASON_TOWER_ID)
  NovaAPI.SetTMPText(self._mapNode.txt_SeasonTitle, towerData and towerData.Name or "")
  self:StopSeasonTimer()
  PlayerData.InfinityTower:HandleSeasonControl()
  local nCurSeasonId = PlayerData.InfinityTower:GetCurrentSeasonId()
  local nSeasonId = self.nSeasonId or nCurSeasonId
  local seasonControlData = 0 < nSeasonId and ConfigTable.GetData("InfinityTowerSeasonControl", nSeasonId) or nil
  self._mapNode.imgSeasonNum:SetActive(0 < nCurSeasonId and seasonControlData ~= nil)
  NovaAPI.SetTMPText(self._mapNode.txt_SeasonNum, seasonControlData and seasonControlData.Name or "")
  self.nSeasonRemainTime = 0
  if seasonControlData ~= nil then
    local clientManager = CS.ClientManager.Instance
    local nCurTime = clientManager.serverTimeStamp
    local nOpenTime = clientManager:ISO8601StrToTimeStamp(seasonControlData.OpenTime)
    if nCurTime >= nOpenTime then
      local nEndTime = clientManager:ISO8601StrToTimeStamp(seasonControlData.EndTime)
      self.nSeasonRemainTime = nEndTime - nCurTime
    end
  end
  self._mapNode.txt_SeasonTime.gameObject:SetActive(0 < self.nSeasonRemainTime)
  if 0 < self.nSeasonRemainTime then
    NovaAPI.SetTMPText(self._mapNode.txt_SeasonTime, self:GetTimeStr(self.nSeasonRemainTime))
    
    local function refreshTime()
      self.nSeasonRemainTime = self.nSeasonRemainTime - 1
      if self.nSeasonRemainTime <= 0 then
        self:RefreshSeasonInfo()
        self:RefreshRewardBtn()
        return
      end
      NovaAPI.SetTMPText(self._mapNode.txt_SeasonTime, self:GetTimeStr(self.nSeasonRemainTime))
    end
    
    self.seasonTimer = self:AddTimer(0, 1, refreshTime, true, true, true)
  end
end

function InfinityTowerSeasonSelectTowerCtrl:StopSeasonTimer()
  if self.seasonTimer ~= nil then
    self.seasonTimer:Cancel()
    self.seasonTimer = nil
  end
end

function InfinityTowerSeasonSelectTowerCtrl:GetTimeStr(nRemainTime)
  local sTimeStr = ""
  if nRemainTime <= 60 then
    local sec = math.floor(nRemainTime)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Sec") or "", sec)
  elseif 60 < nRemainTime and nRemainTime <= 3600 then
    local min = math.floor(nRemainTime / 60)
    local sec = math.floor(nRemainTime - min * 60)
    if sec == 0 then
      min = min - 1
      sec = 60
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Min") or "", min, sec)
  elseif 3600 < nRemainTime and nRemainTime <= 86400 then
    local hour = math.floor(nRemainTime / 3600)
    local min = math.floor((nRemainTime - hour * 3600) / 60)
    if min == 0 then
      hour = hour - 1
      min = 60
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Hour") or "", hour, min)
  elseif 86400 < nRemainTime then
    local day = math.floor(nRemainTime / 86400)
    local hour = math.floor((nRemainTime - day * 86400) / 3600)
    if hour == 0 then
      day = day - 1
      hour = 24
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Day") or "", day, hour)
  end
  return sTimeStr
end

function InfinityTowerSeasonSelectTowerCtrl:RefreshCurPage()
  local nSeasonId = self.nSeasonId or PlayerData.InfinityTower:GetCurrentSeasonId()
  if self.selectBossStage ~= nil and (self.nPage == PageType.BossSelect or self.nPage == PageType.LvInfo and self.bLvInfoFromBossSelect) then
    self:RefreshBossSelect()
  end
  if self.nPage == PageType.LvInfo and self.selectFloor ~= nil then
    self._mapNode.rtLvBoss:InitLvInfo(nSeasonId, self.selectFloor)
  end
end

function InfinityTowerSeasonSelectTowerCtrl:OnEvent_ShowBossSelect(stageData)
  self.selectBossStage = stageData
  self:ShowPage(PageType.BossSelect)
  self:RefreshBossSelect()
end

function InfinityTowerSeasonSelectTowerCtrl:RefreshBossSelect()
  local stageData = self.selectBossStage
  local nSeasonId = self.nSeasonId or PlayerData.InfinityTower:GetCurrentSeasonId()
  local tbFloor = PlayerData.InfinityTower:GetSeasonStageFloorList(stageData.Id)
  self._mapNode.rtBossLeft:InitBoss(nSeasonId, tbFloor[1])
  self._mapNode.rtBossRight:InitBoss(nSeasonId, tbFloor[2])
  local nScore = PlayerData.InfinityTower:GetSeasonStageScore(nSeasonId, stageData.Id)
  NovaAPI.SetTMPText(self._mapNode.txtPointNum, tostring(nScore))
  NovaAPI.SetTMPText(self._mapNode.txtCupPointNum, tostring(PlayerData.InfinityTower:GetSeasonStageStar(nSeasonId, stageData)))
  local tbReward = {}
  ForEachTableLine(DataTable.InfinityTowerSeasonStageStarReward, function(rewardData)
    if rewardData.StageId == stageData.Id then
      tbReward[rewardData.Index] = rewardData
    end
  end)
  local nMaxScore = 0
  for i = 1, STAR_COUNT do
    local nStarScore = stageData["StarScore" .. i] or 0
    nMaxScore = math.max(nMaxScore, nStarScore)
    local bReach = 0 < nStarScore and nScore >= nStarScore
    local bReceived = PlayerData.InfinityTower:GetSeasonStageStarRewardReceived(nSeasonId, stageData.Id, i)
    local bCanReceive = bReach and not bReceived
    self._mapNode.btnNodeRewardItem[i].interactable = bReach
    local reward = tbReward[i]
    self._mapNode.btnItem[i].gameObject:SetActive(reward ~= nil)
    if reward ~= nil then
      do
        local nItemId = reward.Reward1Tid
        self._mapNode.Rewarditem[i]:SetItem(nItemId, nil, reward.Reward1Qty, nil, bReceived, false, false, true)
        local trRewardItem = self._mapNode.Rewarditem[i].gameObject.transform
        trRewardItem:Find("UIParticle1").gameObject:SetActive(bCanReceive)
        trRewardItem:Find("UIParticle2").gameObject:SetActive(bCanReceive)
        local btnItem = self._mapNode.btnItem[i]
        btnItem.onClick:RemoveAllListeners()
        btnItem.onClick:AddListener(function()
          if bCanReceive then
            PlayerData.InfinityTower:InfinityTowerSeasonStageStarRewardReceiveReq(nSeasonId, stageData.Id, function()
              self:RefreshBossSelect()
            end)
          else
            EventManager.Hit(EventId.OpenPanel, PanelId.ItemTips, btnItem, {nTid = nItemId, bShowDepot = true})
          end
        end)
      end
    end
  end
  local rtFill = self._mapNode.rtBossSelect.transform:Find("imgRewardFill/imgRecordProgressBg/infoRecordProgressMask/infoRecordProgressFill"):GetComponent("RectTransform")
  local rtMask = rtFill.parent:GetComponent("RectTransform")
  local rectMask = rtMask.rect
  local nWidth = 0
  local nPrevScore = 0
  for i, node in ipairs(self._mapNode.btnNodeRewardItem) do
    local nStarScore = stageData["StarScore" .. i] or 0
    if 0 < nStarScore then
      local nLocalX = rtMask:InverseTransformPoint(node.transform.position).x
      local nStarWidth = math.min(math.max(nLocalX - rectMask.xMin, 0), rectMask.width)
      if nScore < nStarScore then
        local nRate = math.max(0, nScore - nPrevScore) / (nStarScore - nPrevScore)
        nWidth = nWidth + (nStarWidth - nWidth) * nRate
        break
      end
      nWidth = nStarWidth
      nPrevScore = nStarScore
    end
  end
  if 0 < nMaxScore and nScore >= nMaxScore then
    nWidth = rectMask.width
  end
  rtFill.sizeDelta = Vector2(nWidth, rtFill.sizeDelta.y)
  rtFill.anchoredPosition = Vector2((nWidth - rectMask.width) / 2, rtFill.anchoredPosition.y)
end

function InfinityTowerSeasonSelectTowerCtrl:OnEvent_ShowLvInfo(floorData)
  if floorData == nil then
    return
  end
  self.selectFloor = floorData
  self.bLvInfoFromBossSelect = self.nPage == PageType.BossSelect
  self:ShowPage(PageType.LvInfo)
  local nSeasonId = self.nSeasonId or PlayerData.InfinityTower:GetCurrentSeasonId()
  self._mapNode.rtLvBoss:InitLvInfo(nSeasonId, floorData)
end

function InfinityTowerSeasonSelectTowerCtrl:OnEvent_ShowMonsterInfo(floorData)
  local flData = ConfigTable.GetData("InfinityTowerFloor", floorData.FloorId)
  if flData == nil then
    return
  end
  self._mapNode.rtLvBoss:SetBubbleVisible(false)
  self._mapNode.goEnemyInfo:ShowPanel(flData.PreviewMonsterGroupId)
end

function InfinityTowerSeasonSelectTowerCtrl:OnEvent_MonsterInfoClosed(monsterInfo)
  if monsterInfo == self._mapNode.goEnemyInfo then
    self._mapNode.rtLvBoss:SetBubbleVisible(true)
  end
end

function InfinityTowerSeasonSelectTowerCtrl:OnBtnClick_RewardDesc()
  local nSeasonId = self.nSeasonId or PlayerData.InfinityTower:GetCurrentSeasonId()
  self._mapNode.goRatingView:Open(nSeasonId)
end

function InfinityTowerSeasonSelectTowerCtrl:OnBtnClick_Reward()
  local nSeasonId = self.nSeasonId or PlayerData.InfinityTower:GetCurrentSeasonId()
  self._mapNode.goRewardView:Open(nSeasonId)
end

function InfinityTowerSeasonSelectTowerCtrl:OnEvent_Back(nPanelId)
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._mapNode.goEnemyInfo.gameObject.activeSelf then
    self._mapNode.goEnemyInfo:OnBtn_ClickClose()
  elseif self._mapNode.goRatingView:IsOpen() then
    self._mapNode.goRatingView:Close()
  elseif self._mapNode.goRewardView:IsOpen() then
    self._mapNode.goRewardView:Close()
  elseif self.nPage == PageType.LvInfo then
    self:ShowPage(self.bLvInfoFromBossSelect and PageType.BossSelect or PageType.List)
    self:PlayInAnim()
  elseif self.nPage == PageType.BossSelect then
    self:ShowPage(PageType.List)
  else
    EventManager.Hit(EventId.ClosePanel, self._panel._nPanelId)
  end
end

function InfinityTowerSeasonSelectTowerCtrl:OnEvent_Home(nPanelId)
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  PanelManager.Home()
end

return InfinityTowerSeasonSelectTowerCtrl
