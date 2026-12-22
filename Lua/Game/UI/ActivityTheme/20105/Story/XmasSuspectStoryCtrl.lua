local BaseCtrl = require("GameCore.UI.BaseCtrl")
local LocalData = require("GameCore.Data.LocalData")
local XmasSuspectStoryCtrl = class("XmasSuspectStoryCtrl", BaseCtrl)
XmasSuspectStoryCtrl._mapNodeConfig = {
  svStory = {
    sComponentName = "ScrollRect",
    callback = "OnStoryScroll"
  },
  rtOffsetRoots = {
    sNodeName = "OffsetRoot",
    nCount = 2,
    sComponentName = "RectTransform"
  },
  ctlAvgRoot = {
    sNodeName = "goAvgInfoRoot",
    sCtrlName = "Game.UI.ActivityTheme.ActivityAvgInfoExCtrl"
  },
  ctlEnemy = {
    sNodeName = "goEnemyInfo",
    sCtrlName = "Game.UI.MainlineEx.MainlineMonsterInfoCtrl"
  },
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  goChapterComplete = {},
  snapshot_complete = {
    sComponentName = "UIButton",
    callback = "OnBtn_ClickCloseComplete"
  },
  btnOpenClue = {
    sComponentName = "NaviButton",
    callback = "OnClickClue"
  },
  tmpClueTitle = {sComponentName = "TMP_Text", sLanguageId = "Story_Clue"}
}
XmasSuspectStoryCtrl._mapEventConfig = {
  Story_Done = "OnEvent_Story_Done",
  SelectMainlineBattle = "OnEvent_SelectMainlineBattle",
  Story_RewardClosed = "OnEvent_Activity_Story_RewardClosed"
}
local sCluePrefab = "UI/ActivityStoryReview/20105/Clue.prefab"
local mapMultiEntryGroup = {
  STev_15_04_a = 4,
  STev_15_04_b = 4,
  STev_15_04_c = 4
}
local mapStoryArt = {
  STev_15_01 = 1,
  STev_15_BT01 = 2,
  STev_15_02 = 3,
  STev_15_03 = 4,
  STev_15_04 = 5,
  STev_15_04_a = 5,
  STev_15_04_b = 6,
  STev_15_04_c = 7,
  STev_15_05 = 8,
  STev_15_06 = 10,
  STev_15_07 = 11,
  STev_15_08 = 13,
  STev_15_BT02 = 14,
  STev_15_09 = 15,
  STev_15_10 = 16
}

local function SetActive(trRoot, sPath, bActive)
  trRoot:Find(sPath).gameObject:SetActive(bActive)
end

local function SetText(trRoot, sPath, sText)
  NovaAPI.SetTMPText(trRoot:Find(sPath):GetComponent("TMP_Text"), sText)
end

function XmasSuspectStoryCtrl:Awake()
  local tbParam = self:GetPanelParam()
  self._nActId = tbParam[1]
  self._bReview = tbParam[2] == true
  self._objStoryData = self._bReview and PlayerData.StoryReview or PlayerData.ActivityAvg
  local trClueDot = self._mapNode.btnOpenClue.transform:Find("AnimRoot/imgBg/RedDot")
  if trClueDot then
    RedDotManager.RegisterNode(RedDotDefine.AvgClue, nil, trClueDot.gameObject)
  end
  self._nStoryOriginX = self._mapNode.svStory.content.anchoredPosition.x
  self._tbOffsetOriginX = {}
  for i, rtRoot in ipairs(self._mapNode.rtOffsetRoots) do
    self._tbOffsetOriginX[i] = rtRoot.anchoredPosition.x
  end
end

function XmasSuspectStoryCtrl:SyncStoryBackground()
  local nDeltaX = self._mapNode.svStory.content.anchoredPosition.x - self._nStoryOriginX
  for i, rtRoot in ipairs(self._mapNode.rtOffsetRoots) do
    rtRoot.anchoredPosition = Vector2(self._tbOffsetOriginX[i] + nDeltaX, rtRoot.anchoredPosition.y)
  end
end

function XmasSuspectStoryCtrl:OnStoryScroll()
  self:SyncStoryBackground()
  self:UpdateVisibleCards(true)
end

function XmasSuspectStoryCtrl:UpdateVisibleCards(bScrolling)
  if not self._tbStoryCards then
    return
  end
  local scroll = self._mapNode.svStory
  local viewport = scroll.viewport
  local rect = viewport.rect
  local nLeft = scroll.content:InverseTransformPoint(viewport:TransformPoint(Vector3(rect.xMin, 0, 0))).x
  local nRight = scroll.content:InverseTransformPoint(viewport:TransformPoint(Vector3(rect.xMax, 0, 0))).x
  for _, card in pairs(self._tbStoryCards) do
    local bVisible = nLeft < card.nRight and nRight > card.nLeft
    if bVisible and not card.bVisible then
      local sAnim = card.sAnim
      if bScrolling and card.bAvailable then
        sAnim = "XmasSuspectStoryGrid_Open_in"
      end
      card.animator:Play(sAnim, 0, 0)
    end
    card.bVisible = bVisible
  end
end

function XmasSuspectStoryCtrl:OnEnable()
  self._bCantClick = false
  local btnSnapshot = self._mapNode.ctlAvgRoot.gameObject.transform:Find("t_fullscreen_blur_black (1)/snapshot"):GetComponent("UIButton")
  btnSnapshot.onClick:RemoveAllListeners()
  btnSnapshot.onClick:AddListener(function()
    self:OnBtn_ClickCloseLevelInfoPanel()
  end)
  self:OnBtn_ClickCloseLevelInfoPanel()
  self:RefreshPanel(true)
  self:SyncStoryBackground()
end

function XmasSuspectStoryCtrl:OnClickClue()
  if self._objClue == nil then
    local goClue = self:CreatePrefabInstance(sCluePrefab)
    self._objClue = self:BindCtrlByNode(goClue, "Game.UI.ActivityStoryReview.ActivityStoryReviewClueCtrl")
  end
  EventManager.Hit("ActivityStoryReceive_SetVisible", false)
  self._objClue:RefreshPanel(self._nActId, self._objStoryData, nil, function()
    EventManager.Hit("ActivityStoryReceive_SetVisible", true)
  end)
end

function XmasSuspectStoryCtrl:OnPreExit()
  self._objTimeTimer = nil
  if self._objClue and self._objClue.gameObject then
    self._objClue:OnClickClose()
  end
end

function XmasSuspectStoryCtrl:OnDisable()
  self._tbStoryCards = nil
  if self._objClue then
    self:DestroyPrefabInstance(sCluePrefab)
    self._objClue = nil
  end
end

function XmasSuspectStoryCtrl:RefreshPanel(bFocus)
  local tbPreviousCards = self._tbStoryCards
  local tbCards = {}
  self._tbStoryCards = nil
  if self._objTimeTimer then
    self._objTimeTimer:Cancel()
    self._objTimeTimer = nil
  end
  self._tbAllStory, self._nChapterId = self._objStoryData:GetStoryIdListByActivityId(self._nActId)
  local cfgClueStory = self._objStoryData:GetStoryCfgData("STev_15_02")
  self._mapNode.btnOpenClue.gameObject:SetActive(cfgClueStory ~= nil and self._objStoryData:IsStoryReaded(cfgClueStory.Id))
  local tbSlots, mapGroup, mapEndings = {}, {}, {}
  self._nLastStoryId = nil
  local nConfiguredLast
  self._nNextOpen = nil
  self._tbCountdown = {}
  for _, nId in ipairs(self._tbAllStory) do
    local cfg = ConfigTable.GetData("ActivityStory", nId)
    if cfg.IsBranch then
      local tbParent = cfg.ParentStoryId
      local sParent = type(tbParent) == "table" and tbParent[1] or tbParent
      if type(sParent) == "string" and sParent ~= "" then
        mapEndings[sParent] = mapEndings[sParent] or {}
        table.insert(mapEndings[sParent], cfg)
      end
    else
      local nGroup = mapMultiEntryGroup[cfg.StoryId]
      local slot = mapGroup[nGroup]
      if not slot then
        slot = {
          tbEntries = {},
          tbEndings = {}
        }
        table.insert(tbSlots, slot)
        if nGroup then
          mapGroup[nGroup] = slot
        end
      end
      table.insert(slot.tbEntries, cfg)
      self._nLastStoryId = cfg.Id
      if cfg.IsLast then
        nConfiguredLast = cfg.Id
      end
    end
    local bOpen, nStart = self._objStoryData:IsOpen(cfg.StoryId, self._nActId)
    if not bOpen then
      local nOpen = nStart + cfg.DayOpen * 86400
      self._nNextOpen = math.min(self._nNextOpen or nOpen, nOpen)
    end
  end
  self._nLastStoryId = nConfiguredLast or self._nLastStoryId
  local scroll = self._mapNode.svStory
  local nRecent = self._objStoryData:GetRecentStoryId(self._nChapterId)
  local trFocus
  local nGrid = 0
  for _, slot in ipairs(tbSlots) do
    for _, cfg in ipairs(slot.tbEntries) do
      local tbEndings = mapEndings[cfg.StoryId]
      if tbEndings then
        self:AppendVisibleEndings(slot.tbEndings, tbEndings)
      end
    end
    for i = 1, math.max(1, #slot.tbEndings) do
      nGrid = nGrid + 1
      local trSlot = scroll.content:Find("tog" .. nGrid)
      if not trSlot then
        trSlot = instantiate(scroll.content:Find("tog1").gameObject, scroll.content).transform
        trSlot.gameObject.name = "tog" .. nGrid
      end
      trSlot.gameObject:SetActive(true)
      local bMulti = 1 < #slot.tbEntries
      SetActive(trSlot, "Normal", i == 1 and not bMulti)
      SetActive(trSlot, "Branch", i == 1 and bMulti)
      if i == 1 then
        if bMulti then
          for j = 1, 3 do
            SetActive(trSlot, "Branch/tog" .. j, slot.tbEntries[j] ~= nil)
          end
        end
        for j, cfg in ipairs(slot.tbEntries) do
          local sPath = bMulti and "Branch/tog" .. j or "Normal"
          self:RefreshCard(trSlot:Find(sPath), cfg, bMulti and "Branch" or "Normal", tbCards)
          if cfg.Id == nRecent then
            trFocus = trSlot
          end
        end
      end
      local cfgEnding = slot.tbEndings[i]
      SetActive(trSlot, "BadEnd", cfgEnding ~= nil)
      if cfgEnding then
        self:RefreshCard(trSlot:Find("BadEnd"), cfgEnding, "BadEnd", tbCards)
        if cfgEnding.Id == nRecent then
          trFocus = trSlot
        end
      end
    end
  end
  for i = nGrid + 1, scroll.content.childCount do
    SetActive(scroll.content, "tog" .. i, false)
  end
  if self._nNextOpen then
    self:UpdateCountdown()
    self._objTimeTimer = self:AddTimer(0, 1, function()
      if CS.ClientManager.Instance.serverTimeStamp >= self._nNextOpen then
        self:RefreshPanel()
      else
        self:UpdateCountdown()
      end
    end, true, true, true)
  end
  CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(scroll.content)
  if bFocus and trFocus then
    local nRange = scroll.content.rect.width - scroll.viewport.rect.width
    if 0 < nRange then
      local nCenter = trFocus.localPosition.x + trFocus.rect.center.x - scroll.content.rect.xMin
      scroll.horizontalNormalizedPosition = math.max(0, math.min(1, (nCenter - scroll.viewport.rect.width / 2) / nRange))
    end
  end
  for nId, card in pairs(tbCards) do
    local rect = card.trButton.rect
    card.nLeft = scroll.content:InverseTransformPoint(card.trButton:TransformPoint(Vector3(rect.xMin, 0, 0))).x
    card.nRight = scroll.content:InverseTransformPoint(card.trButton:TransformPoint(Vector3(rect.xMax, 0, 0))).x
    local prev = tbPreviousCards and tbPreviousCards[nId]
    card.bVisible = not bFocus and prev and prev.bVisible and prev.animator == card.animator and prev.sAnim == card.sAnim and prev.bAvailable == card.bAvailable
  end
  self._tbStoryCards = tbCards
  self:UpdateVisibleCards(false)
end

function XmasSuspectStoryCtrl:AppendVisibleEndings(tbVisible, tbEndings)
  local mapAvailable = {}
  local bShow = false
  for _, cfg in ipairs(tbEndings) do
    local bAvailable = self._objStoryData:IsOpen(cfg.StoryId, self._nActId) and self._objStoryData:IsUnlock(cfg.ConditionId)
    mapAvailable[cfg.Id] = bAvailable
    bShow = bShow or bAvailable
  end
  if bShow then
    table.sort(tbEndings, function(a, b)
      if mapAvailable[a.Id] ~= mapAvailable[b.Id] then
        return mapAvailable[a.Id]
      end
      return a.StoryId < b.StoryId
    end)
    for _, cfg in ipairs(tbEndings) do
      table.insert(tbVisible, cfg)
    end
  end
end

function XmasSuspectStoryCtrl:UpdateCountdown()
  local nSeconds = math.max(0, self._nNextOpen - CS.ClientManager.Instance.serverTimeStamp)
  local tbUnits = {
    {86400, "Day"},
    {3600, "Hour"},
    {60, "Min"},
    {1, "Sec"}
  }
  for _, unit in ipairs(tbUnits) do
    if nSeconds >= unit[1] or unit[1] == 1 then
      local sTime = orderedFormat(ConfigTable.GetUIText("ActivityLevels_Lock_" .. unit[2] .. "_Color_Common"), "08d3d4", math.floor(nSeconds / unit[1]))
      for _, txt in ipairs(self._tbCountdown) do
        NovaAPI.SetTMPText(txt, sTime)
      end
      return
    end
  end
end

function XmasSuspectStoryCtrl:RefreshCard(trCard, cfg, sKind, tbCards)
  local btn = trCard:Find("btnGrid"):GetComponent("UIButton")
  btn.enabled = true
  local trRoot = btn.transform:Find("AnimRoot/RootNode")
  local bOpen, nStart = self._objStoryData:IsOpen(cfg.StoryId, self._nActId)
  local bAvailable = bOpen and self._objStoryData:IsUnlock(cfg.ConditionId)
  local bRead = self._objStoryData:IsStoryReaded(cfg.Id)
  local animator = trRoot.parent:GetComponent("Animator")
  if animator and animator.runtimeAnimatorController and animator.runtimeAnimatorController.name == "XmasSuspectStoryGrid" then
    tbCards[cfg.Id] = {
      animator = animator,
      trButton = btn.transform,
      sAnim = (bRead or bAvailable) and "XmasSuspectStoryGrid_Open" or "XmasSuspectStoryGrid_Close_in",
      bAvailable = bAvailable
    }
  end
  local bTime = not bOpen and nStart + cfg.DayOpen * 86400 == self._nNextOpen
  btn.onClick:RemoveAllListeners()
  btn.onClick:AddListener(function()
    self:OnClickStory(cfg.Id)
  end)
  if sKind == "BadEnd" then
    SetActive(trRoot, "imgBg/imgMask", not bAvailable or not bRead)
    SetActive(trRoot, "imgStar", bAvailable)
    SetText(trRoot, "imgStar/txtIndex", cfg.Index)
    local sTitle = ConfigTable.GetUIText("Story_Unkown_End")
    if bAvailable then
      sTitle = bRead and cfg.Title or ConfigTable.GetUIText("Story_NewEnd_Unlock")
    end
    SetText(trRoot, "txt_BadEnd", sTitle)
    return
  end
  SetActive(trRoot, "goNotOpen", not bOpen)
  SetActive(trRoot, "goLockState", bOpen and not bAvailable)
  SetActive(trRoot, "goComplete", bAvailable and bRead)
  local sType = ConfigTable.GetUIText(cfg.IsBattle and "Story_BattleTitle" or "Story_StoryTitle")
  local sArt = cfg.IconRes
  if not sArt or sArt == "" then
    sArt = string.format("Icon/ActivityStory/ep_event15_bg_%02d", mapStoryArt[cfg.StoryId] or 0)
  end
  local trTime
  if sKind == "Branch" then
    self:SetPngSprite(trRoot:Find("imgStory"):GetComponent("Image"), sArt)
    SetActive(trRoot, "imgStory", bAvailable)
    SetActive(trRoot, "imgNum", bAvailable)
    SetActive(trRoot, "imgTitle", bAvailable)
    SetText(trRoot, "imgNum/txtLevel", cfg.Index)
    SetText(trRoot, "imgTitle/tmpTitle", sType)
    SetActive(trRoot, "imgGroupDone", bAvailable or bTime)
    SetText(trRoot, "imgGroupDone/tmpGroupDone", cfg.Title)
    trTime = trRoot:Find("imgGroupDone/tmpGroupDone")
  else
    local sBg = cfg.IsBattle and "imgBattleBg" or "imgStoryBg"
    local sTitle = cfg.IsBattle and "imgBattleTitle" or "imgStoryTitle"
    self:SetPngSprite(trRoot:Find(sBg .. "/imgStory"):GetComponent("Image"), sArt)
    SetActive(trRoot, "imgBattleBg", cfg.IsBattle and bAvailable)
    SetActive(trRoot, "imgStoryBg", not cfg.IsBattle and bAvailable)
    SetActive(trRoot, "imgBattleTitle", cfg.IsBattle and bAvailable)
    SetActive(trRoot, "imgStoryTitle", not cfg.IsBattle and bAvailable)
    SetText(trRoot, sTitle .. "/txtIndex", sType)
    SetActive(trRoot, "imgNumDb", bAvailable)
    SetText(trRoot, "imgNumDb/txtIndex", cfg.Index)
    SetActive(trRoot, "grpTitle", bAvailable)
    SetText(trRoot, "grpTitle/tmpGroupDone", cfg.Title)
    SetText(trRoot, "goComplete/imgBg/txtComplete", ConfigTable.GetUIText("RoguelikeBuild_Manage_FilterPass"))
    SetActive(trRoot, "imgCheck", bAvailable and bRead)
    SetActive(trRoot, "imgTime", bTime)
    trTime = trRoot:Find("imgTime/txtTime")
  end
  if bTime then
    table.insert(self._tbCountdown, trTime:GetComponent("TMP_Text"))
  end
  local goDot = trRoot:Find("RedDot").gameObject
  local bGroup, nGroup = PlayerData.Activity:IsActivityInActivityGroup(self._nActId)
  if bAvailable and not self._bReview and bGroup then
    RedDotManager.RegisterNode(RedDotDefine.Activity_GroupNew_Avg_Group, {
      nGroup,
      self._nActId,
      cfg.Id
    }, goDot, nil, nil, true)
  else
    goDot:SetActive(false)
  end
end

function XmasSuspectStoryCtrl:FadeIn()
  EventManager.Hit(EventId.SetTransition)
end

function XmasSuspectStoryCtrl:OnClickStory(nStoryId)
  if self._bCantClick then
    return
  end
  local mapStoryCfg = ConfigTable.GetData("ActivityStory", nStoryId)
  if not self._objStoryData:IsOpen(mapStoryCfg.StoryId, self._nActId) then
    return
  end
  local bUnlock, tbResult = self._objStoryData:IsUnlock(mapStoryCfg.ConditionId)
  if not bUnlock then
    local sLockText = self:GetUnlockTip(tbResult)
    if sLockText ~= "" then
      EventManager.Hit(EventId.OpenMessageBox, {
        nType = AllEnum.MessageBox.Alert,
        sContent = sLockText
      })
    end
    return
  end
  self._nSelectedStoryId = nStoryId
  self._bFirstClear = not self._objStoryData:IsStoryReaded(nStoryId)
  self._sAvgId = mapStoryCfg.StoryId
  self._mapNode.ctlAvgRoot.gameObject:SetActive(true)
  self._mapNode.ctlAvgRoot:OpenLevelInfo(self._sAvgId, self._nActId, self._bFirstClear, self._bReview)
  LocalData.SetPlayerLocalData(self._objStoryData:_GetLocalReadKey(self._nActId, nStoryId), true)
  self._objStoryData:RefreshAvgRedDot()
end

function XmasSuspectStoryCtrl:GetUnlockTip(tbResult)
  local sSeparator = "、"
  local tbTips = {}
  for nConditionIndex, tbCondition in ipairs(tbResult or {}) do
    if tbCondition[1] == false then
      local conditionValue = tbCondition[2]
      if nConditionIndex == 1 or nConditionIndex == 2 then
        local tbStoryIds = table.keys(conditionValue)
        table.sort(tbStoryIds)
        local tbTitles = {}
        for _, nStoryId in ipairs(tbStoryIds) do
          local mapStoryCfg = ConfigTable.GetData("ActivityStory", nStoryId)
          if mapStoryCfg and not self._objStoryData:IsStoryReaded(nStoryId) then
            table.insert(tbTitles, mapStoryCfg.Title)
          end
        end
        if 0 < #tbTitles then
          local sFormat = ConfigTable.GetUIText("Story_UnlockPreId")
          table.insert(tbTips, orderedFormat(sFormat, table.concat(tbTitles, sSeparator)))
        end
      elseif nConditionIndex == 3 or nConditionIndex == 4 then
        tbTips = {
          ConfigTable.GetUIText("Story_UnlockClueCondition")
        }
        break
      elseif nConditionIndex == 5 then
        table.insert(tbTips, orderedFormat(ConfigTable.GetUIText("Story_UnlockWorldLv") or "", conditionValue))
      elseif nConditionIndex == 6 then
        local tbAchievementIds = table.keys(conditionValue)
        table.sort(tbAchievementIds)
        local tbAchievements = {}
        for _, nAchievementId in ipairs(tbAchievementIds) do
          if not conditionValue[nAchievementId] then
            local mapAchievementCfg = ConfigTable.GetData("Achievement", nAchievementId)
            if mapAchievementCfg then
              local sTitle = mapAchievementCfg.Title
              if mapAchievementCfg.Desc and mapAchievementCfg.Desc ~= "" then
                sTitle = sTitle .. " (" .. mapAchievementCfg.Desc .. ")"
              end
              table.insert(tbAchievements, sTitle)
            end
          end
        end
        if 0 < #tbAchievements then
          local sFormat = ConfigTable.GetUIText("Story_UnlockAchievement")
          table.insert(tbTips, orderedFormat(sFormat, table.concat(tbAchievements, sSeparator)))
        end
      elseif nConditionIndex == 7 and 0 < conditionValue then
        local mapLevelCfg = ConfigTable.GetData("ActivityLevelsLevel", conditionValue)
        if mapLevelCfg then
          local objLevelData = PlayerData.Activity:GetActivityDataById(mapLevelCfg.ActivityId)
          local bAvailable = objLevelData and objLevelData:GetLevelDayOpen(mapLevelCfg.Type, conditionValue) and objLevelData:GetLevelUnLock(mapLevelCfg.Type, conditionValue)
          if not bAvailable then
            table.insert(tbTips, orderedFormat(ConfigTable.GetUIText("ActivityStory_UnlockActivityLevel"), mapLevelCfg.Name))
          end
        end
      end
    end
  end
  return (table.concat(tbTips, sSeparator):gsub("[\r\n]+", " "))
end

function XmasSuspectStoryCtrl:OnBtn_ClickBack()
  EventManager.Hit(EventId.ClosePanel, PanelId.XmasSuspectStory_20105)
end

function XmasSuspectStoryCtrl:OnBtn_ClickHome()
  PanelManager.Home()
end

function XmasSuspectStoryCtrl:OnBtn_ClickCloseLevelInfoPanel()
  self._mapNode.ctlAvgRoot.gameObject:SetActive(false)
  self._mapNode.goChapterComplete:SetActive(false)
  EventManager.Hit("ActivityStoryReceive_SetVisible", true)
end

function XmasSuspectStoryCtrl:OnEvent_Story_Done(bHasReward)
  self._bCantClick = bHasReward == true
  self:RefreshPanel()
  if not self._bCantClick then
    self:ShowChapterComplete()
  end
end

function XmasSuspectStoryCtrl:OnEvent_SelectMainlineBattle(bConfirm)
  if bConfirm and self._sAvgId then
    EventManager.Hit(EventId.SetTransition, 2, function()
      EventManager.Hit(EventId.OpenPanel, PanelId.RegionBossFormation, AllEnum.RegionBossFormationType.ActivityStory, 0, self._sAvgId, self._nActId, self._bReview)
    end)
  end
end

function XmasSuspectStoryCtrl:OnEvent_Activity_Story_RewardClosed()
  self._bCantClick = false
  self:ShowChapterComplete()
end

function XmasSuspectStoryCtrl:ShowChapterComplete()
  if self._bFirstClear and self._nSelectedStoryId == self._nLastStoryId and self._objStoryData:IsStoryReaded(self._nSelectedStoryId) then
    self._bFirstClear = false
    self._mapNode.goChapterComplete:SetActive(true)
    EventManager.Hit("ActivityStoryReceive_SetVisible", false)
  end
end

function XmasSuspectStoryCtrl:OnBtn_ClickCloseComplete()
  self._mapNode.goChapterComplete:SetActive(false)
  EventManager.Hit("ActivityStoryReceive_SetVisible", true)
end

return XmasSuspectStoryCtrl
