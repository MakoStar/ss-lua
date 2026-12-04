local InfinityTowerLevel = class("InfinityTowerLevel")
local mapEventConfig = {
  LoadLevelRefresh = "OnEvent_LoadLevelRefresh",
  InfinityTowerEnd = "OnEvent_InfinityTowerEnd",
  AdventureModuleEnter = "OnEvent_AdventureModuleEnter",
  BattlePause = "OnEvnet_Pause",
  [EventId.AbandonBattle] = "OnEvent_AbandonBattle",
  Infinity_Tower_RunTime = "OnEvent_InfinityTowerRunTime",
  ADVENTURE_LEVEL_UNLOAD_COMPLETE = "OnEvent_UnloadComplete",
  Infinity_Season_KillType = "OnEvent_InfinitySeasonKillType",
  Infinity_Season_Damage = "OnEvent_InfinitySeasonDamage"
}

function InfinityTowerLevel:Init(parent, floorId, nBuildId, againOrNextLv, isContinue)
  self.isSeasonLevel = false
  self.parent = parent
  self.floorId = floorId
  self.lvRunTime = 0
  local floorData = ConfigTable.GetData("InfinityTowerFloor", floorId)
  if floorData.FloorTyoe == GameEnum.InfinityTowerFloorType.Season then
    self.isSeasonLevel = true
    self:InitSeasonData()
  end
  
  local function GetBuildCallback(mapBuildData)
    self.mapBuildData = mapBuildData
    self.tbCharId = {}
    self.tbCharTrialId = {}
    for _, mapChar in ipairs(self.mapBuildData.tbChar) do
      table.insert(self.tbCharId, mapChar.nTid)
      self.tbCharTrialId[mapChar.nTid] = mapChar.nTrialId
    end
    self.tbDiscId = {}
    for _, nDiscId in ipairs(self.mapBuildData.tbDisc) do
      if 0 < nDiscId then
        table.insert(self.tbDiscId, nDiscId)
      end
    end
    self.mapActorInfo = {}
    for idx, nTid in ipairs(self.tbCharId) do
      local stActorInfo = self:CalCharFixedEffect(nTid, idx == 1, self.tbDiscId)
      self.mapActorInfo[nTid] = stActorInfo
    end
    self.parent:CacheBuildCharTid(self.tbCharId)
    PlayerData.nCurGameType = AllEnum.WorldMapNodeType.InfinityTower
    CS.AdventureModuleHelper.EnterInfinityTowerFloor(self.floorId, self.tbCharId, isContinue)
    if againOrNextLv == 0 then
      NovaAPI.EnterModule("AdventureModuleScene", true, 17)
    else
      self:OnEvent_AdventureModuleEnter()
    end
    EventManager.Hit("Infinity_Refresh_Msg")
  end
  
  PlayerData.Build:GetBuildDetailData(GetBuildCallback, nBuildId)
end

function InfinityTowerLevel:CalCharFixedEffect(nCharId, bMainChar, tbDiscId)
  local stActorInfo = CS.Lua2CSharpInfo_CharAttribute()
  PlayerData.Build:CalBuildCharacterAttrBattle(self.mapBuildData.nBuildId, nCharId, self.tbCharTrialId and self.tbCharTrialId[nCharId], stActorInfo, bMainChar, tbDiscId)
  return stActorInfo
end

function InfinityTowerLevel:BindEvent()
  if type(mapEventConfig) ~= "table" then
    return
  end
  for nEventId, sCallbackName in pairs(mapEventConfig) do
    local callback = self[sCallbackName]
    if type(callback) == "function" then
      EventManager.Add(nEventId, self, callback)
    end
  end
end

function InfinityTowerLevel:UnBindEvent()
  if type(mapEventConfig) ~= "table" then
    return
  end
  for nEventId, sCallbackName in pairs(mapEventConfig) do
    local callback = self[sCallbackName]
    if type(callback) == "function" then
      EventManager.Remove(nEventId, self, callback)
    end
  end
end

function InfinityTowerLevel:OnEvent_InfinityTowerEnd(state)
  if self.isSeasonLevel == false then
    if state == 1 then
      self.parent:ITSettleReq(2, self.lvRunTime, self.tbCharId)
    elseif state == 2 then
      self.parent:ITSettleReq(1, self.lvRunTime, self.tbCharId)
    elseif state == 3 then
      self.parent:ITSettleReq(3, self.lvRunTime, self.tbCharId)
    end
  else
    self.parent:SeasonLevelSettleReq(self.lvRunTime, self.scoreMultiplier, state == 2)
  end
  EventManager.Hit("Infinity_Hide_Time")
  EventManager.Hit("ResetBossHUD")
end

function InfinityTowerLevel:OnEvent_AdventureModuleEnter()
  PlayerData.Achievement:SetSpecialBattleAchievement(GameEnum.levelType.InfinityTower)
  if self.isSeasonLevel == false then
    EventManager.Hit(EventId.OpenPanel, PanelId.InfinityTowerBattlePanel, self.tbCharId)
  else
    EventManager.Hit(EventId.OpenPanel, PanelId.InfinityTowerSeasonBattlePanel, self.tbCharId)
  end
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    EventManager.Hit(EventId.OpenPanel, PanelId.Hud)
  end
  
  cs_coroutine.start(wait)
  self:SetPersonalPerk()
  self:SetDiscInfo()
  for idx, nCharId in ipairs(self.tbCharId) do
    local stActorInfo = self:CalCharFixedEffect(nCharId, idx == 1, self.tbDiscId)
    safe_call_cs_func(CS.AdventureModuleHelper.SetActorAttribute, nCharId, stActorInfo)
  end
end

function InfinityTowerLevel:SetPersonalPerk()
  if self.mapBuildData ~= nil then
    for nCharId, tbPerk in pairs(self.mapBuildData.tbPotentials) do
      local mapAddLevel = PlayerData.Build:GetBuildEnhancedPotential(self.mapBuildData.nBuildId, nCharId, self.tbCharTrialId and self.tbCharTrialId[nCharId])
      local tbPerkInfo = {}
      for _, mapPerkInfo in ipairs(tbPerk) do
        local nAddLv = mapAddLevel[mapPerkInfo.nPotentialId] or 0
        local stPerkInfo = CS.Lua2CSharpInfo_TPPerkInfo()
        stPerkInfo.perkId = mapPerkInfo.nPotentialId
        stPerkInfo.nCount = mapPerkInfo.nLevel + nAddLv
        table.insert(tbPerkInfo, stPerkInfo)
      end
      safe_call_cs_func(CS.AdventureModuleHelper.ChangePersonalPerkIds, tbPerkInfo, nCharId)
    end
  end
end

function InfinityTowerLevel:SetDiscInfo()
  local tbDiscInfo = {}
  for k, nDiscId in ipairs(self.mapBuildData.tbDisc) do
    if k <= 3 then
      local discInfo = PlayerData.Build:GetBuildDiscInfoInBuild(self.mapBuildData.nBuildId, nDiscId, self.mapBuildData.tbSecondarySkill)
      table.insert(tbDiscInfo, discInfo)
    end
  end
  safe_call_cs_func(CS.AdventureModuleHelper.SetDiscInfo, tbDiscInfo)
end

function InfinityTowerLevel:OnEvent_LoadLevelRefresh()
  EventManager.Hit("MainBattleMenuBtnPauseActive", true)
  local mapAllEft, mapDiscEft, mapNoteEffect, tbNoteInfo = PlayerData.Build:GetBuildAllEft(self.mapBuildData.nBuildId)
  safe_call_cs_func(CS.AdventureModuleHelper.SetNoteInfo, tbNoteInfo)
  self.mapEftData = UTILS.AddBuildEffect(mapAllEft, mapDiscEft, mapNoteEffect)
  local floorData = ConfigTable.GetData("InfinityTowerFloor", self.floorId)
  local tabAffix = floorData.AffixId
  local tabAddAffixBuff = PlayerData.InfinityTower:GetFloorAffixBuff(self.tbCharId, tabAffix)
  safe_call_cs_func(CS.AdventureModuleHelper.InfinityTowerFloorEffects, tabAddAffixBuff)
  if self.isSeasonLevel and self.tabSeasonScorePhase[1] ~= nil then
    local tabAffixSeason = self.tabSeasonScorePhase[1].AffixId
    local tabAddAffixSeasonBuff = PlayerData.InfinityTower:GetFloorAffixBuff(self.tbCharId, tabAffixSeason)
    safe_call_cs_func(CS.AdventureModuleHelper.InfinityTowerFloorEffects, tabAddAffixSeasonBuff)
  end
end

function InfinityTowerLevel:OnEvent_UnloadComplete()
  self.parent:EnterInfinityTowerAgainNext()
end

function InfinityTowerLevel:OnEvnet_Pause()
  EventManager.Hit("show_Infinity_Pause", self.lvRunTime, self.tbCharId, self.tbCharTrialId)
end

function InfinityTowerLevel:OnEvent_AbandonBattle()
  self:OnEvent_InfinityTowerEnd(3)
end

function InfinityTowerLevel:OnEvent_InfinityTowerRunTime(rTime)
  self.lvRunTime = rTime
  if self.isSeasonLevel then
    self:HandleSeasonScorePhase(rTime)
  end
end

function InfinityTowerLevel:InitSeasonData()
  self.scoreMultiplier = 0
  self.tabSeasonScorePhase = {}
  self.tabSeasonScoreSwitch = {}
  self.killNormalScore = 0
  self.killEliteScore = 0
  self.killBossScore = 0
  local lvId = self.parent.currentLevel
  local seasonStageData = ConfigTable.GetData("InfinityTowerSeasonStage", lvId)
  local seasonFloorId = seasonStageData.SeasonFloorId
  self.seasonFloorData = nil
  
  local function foreach_Base(baseData)
    if baseData.GroupId == seasonFloorId and baseData.FloorId == self.floorId then
      self.seasonFloorData = baseData
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonFloor, foreach_Base)
  if self.seasonFloorData == nil then
    printError("InfinityTowerSeasonFloor 数据不存在 seasonFloorId == " .. seasonFloorId .. "  floorId === " .. self.floorId)
    return
  end
  if self.seasonFloorData ~= nil then
    self.killNormalScore = self.seasonFloorData.NormalScore
    self.killEliteScore = self.seasonFloorData.EliteScore
    self.killBossScore = self.seasonFloorData.BossScore
    local phaseGroupId = self.seasonFloorData.ScorePhaseGroupId
    local getSwitchGroup = self.seasonFloorData.ScoreGetSwitchGroup
    
    local function foreach_BasePhase(baseData)
      if baseData.GroupId == phaseGroupId then
        self.tabSeasonScorePhase[baseData.PhaseOrder] = baseData
      end
    end
    
    ForEachTableLine(DataTable.InfinityTowerSeasonScorePhase, foreach_BasePhase)
    
    local function foreach_BaseSwitch(baseData)
      if baseData.GroupId == getSwitchGroup then
        self.tabSeasonScoreSwitch[baseData.MonsterID] = baseData.SwitchRate
      end
    end
    
    ForEachTableLine(DataTable.infinityTowerSeasonScoreSwitch, foreach_BaseSwitch)
  end
  self:HandleSeasonScorePhase(0)
end

function InfinityTowerLevel:OnEvent_InfinitySeasonKillType(killType)
  local tmpScore = 0
  if killType == GameEnum.monsterEpicType.NORMAL then
    tmpScore = self.killNormalScore * self.scoreMultiplier
  elseif killType == GameEnum.monsterEpicType.ELITE then
    tmpScore = self.killEliteScore * self.scoreMultiplier
  elseif killType == GameEnum.monsterEpicType.LORD then
    tmpScore = self.killBossScore * self.scoreMultiplier
  end
  PlayerData.InfinityTower:SetDamageAndKillToScore(tmpScore, true)
end

function InfinityTowerLevel:OnEvent_InfinitySeasonDamage(dataID, val)
  if self.tabSeasonScoreSwitch[dataID] ~= nil then
    local tmpScore = val / self.tabSeasonScoreSwitch[dataID] * self.scoreMultiplier
    PlayerData.InfinityTower:SetDamageAndKillToScore(tmpScore, false)
  else
    printError("怪物id=== " .. dataID .. "  在infinityTowerSeasonScoreSwitch找不到")
  end
end

function InfinityTowerLevel:HandleSeasonScorePhase(time)
  for i = 1, #self.tabSeasonScorePhase do
    if self.tabSeasonScorePhase[i].TimeStart == time then
      local isLastOrder = true
      local nTotalTime = 10
      if self.scoreMultiplier ~= 1 and self.tabSeasonScorePhase[i + 1] ~= nil then
        isLastOrder = false
        nTotalTime = self.tabSeasonScorePhase[i + 1].TimeStart - self.tabSeasonScorePhase[i].TimeStart
      end
      self.scoreMultiplier = self.tabSeasonScorePhase[i].ScoreMultiplier
      self.parent:SetSeasonMultiplier(self.scoreMultiplier, nTotalTime, i, isLastOrder, self.tabSeasonScorePhase[i].TimeScoreMultiplier)
      if i ~= 1 then
        local tabAffix = self.tabSeasonScorePhase[i].AffixId
        local tabAddAffixBuff = PlayerData.InfinityTower:GetFloorAffixBuff(self.tbCharId, tabAffix)
        safe_call_cs_func(CS.AdventureModuleHelper.InfinityTowerFloorEffects, tabAddAffixBuff)
      end
      if self.tabSeasonScorePhase[i].LevelMessage ~= "" then
        NovaAPI.DispatchEventWithData("InfinitySeason_LevelMessage", nil, {
          self.tabSeasonScorePhase[i].LevelMessage
        })
      end
      break
    end
  end
end

return InfinityTowerLevel
