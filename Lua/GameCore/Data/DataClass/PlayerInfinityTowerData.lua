local PlayerInfinityTowerData = class("PlayerInfinityTowerData")
local LocalData = require("GameCore.Data.LocalData")
local newDayTime = UTILS.GetDayRefreshTimeOffset()

function PlayerInfinityTowerData:Init()
  self.selBuildId = {}
  self.againOrNextLv = 0
  self.itDifficultyData = {}
  self:HandleITDifficultyData()
  self:HandleMsgData()
  self.InfinityTowerRewardsTab = {}
  self.isGetITInfo = false
  self.BountyLevel = 0
  self.tabPlotsIds = {}
  self.tabUnLockPlotsIds = {}
  self.UnLockTower = {}
  self.NextLevelId = 0
  self.cacheCharTid = nil
  EventManager.Add(EventId.IsNewDay, self, self.OnEvent_NewDay)
  self.isAutoNextLv = false
  self.TwinNpcId = 173174
  self.TabVoiceNpc = {}
end

function PlayerInfinityTowerData:UnInit()
  EventManager.Remove(EventId.IsNewDay, self, self.OnEvent_NewDay)
end

function PlayerInfinityTowerData:OnEvent_NewDay()
  self:UpdateBountyRewardState(self.BountyLevel)
end

function PlayerInfinityTowerData:HandleITDifficultyData()
  local itLevelData = {}
  local itTowrtDiffFloorCount = {}
  local itTowrtDiffFirstFloor = {}
  local itTowrtDiffEndFloor = {}
  
  local function foreach_Base(baseData)
    if itLevelData[baseData.DifficultyId] == nil then
      itLevelData[baseData.DifficultyId] = {}
    end
    if itTowrtDiffFloorCount[baseData.DifficultyId] == nil then
      itTowrtDiffFloorCount[baseData.DifficultyId] = 0
      itTowrtDiffFirstFloor[baseData.DifficultyId] = 9999
      itTowrtDiffEndFloor[baseData.DifficultyId] = 0
    end
    if baseData.Floor < itTowrtDiffFirstFloor[baseData.DifficultyId] then
      itTowrtDiffFirstFloor[baseData.DifficultyId] = baseData.Floor
    end
    if baseData.Floor > itTowrtDiffEndFloor[baseData.DifficultyId] then
      itTowrtDiffEndFloor[baseData.DifficultyId] = baseData.Floor
    end
    itTowrtDiffFloorCount[baseData.DifficultyId] = itTowrtDiffFloorCount[baseData.DifficultyId] + 1
    itLevelData[baseData.DifficultyId][baseData.Floor] = baseData
  end
  
  ForEachTableLine(DataTable.InfinityTowerLevel, foreach_Base)
  
  local function foreach_Base(baseData)
    if self.itDifficultyData[baseData.TowerId] == nil then
      self.itDifficultyData[baseData.TowerId] = {}
      self.itDifficultyData[baseData.TowerId].LastLvId = 0
      self.itDifficultyData[baseData.TowerId].ChallengeIds = {}
      self.itDifficultyData[baseData.TowerId].Diff = {}
      self.itDifficultyData[baseData.TowerId].totalLevleCount = 0
    end
    local tab = {
      diff = baseData,
      level = itLevelData[baseData.Id],
      diffLevelCount = itTowrtDiffFloorCount[baseData.Id] or 0,
      firstFloor = itTowrtDiffFirstFloor[baseData.Id] or 0,
      endFloor = itTowrtDiffEndFloor[baseData.Id] or 0
    }
    self.itDifficultyData[baseData.TowerId].Diff[baseData.Sort] = tab
    self.itDifficultyData[baseData.TowerId].totalLevleCount = self.itDifficultyData[baseData.TowerId].totalLevleCount + tab.diffLevelCount
  end
  
  ForEachTableLine(DataTable.InfinityTowerDifficulty, foreach_Base)
end

function PlayerInfinityTowerData:InfinityTowerRewardsStateNotify(mapMsgData)
  local rewardLv = mapMsgData.Value
  self:UpdateBountyRewardState(rewardLv)
end

function PlayerInfinityTowerData:UpdateBountyRewardState(lv)
  local function foreach_Base(baseData)
    if baseData.Level == lv and baseData.RewardDropId ~= 0 then
      self:UpdateInfinityDaily(true)
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerBountyLevel, foreach_Base)
end

function PlayerInfinityTowerData:UpdateInfinityDaily(isHave)
  self.isHaveDailyReward = isHave
  local worldClass = PlayerData.Base:GetWorldClass()
  local openClass = ConfigTable.GetData("OpenFunc", GameEnum.OpenFuncType.InfinityTower).NeedWorldClass
  if worldClass >= openClass then
  end
end

function PlayerInfinityTowerData:GetITInfoReq(callback)
  if not PlayerData.Base:CheckFunctionUnlock(GameEnum.OpenFuncType.InfinityTower) then
    return
  end
  if self.isGetITInfo then
    if callback ~= nil then
      callback()
    end
    return
  end
  
  local function msgCallback(_, mapMsgData)
    self:CacheInfinityData(mapMsgData)
    
    local function msgCallback_season(_, mapMsgData)
      self:CacheInfinitySeasonData(mapMsgData)
      if callback ~= nil then
        callback()
      end
    end
    
    if self:CheckTowerUnLock(8, ConfigTable.GetConfigNumber("InfinityTowerSeasonPrevLevelId")) then
      HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_season_info_req, {}, nil, msgCallback_season)
    end
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_info_req, {}, nil, msgCallback)
end

function PlayerInfinityTowerData:CacheInfinityData(mapMsgData)
  self.BountyLevel = 0
  for i, v in pairs(mapMsgData.PlotsIds) do
    self.tabPlotsIds[v] = true
  end
  for i, v in pairs(mapMsgData.Infos) do
    self.itDifficultyData[v.Id].LastLvId = v.LevelId
    for i1, v1 in pairs(v.ChallengeIds) do
      table.insert(self.itDifficultyData[v.Id].ChallengeIds, v1)
    end
  end
  if not self.isGetITInfo then
    EventManager.Hit("Get_InfinityTower_InfoReq")
  end
  self.isGetITInfo = true
  self:HandPlotMsg()
end

function PlayerInfinityTowerData:EnterITApplyReq(nLevelId, nBuildId, nTowerId, nFloorOrder, nSeason, isTip)
  self.nTowerId = nTowerId
  self.nFloorOrder = nFloorOrder
  self.nSeason = nSeason
  if self.nPrevBuildId ~= nBuildId then
    self:ClearCharDamageData()
  end
  self.nPrevBuildId = nBuildId
  if isTip then
    local TipsTime = LocalData.GetPlayerLocalData("IntinityT_Tips_Time")
    local _tipDay = 0
    if TipsTime ~= nil then
      _tipDay = tonumber(TipsTime)
    end
    local curTimeStamp = CS.ClientManager.Instance.serverTimeStampWithTimeZone
    local fixedTimeStamp = curTimeStamp - newDayTime * 3600
    local nYear = tonumber(os.date("!%Y", fixedTimeStamp))
    local nMonth = tonumber(os.date("!%m", fixedTimeStamp))
    local nDay = tonumber(os.date("!%d", fixedTimeStamp))
    local nowD = nYear * 366 + nMonth * 31 + nDay
    if nowD == _tipDay then
      self:SendEnterITApplyReq(nLevelId, nBuildId, false)
    else
      local function GetBuildCallback(mapBuildData)
        local tmpLevelData
        
        if self.nTowerId ~= 8 then
          tmpLevelData = ConfigTable.GetData("InfinityTowerLevel", nLevelId)
        else
          tmpLevelData = ConfigTable.GetData("InfinityTowerSeasonStage", nLevelId)
        end
        local recLv = tmpLevelData.RecommendLv
        local recRank = tmpLevelData.RecommendBuildRank
        local charTid = mapBuildData.tbChar[1].nTid
        local charData = PlayerData.Char:GetCharDataByTid(charTid)
        if charData ~= nil then
          if recLv <= charData.nLevel and recRank <= PlayerData.Build:CalBuildRank(mapBuildData.nScore).Id then
            self:SendEnterITApplyReq(nLevelId, nBuildId, false)
          else
            local isSelectAgain = false
            
            local function confirmCallback()
              if isSelectAgain then
                local _curTimeStamp = CS.ClientManager.Instance.serverTimeStampWithTimeZone
                local _fixedTimeStamp = _curTimeStamp - newDayTime * 3600
                local _nYear = tonumber(os.date("!%Y", _fixedTimeStamp))
                local _nMonth = tonumber(os.date("!%m", _fixedTimeStamp))
                local _nDay = tonumber(os.date("!%d", _fixedTimeStamp))
                local _nowD = _nYear * 366 + _nMonth * 31 + _nDay
                LocalData.SetPlayerLocalData("IntinityT_Tips_Time", tostring(_nowD))
              end
              self:SendEnterITApplyReq(nLevelId, nBuildId, false)
            end
            
            local function againCallback(isSelect)
              isSelectAgain = isSelect
            end
            
            local msg = {
              nType = AllEnum.MessageBox.Confirm,
              sContent = ConfigTable.GetUIText("InfinityTower_Recommend_Tips"),
              callbackConfirm = confirmCallback,
              callbackAgain = againCallback,
              bBlur = false
            }
            EventManager.Hit(EventId.OpenMessageBox, msg)
          end
        else
          self:SendEnterITApplyReq(nLevelId, nBuildId, false)
        end
      end
      
      PlayerData.Build:GetBuildDetailData(GetBuildCallback, nBuildId)
    end
  else
    self:SendEnterITApplyReq(nLevelId, nBuildId, false)
  end
end

function PlayerInfinityTowerData:SendEnterITApplyReq(nLevelId, nBuildId, isAgainNext)
  self._EntryTime = CS.ClientManager.Instance.serverTimeStampWithTimeZone
  self._Build_id = nBuildId
  self._Level_id = nLevelId
  local mapBuildData = PlayerData.Build:GetBuildData(nBuildId)
  local bTrial = mapBuildData.nBuildSource == AllEnum.BuildSource.Trial or mapBuildData.nBuildSource == AllEnum.BuildSource.LimitedTrial
  local nBuildType = bTrial and 2 or 1
  local msg = {
    LevelId = nLevelId,
    Build = {Type = nBuildType, BuildId = nBuildId}
  }
  
  local function msgCallback()
    if isAgainNext then
      EventManager.Hit("Infinity_Tower_AgainOrNext")
      CS.AdventureModuleHelper.LevelStateChanged(false)
    else
      self:EnterInfinityTower(nLevelId, nBuildId, false)
    end
  end
  
  if self.nTowerId ~= 8 then
    HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_apply_req, msg, nil, msgCallback)
  else
    self.currentLevel = nLevelId
    self.SeasonLevelFloorId = nil
    
    local function foreach_Base(baseData)
      if baseData.GroupId == nLevelId and baseData.FloorOrder == self.nFloorOrder then
        self.SeasonLevelFloorId = baseData.Id
      end
    end
    
    ForEachTableLine(DataTable.InfinityTowerSeasonFloor, foreach_Base)
    if self.SeasonLevelFloorId == nil then
      printError("InfinityTowerSeasonFloor 数据不存在 StageId == " .. tostring(nLevelId) .. "  FloorOrder == " .. tostring(self.nFloorOrder))
      return
    end
    local msgSeason = {
      SeasonId = self.nSeason,
      StageId = nLevelId,
      LevelId = self.SeasonLevelFloorId,
      UseBuild = {Type = nBuildType, BuildId = nBuildId}
    }
    HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_season_level_apply_req, msgSeason, nil, msgCallback)
  end
end

function PlayerInfinityTowerData:EnterInfinityTowerAgainNext()
  if self.againOrNextLv ~= 0 then
    local build = self.selBuildId[self.nTowerId] or 0
    self:EnterInfinityTower(self.againOrNextLv, build, true)
  end
end

function PlayerInfinityTowerData:RefreshCharDamageData(tbCharId)
  self.tbCharDamage = {}
  local tbCurrDamage = {}
  for i = 1, #tbCharId do
    local damage = CS.AdventureModuleHelper.GetCharacterDamage(tbCharId[i], true)
    local actorInfo = {}
    actorInfo.nCharId = tbCharId[i]
    actorInfo.nDamage = damage
    actorInfo.nSkinId = PlayerData.Build:GetBattleCharSkinId(tbCharId[i])
    table.insert(self.tbCharDamage, actorInfo)
  end
  CS.AdventureModuleHelper.ClearCharacterDamageRecord(true)
end

function PlayerInfinityTowerData:ClearCharDamageData()
  self.tbPrevDamage = nil
  self.tbCharDamage = nil
end

function PlayerInfinityTowerData:ITSettleReq(val, time, tbCharId)
  local msg = {}
  msg.Value = val
  msg.Events = {
    List = PlayerData.Achievement:GetBattleAchievement(GameEnum.levelType.InfinityTower, val == 1)
  }
  self:RefreshCharDamageData(tbCharId)
  
  local function msgCallback(_, mapMsgData)
    local lvData = ConfigTable.GetData("InfinityTowerLevel", self.currentLevel)
    local _diff = lvData.DifficultyId
    local diffData = ConfigTable.GetData("InfinityTowerDifficulty", _diff)
    local _towerId = diffData.TowerId
    self:SetSelectLvSortId(diffData.Sort)
    if val == 1 then
      local lastLvId = self.itDifficultyData[_towerId].LastLvId
      if lastLvId ~= 0 then
        local lastlvData = ConfigTable.GetData("InfinityTowerLevel", lastLvId)
        local _lastdiff = lastlvData.DifficultyId
        if _lastdiff == _diff then
          if lastlvData.Floor < lvData.Floor then
            if lvData.LevelType ~= GameEnum.InfinityTowerLevelType.Challenge then
              self.itDifficultyData[_towerId].LastLvId = self.currentLevel
            else
              table.insert(self.itDifficultyData[_towerId].ChallengeIds, self.currentLevel)
            end
          end
        elseif _diff > _lastdiff then
          if lvData.LevelType ~= GameEnum.InfinityTowerLevelType.Challenge then
            self.itDifficultyData[_towerId].LastLvId = self.currentLevel
          else
            table.insert(self.itDifficultyData[_towerId].ChallengeIds, self.currentLevel)
          end
        end
      elseif lvData.LevelType ~= GameEnum.InfinityTowerLevelType.Challenge then
        self.itDifficultyData[_towerId].LastLvId = self.currentLevel
      else
        table.insert(self.itDifficultyData[_towerId].ChallengeIds, self.currentLevel)
      end
      self.NextLevelId = mapMsgData.NextLevelId
      self.LastBountyLevel = self.BountyLevel
      self.BountyLevel = 0
      local tabItem = {}
      for k, v in pairs(mapMsgData.Show) do
        table.insert(tabItem, {
          Tid = v.Tid,
          Qty = v.Qty,
          rewardType = AllEnum.RewardType.First
        })
      end
      local tmpPlotId = self:CheckLevelSetPlot()
      EventManager.Hit("Infinity_Tower_SettleSuccess", true, time, tabItem, mapMsgData.Change, tmpPlotId, self.tbCharDamage)
      self:SetBreakoutMsgData(self.currentLevel)
      self.isLevelClear = true
    elseif val == 2 then
      EventManager.Hit("Infinity_Tower_SettleSuccess", false, time, nil, nil, nil, self.tbCharDamage)
      self.isLevelClear = false
    elseif val == 3 then
      EventManager.Hit("Infinity_Tower_SettleSuccess", false, time, nil, nil, nil, self.tbCharDamage)
      self.isLevelClear = false
    end
    self._EndTime = CS.ClientManager.Instance.serverTimeStampWithTimeZone
    local tabUpLevel = {}
    local tmpAuto = self:GetAutoNextLv() and "1" or "2"
    table.insert(tabUpLevel, {
      "role_id",
      tostring(PlayerData.Base._nPlayerId)
    })
    table.insert(tabUpLevel, {"is_auto", tmpAuto})
    table.insert(tabUpLevel, {
      "game_cost_time",
      tostring(time)
    })
    table.insert(tabUpLevel, {
      "real_cost_time",
      tostring(self._EndTime - self._EntryTime)
    })
    table.insert(tabUpLevel, {
      "build_id",
      tostring(self._Build_id)
    })
    table.insert(tabUpLevel, {
      "battle_id",
      tostring(self._Level_id)
    })
    table.insert(tabUpLevel, {
      "battle_result",
      tostring(val)
    })
    NovaAPI.UserEventUpload("infinity_tower_battle", tabUpLevel)
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_settle_req, msg, nil, msgCallback)
end

function PlayerInfinityTowerData:ITDailyRewardReq()
  local function msgCallback(_, mapMsgData)
    local tabItem = {}
    
    for k, v in pairs(mapMsgData.Show) do
      table.insert(tabItem, {
        Tid = v.Tid,
        Qty = v.Qty
      })
    end
    UTILS.OpenReceiveByDisplayItem(tabItem, mapMsgData.Change)
    self:UpdateInfinityDaily(false)
    EventManager.Hit("InfinityTower_DailyCallback")
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_daily_reward_receive_req, {}, nil, msgCallback)
end

function PlayerInfinityTowerData:ITPlotRewardReq(plotId)
  local msg = {}
  msg.Value = plotId
  
  local function msgCallback(_, mapMsgData)
    local tabItem = {}
    for k, v in pairs(mapMsgData.Show) do
      table.insert(tabItem, {
        Tid = v.Tid,
        Qty = v.Qty,
        rewardType = AllEnum.RewardType.First
      })
    end
    UTILS.OpenReceiveByDisplayItem(tabItem, mapMsgData.Change)
    self.tabPlotsIds[plotId] = true
    local isHave = false
    for i, v in pairs(self.tabUnLockPlotsIds) do
      if self.tabPlotsIds[i] == nil then
        isHave = true
        break
      end
    end
    RedDotManager.SetValid(RedDotDefine.Map_InfinityTowerPlot, nil, isHave)
    EventManager.Hit("Refresh_Infinity_PlotList")
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_plot_reward_receive_req, msg, nil, msgCallback)
end

function PlayerInfinityTowerData:EnterInfinityTower(lvId, buildId, isContinue)
  self.isContinue = isContinue
  self.currentLevel = lvId
  self.levelTotalScore = 0
  self.levelKillScore = 0
  self.levelDamageScore = 0
  self.LevelTimeScore = 0
  local lvData
  if self.nTowerId ~= 8 then
    lvData = ConfigTable.GetData("InfinityTowerLevel", lvId)
  else
    lvData = ConfigTable.GetData("InfinityTowerSeasonStage", lvId)
  end
  if lvData == nil then
    printError("无尽塔floorData 为空,lvData id === " .. lvId .. "   self.nTowerId ==" .. self.nTowerId)
    return
  end
  local floorData
  if self.nTowerId ~= 8 then
    floorData = ConfigTable.GetData("InfinityTowerFloor", lvData.FloorId)
    self.TowerFloorId = lvData.FloorId
  else
    floorData = ConfigTable.GetData("InfinityTowerSeasonFloor", self.SeasonLevelFloorId)
    if floorData == nil then
      printError("无尽塔赛季 floorData 为空, SeasonLevelFloorId === " .. tostring(self.SeasonLevelFloorId))
      return
    end
    self.TowerFloorId = floorData.FloorId
  end
  if floorData == nil then
    printError("无尽塔floorData 为空,floor id === " .. lvData.FloorId)
    return
  end
  if self.curLevel == nil then
    local luaClass = require("Game.Adventure.InfinityTower.InfinityTowerLevel")
    if luaClass == nil then
      return
    end
    self.curLevel = luaClass
  end
  local _towerId = self.nTowerId
  LocalData.SetPlayerLocalData("IntinityT_Select_Build_" .. _towerId, buildId)
  self.selBuildId[_towerId] = buildId
  if type(self.curLevel.BindEvent) == "function" and self.againOrNextLv == 0 then
    self.curLevel:BindEvent()
  end
  if type(self.curLevel.Init) == "function" then
    self.curLevel:Init(self, self.TowerFloorId, buildId, self.againOrNextLv, isContinue)
  end
  self.againOrNextLv = 0
  self.NextLevelId = 0
end

function PlayerInfinityTowerData:CacheBuildCharTid(tab)
  self.cacheCharTid = tab
end

function PlayerInfinityTowerData:EnterInfinityTowerEditor(floorId, tbChar, tbDisc, tbNote, levelId)
  self.currentLevel = levelId
  self.TowerFloorId = floorId
  self.levelTotalScore = 0
  self.levelKillScore = 0
  self.levelDamageScore = 0
  self.LevelTimeScore = 0
  local floorData = ConfigTable.GetData("InfinityTowerFloor", floorId)
  if floorData == nil then
    printError("无尽塔floorData 为空,floor id === " .. floorId)
    return
  end
  if floorData.FloorTyoe == GameEnum.InfinityTowerFloorType.Season then
    self.nTowerId = 8
    self.SeasonLevelFloorId = 1
    
    local function foreach_Base(baseData)
      if baseData.GroupId == self.currentLevel and baseData.FloorId == self.TowerFloorId then
        self.SeasonLevelFloorId = baseData.Id
      end
    end
    
    ForEachTableLine(DataTable.InfinityTowerSeasonFloor, foreach_Base)
  end
  local luaClass = require("Game.Editor.InfinityTower.InfinityTowerEditor")
  if luaClass == nil then
    return
  end
  self.curLevel = luaClass
  if type(self.curLevel.BindEvent) == "function" then
    self.curLevel:BindEvent()
  end
  if type(self.curLevel.Init) == "function" then
    self.curLevel:Init(self, floorId, tbChar, tbDisc, tbNote)
  end
end

function PlayerInfinityTowerData:GetFloorAffixBuff(tbCharId, tabAffix)
  local tabBuff = {}
  if 0 < #tabAffix then
    for i = 1, #tabAffix do
      local itAffixData = ConfigTable.GetData("InfinityTowerAffix", tabAffix[i])
      if itAffixData.TriggerCondition == 1 then
        local param = decodeJson(itAffixData.TriggerParam)
        local paramEET = param[1]
        local paramCount = param[2] or 0
        local tmpCount = 0
        for i, v in pairs(tbCharId) do
          local tmpCharacter = ConfigTable.GetData_Character(v)
          if tmpCharacter and tmpCharacter.EET == paramEET then
            tmpCount = tmpCount + 1
          end
        end
        if paramCount <= tmpCount then
          for i, v in pairs(itAffixData.AddCamp) do
            table.insert(tabBuff, v)
          end
        end
      elseif itAffixData.TriggerCondition == 2 then
      elseif itAffixData.TriggerCondition == 0 then
        for i, v in pairs(itAffixData.AddCamp) do
          table.insert(tabBuff, v)
        end
      end
    end
  end
  return tabBuff
end

function PlayerInfinityTowerData:LevelEnd()
  if nil ~= self.curLevel and type(self.curLevel.UnBindEvent) == "function" then
    self.curLevel:UnBindEvent()
  end
  self.curLevel = nil
  self.againOrNextLv = 0
  self:ClearCharDamageData()
  self.nPrevBuildId = nil
end

function PlayerInfinityTowerData:GetCurrentLv()
  return self.currentLevel
end

function PlayerInfinityTowerData:GetIsSeasonLevel()
  return self.nTowerId and self.nTowerId == 8
end

function PlayerInfinityTowerData:CheckOpenDay(index)
  local mapData = ConfigTable.GetData("InfinityTower", index)
  if mapData == nil then
    return false
  end
  if #mapData.OpenDay == 0 then
    return false
  end
  local curTimeStamp = CS.ClientManager.Instance.serverTimeStampWithTimeZone
  local fixedTimeStamp = curTimeStamp - newDayTime * 3600
  local nWeek = tonumber(os.date("!%w", fixedTimeStamp))
  return 0 < table.indexof(mapData.OpenDay, nWeek)
end

function PlayerInfinityTowerData:GetNextDaySec(index)
  local curTimeStamp = CS.ClientManager.Instance.serverTimeStampWithTimeZone
  local fixedTimeStamp = curTimeStamp - newDayTime * 3600
  local weekday_utc = tonumber(os.date("!%w", fixedTimeStamp))
  local target_weekday = 0
  local mapData = ConfigTable.GetData("InfinityTower", index)
  for i, v in pairs(mapData.OpenDay) do
    if v > weekday_utc then
      target_weekday = v
      break
    end
  end
  local days_to_target = (target_weekday - weekday_utc + 7) % 7
  local nHour = tonumber(os.date("!%H", fixedTimeStamp))
  local nMin = tonumber(os.date("!%M", fixedTimeStamp))
  local nSec = tonumber(os.date("!%S", fixedTimeStamp))
  local totalSec = days_to_target * 86400 - (nHour * 3600 + nMin * 60 + nSec)
  return totalSec
end

function PlayerInfinityTowerData:CheckTowerUnLock(towerId, PreTowerLevelId)
  if self.UnLockTower[towerId] then
    return true
  end
  if PreTowerLevelId == 0 then
    self.UnLockTower[towerId] = true
    return true
  end
  local lvData = ConfigTable.GetData("InfinityTowerLevel", PreTowerLevelId)
  local _diff = lvData.DifficultyId
  local _diffData = ConfigTable.GetData("InfinityTowerDifficulty", _diff)
  local _towerId = _diffData.TowerId
  local _lastLvId = self.itDifficultyData[_towerId].LastLvId
  if _lastLvId == 0 then
    return false
  end
  local lvLastData = ConfigTable.GetData("InfinityTowerLevel", _lastLvId)
  local _lastDiff = lvLastData.DifficultyId
  if _diff < _lastDiff then
    self.UnLockTower[towerId] = true
    return true
  elseif _lastDiff == _diff then
    if lvData.Floor <= lvLastData.Floor then
      self.UnLockTower[towerId] = true
      return true
    else
      return false
    end
  else
    return false
  end
end

function PlayerInfinityTowerData:CheckLockWorldClass(ChooseLevelId)
  local lvData = ConfigTable.GetData("InfinityTowerLevel", ChooseLevelId)
  local _diff = lvData.DifficultyId
  local _diffData = ConfigTable.GetData("InfinityTowerDifficulty", _diff)
  local _unlockWorldClass = _diffData.UnlockWorldClass
  local worldClass = PlayerData.Base:GetWorldClass()
  if _unlockWorldClass <= worldClass then
    return false
  end
  return true
end

function PlayerInfinityTowerData:GetTowerPassAll(towerId)
  local _lastLvId = self.itDifficultyData[towerId].LastLvId
  if _lastLvId == 0 then
    return false
  end
  local lvLastData = ConfigTable.GetData("InfinityTowerLevel", _lastLvId)
  local lvLastFloor = lvLastData.Floor
  local towerTotalLvCount = self.itDifficultyData[towerId].totalLevleCount
  if lvLastFloor == towerTotalLvCount then
    return true
  end
  return false
end

function PlayerInfinityTowerData:GetTowerDiffPassAll(towerId, diffSort)
  local _lastLvId = self.itDifficultyData[towerId].LastLvId
  if _lastLvId == 0 then
    return false
  end
  local lvLastData = ConfigTable.GetData("InfinityTowerLevel", _lastLvId)
  local diffData = self:GetTowerDiffData(towerId, diffSort)
  if lvLastData.Floor >= diffData.endFloor then
    return true
  end
  return false
end

function PlayerInfinityTowerData:JudgeLevelPass(towerId, levelId)
  local _lastLvId = self.itDifficultyData[towerId].LastLvId
  if _lastLvId == 0 then
    return false
  end
  local lvLastData = ConfigTable.GetData("InfinityTowerLevel", _lastLvId)
  local lvData = ConfigTable.GetData("InfinityTowerLevel", levelId)
  if lvData.Floor <= lvLastData.Floor then
    return true
  end
  return false
end

function PlayerInfinityTowerData:JudgeLevelCanChallenge(towerId, levelId)
  local _lastLvId = self.itDifficultyData[towerId].LastLvId
  local lvData = ConfigTable.GetData("InfinityTowerLevel", levelId)
  if _lastLvId == 0 then
    if lvData.Floor == 1 then
      return true
    end
    return false
  end
  local lvLastData = ConfigTable.GetData("InfinityTowerLevel", _lastLvId)
  if lvData.Floor == lvLastData.Floor + 1 then
    return true
  end
  return false
end

function PlayerInfinityTowerData:JudgeLevelLock(towerId, levelId)
  local _lastLvId = self.itDifficultyData[towerId].LastLvId
  local lvData = ConfigTable.GetData("InfinityTowerLevel", levelId)
  if _lastLvId == 0 then
    if lvData.Floor > 1 then
      return true
    end
    return false
  end
  local lvLastData = ConfigTable.GetData("InfinityTowerLevel", _lastLvId)
  if lvData.Floor >= lvLastData.Floor + 2 then
    return true
  end
  return false
end

function PlayerInfinityTowerData:JudgeInfinityTowerCond(Cond, CondParam)
  if Cond == GameEnum.InfinityTowerCond.LevelClearWithSpecificId then
    local lvId = CondParam[1]
    local lvData = ConfigTable.GetData("InfinityTowerLevel", lvId)
    local diff = lvData.DifficultyId
    local diffData = ConfigTable.GetData("InfinityTowerDifficulty", diff)
    local towerId = diffData.TowerId
    local towerLastLvId = self.itDifficultyData[towerId].LastLvId
    if towerLastLvId == 0 then
      return false
    end
    local lvDataLastLv = ConfigTable.GetData("InfinityTowerLevel", towerLastLvId)
    if lvData.Floor <= lvDataLastLv.Floor then
      return true
    end
    return false
  elseif Cond == GameEnum.InfinityTowerCond.InfinityTowerWithSpecificLevelTotal then
    local CondPassCount = CondParam[1]
    local totalPassCount = 0
    for i, v in pairs(self.itDifficultyData) do
      if v.LastLvId ~= 0 then
        local lastLv = v.LastLvId
        local lvData = ConfigTable.GetData("InfinityTowerLevel", lastLv)
        totalPassCount = totalPassCount + lvData.Floor
      end
    end
    if CondPassCount <= totalPassCount then
      return true
    end
    return false
  elseif Cond == GameEnum.InfinityTowerCond.AnyTowerWithSpecificTotalLevel then
    local CondCount = CondParam[1]
    local CondFloor = CondParam[2]
    local count = 0
    for i, v in pairs(self.itDifficultyData) do
      if v.LastLvId ~= 0 then
        local lastLv = v.LastLvId
        local lvData = ConfigTable.GetData("InfinityTowerLevel", lastLv)
        if CondFloor <= lvData.Floor then
          count = count + 1
        end
      end
    end
    if CondCount <= count then
      return true
    end
    return false
  elseif Cond == GameEnum.InfinityTowerCond.BountyLevelSpecific then
    if self.BountyLevel >= CondParam[1] then
      return true
    end
    return false
  end
  return true
end

function PlayerInfinityTowerData:JudgeInfinityTowerBuildCanUse(tbCharTid, levelId)
  if self:IsSeasonLevelId(levelId) then
    return true
  end
  local lvData = ConfigTable.GetData("InfinityTowerLevel", levelId)
  local Cond = lvData.EntryCond
  local CondParam = lvData.EntryCondParam
  if Cond == GameEnum.InfinityTowerCond.MasterCharactersWithSpecificElementType then
    local charId = tbCharTid[1]
    local charData = ConfigTable.GetData_Character(charId)
    if charData.EET == CondParam[1] then
      return true
    end
    return false
  elseif Cond == GameEnum.InfinityTowerCond.ElementTypeWithSpecificQuantityNoLessThanQuantity then
    local count = 0
    for i, v in pairs(tbCharTid) do
      local charId = v
      local charData = ConfigTable.GetData_Character(charId)
      if charData.EET == CondParam[1] then
        count = count + 1
      end
    end
    return count >= CondParam[2]
  elseif Cond == GameEnum.InfinityTowerCond.ElementTypeWithSpecificQuantityNoMoreThanQuantity then
    local count = 0
    for i, v in pairs(tbCharTid) do
      local charId = v
      local charData = ConfigTable.GetData_Character(charId)
      if charData.EET == CondParam[1] then
        count = count + 1
      end
    end
    return count <= CondParam[2]
  end
  return true
end

function PlayerInfinityTowerData:GetTowerDiffCount(towerId)
  return #self.itDifficultyData[towerId].Diff
end

function PlayerInfinityTowerData:GetTowerDiffData(towerId, sortId)
  return self.itDifficultyData[towerId].Diff[sortId]
end

function PlayerInfinityTowerData:GetTowerPassFloor(towerId)
  local _lastLvId = self.itDifficultyData[towerId].LastLvId
  if _lastLvId == 0 then
    return 0
  end
  local lvData = ConfigTable.GetData("InfinityTowerLevel", _lastLvId)
  if lvData then
    return lvData.Floor
  end
  return 0
end

function PlayerInfinityTowerData:GetTowerPassLv(towerId)
  return self.itDifficultyData[towerId].LastLvId
end

function PlayerInfinityTowerData:GetTowerLayerData(towerId, floor)
  return nil
end

function PlayerInfinityTowerData:SetSeasonSelectLevel(nSeasonId, floorData)
  local stageData = ConfigTable.GetData("InfinityTowerSeasonStage", floorData.GroupId)
  self.tbSeasonSelLevel = {
    nSeasonId = nSeasonId,
    nStageId = floorData.GroupId,
    nFloorId = floorData.Id,
    bHard = stageData ~= nil and stageData.StageType == GameEnum.ITSeasonStageType.Hard
  }
end

function PlayerInfinityTowerData:IsSeasonLevelId(lvId)
  return self.tbSeasonSelLevel ~= nil and self.tbSeasonSelLevel.nStageId == lvId
end

function PlayerInfinityTowerData:IsHardSeasonLevel(lvId)
  return self:IsSeasonLevelId(lvId) and self.tbSeasonSelLevel.bHard
end

function PlayerInfinityTowerData:GetSeasonSelectLevelRecord()
  local sel = self.tbSeasonSelLevel
  if sel == nil then
    return nil
  end
  return self:GetSeasonLevelRecord(sel.nSeasonId, sel.nStageId, sel.nFloorId)
end

function PlayerInfinityTowerData:GetCachedBuildId(lvId)
  if self:IsSeasonLevelId(lvId) then
    if self.tbSeasonSelLevel.bHard then
      return self.tbSeasonSelLevel.nBuildId or 0
    end
    return self.selBuildId[8] or 0
  end
  local lvData = ConfigTable.GetData("InfinityTowerLevel", lvId)
  local diff = lvData.DifficultyId
  local diffData = ConfigTable.GetData("InfinityTowerDifficulty", diff)
  local towerId = diffData.TowerId
  return self.selBuildId[towerId] or 0
end

function PlayerInfinityTowerData:GetSaveBuildId(lvId)
  local towerId
  if self:IsSeasonLevelId(lvId) then
    local levelRecord = self:GetSeasonSelectLevelRecord()
    if levelRecord ~= nil and levelRecord.BuildId ~= nil and levelRecord.BuildId ~= 0 then
      return levelRecord.BuildId
    end
    if self.tbSeasonSelLevel.bHard then
      return 0
    end
    towerId = 8
  else
    local lvData = ConfigTable.GetData("InfinityTowerLevel", lvId)
    local diff = lvData.DifficultyId
    local diffData = ConfigTable.GetData("InfinityTowerDifficulty", diff)
    towerId = diffData.TowerId
  end
  local tmpBuild = LocalData.GetPlayerLocalData("IntinityT_Select_Build_" .. towerId)
  if tmpBuild ~= nil then
    return tonumber(tmpBuild)
  end
  return 0
end

function PlayerInfinityTowerData:SetSelBuildId(nBuildId, lvId)
  if self:IsSeasonLevelId(lvId) then
    if self.tbSeasonSelLevel.bHard then
      self.tbSeasonSelLevel.nBuildId = nBuildId
    else
      self.selBuildId[8] = nBuildId
    end
    return
  end
  local lvData = ConfigTable.GetData("InfinityTowerLevel", lvId)
  local diff = lvData.DifficultyId
  local diffData = ConfigTable.GetData("InfinityTowerDifficulty", diff)
  local towerId = diffData.TowerId
  self.selBuildId[towerId] = nBuildId
end

function PlayerInfinityTowerData:GetInitInfoState()
  return self.isGetITInfo
end

function PlayerInfinityTowerData:AnginOrNextLv(isAgain)
  self.againOrNextLv = 0
  if isAgain then
    self.againOrNextLv = self.currentLevel
    return true, self.againOrNextLv
  elseif self.NextLevelId ~= 0 then
    self.againOrNextLv = self.NextLevelId
    return true, self.NextLevelId
  else
    return false, 0
  end
end

function PlayerInfinityTowerData:GoAnginOrNextLv()
  if self.againOrNextLv ~= 0 then
    local build = self.selBuildId[self.nTowerId] or 0
    self:SendEnterITApplyReq(self.againOrNextLv, build, true)
  end
end

function PlayerInfinityTowerData:HandleMsgData()
  self.bottomList_Daily = {}
  self.bottomList_Breakout = {}
  self.bottomList_News = {}
  
  local function foreach_Base(baseData)
    if baseData.Type == GameEnum.InfinityTowerMsgType.Daily then
      for i, v in pairs(baseData.DayOfWeek) do
        if self.bottomList_Daily[v] == nil then
          self.bottomList_Daily[v] = {}
        end
        table.insert(self.bottomList_Daily[v], baseData.Id)
      end
    elseif baseData.Type == GameEnum.InfinityTowerMsgType.Breakout then
      if baseData.Condition == GameEnum.InfinityTowerMsgConditions.SpecialLv then
        local tmpJ = decodeJson(baseData.Params)
        for _, lvId in pairs(tmpJ) do
          self.bottomList_Breakout[lvId] = baseData.Id
        end
      end
    elseif baseData.Type == GameEnum.InfinityTowerMsgType.News then
      table.insert(self.bottomList_News, baseData.Id)
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerMsg, foreach_Base)
end

function PlayerInfinityTowerData:SetBreakoutMsgData(lvId)
  if self.bottomList_Breakout[lvId] ~= nil then
    LocalData.SetPlayerLocalData("IntinityT_Breakout_Id", tostring(lvId))
    local curTimeStamp = CS.ClientManager.Instance.serverTimeStampWithTimeZone
    local fixedTimeStamp = curTimeStamp - newDayTime * 3600
    LocalData.SetPlayerLocalData("IntinityT_Breakout_Time", tostring(fixedTimeStamp))
  end
end

function PlayerInfinityTowerData:RandomBottomMsg()
  self.randomBotMsg = {}
  local curTimeStamp = CS.ClientManager.Instance.serverTimeStampWithTimeZone
  local fixedTimeStamp = curTimeStamp - newDayTime * 3600
  local nWeek = tonumber(os.date("!%w", fixedTimeStamp))
  local tmpDayList = self.bottomList_Daily[nWeek]
  local nDayId = tmpDayList[math.random(1, #tmpDayList)]
  if nDayId ~= 0 then
    self.randomBotMsg[GameEnum.InfinityTowerMsgType.Daily] = nDayId
  end
  local tmpBreakoutId = LocalData.GetPlayerLocalData("IntinityT_Breakout_Id")
  if tmpBreakoutId ~= nil then
    local saveTime = LocalData.GetPlayerLocalData("IntinityT_Breakout_Time")
    if saveTime ~= nil then
      local nSaveWeek = tonumber(os.date("!%w", tonumber(saveTime)))
      if nWeek == nSaveWeek then
        self.randomBotMsg[GameEnum.InfinityTowerMsgType.Breakout] = self.bottomList_Breakout[tonumber(tmpBreakoutId)]
      else
        LocalData.DelPlayerLocalData("IntinityT_Breakout_Id")
        LocalData.DelPlayerLocalData("IntinityT_Breakout_Time")
      end
    end
  end
  self.randomBotMsg[GameEnum.InfinityTowerMsgType.News] = {}
  local tmpNews = {}
  for i, v in pairs(self.bottomList_News) do
    table.insert(tmpNews, v)
  end
  local tabLength = #tmpNews
  for i = 1, tabLength do
    local index = math.random(1, #tmpNews)
    local nNewsId = tmpNews[index]
    local _data = ConfigTable.GetData("InfinityTowerMsg", nNewsId)
    if 0 < table.indexof(_data.DayOfWeek, nWeek) then
      table.insert(self.randomBotMsg[GameEnum.InfinityTowerMsgType.News], nNewsId)
      if #self.randomBotMsg[GameEnum.InfinityTowerMsgType.News] == 3 then
        break
      end
    end
    table.remove(tmpNews, index)
  end
end

function PlayerInfinityTowerData:GetBottomMsgId(type, index)
  if type == GameEnum.InfinityTowerMsgType.News then
    return self.randomBotMsg[GameEnum.InfinityTowerMsgType.News][index]
  else
    return self.randomBotMsg[type]
  end
end

function PlayerInfinityTowerData:HandPlotMsg()
  local function foreach_Base(baseData)
    if self.tabPlotsIds[baseData.Id] then
      self.tabUnLockPlotsIds[baseData.Id] = true
    else
      local isUnlock = self:JudgeInfinityTowerCond(baseData.UnlockCond, baseData.CondParam)
      if isUnlock then
        RedDotManager.SetValid(RedDotDefine.Map_InfinityTowerPlot, nil, true)
        self.tabUnLockPlotsIds[baseData.Id] = true
      end
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerPlot, foreach_Base)
end

function PlayerInfinityTowerData:GetPlotUnLock(plotId)
  if self.tabUnLockPlotsIds[plotId] then
    return true
  end
  return false
end

function PlayerInfinityTowerData:GetPlotGetReward(plotId)
  if self.tabPlotsIds[plotId] then
    return true
  end
  return false
end

function PlayerInfinityTowerData:CheckLevelSetPlot()
  local tmpPlotId = 0
  
  local function foreach_Base(baseData)
    if not self.tabUnLockPlotsIds[baseData.Id] then
      local isUnlock = self:JudgeInfinityTowerCond(baseData.UnlockCond, baseData.CondParam)
      if isUnlock then
        tmpPlotId = baseData.Id
        RedDotManager.SetValid(RedDotDefine.Map_InfinityTowerPlot, nil, true)
        self.tabUnLockPlotsIds[baseData.Id] = true
      end
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerPlot, foreach_Base)
  return tmpPlotId
end

function PlayerInfinityTowerData:PlayPlot(plotId)
  local plotData = ConfigTable.GetData("InfinityTowerPlot", plotId)
  local sAvgId = plotData.avgId
  
  local function avgEndCallback()
    EventManager.Remove("StoryDialog_DialogEnd", self, avgEndCallback)
    if self.tabPlotsIds[plotId] == nil then
      self:ITPlotRewardReq(plotId)
    end
  end
  
  EventManager.Add("StoryDialog_DialogEnd", self, avgEndCallback)
  EventManager.Hit("StoryDialog_DialogStart", sAvgId)
end

function PlayerInfinityTowerData:SetPageState(index)
  self.PageState = index
  if index == 1 then
    self.isLevelClear = false
  end
end

function PlayerInfinityTowerData:GetPageState()
  return self.PageState or 1
end

function PlayerInfinityTowerData:SetAutoNextLv(isAuto)
  self.isAutoNextLv = isAuto
end

function PlayerInfinityTowerData:GetAutoNextLv()
  return self.isAutoNextLv
end

function PlayerInfinityTowerData:SetSelectLvSortId(sortId)
  self.selectDiffSort = sortId
end

function PlayerInfinityTowerData:GetSelectLvSortId()
  return self.selectDiffSort or 1
end

function PlayerInfinityTowerData:OnEvent_PlayTwinEffect()
  if not self.isContinue then
    PlayerData.Voice:PlayCharVoice("twin_effect", self.TwinNpcId, nil, true)
  end
end

function PlayerInfinityTowerData:GetNPCVoiceKey(NpcId)
  local isFirst = true
  if self.TabVoiceNpc[NpcId] then
    isFirst = false
  else
    self.TabVoiceNpc[NpcId] = true
  end
  local sTimeVoice = PlayerData.Voice:GetNPCGreetTimeVoiceKey()
  return isFirst, sTimeVoice
end

function PlayerInfinityTowerData:CacheInfinitySeasonData(mapMsgData)
  self.tabInfinityTowerSeason = {}
  for i, v in pairs(mapMsgData.Seasons) do
    local tab = {}
    tab.SeasonId = v.SeasonId
    tab.StarRewards = v.StarRewards
    tab.Stages = {}
    for i1, v1 in pairs(v.Stages) do
      local tabStage = {}
      tabStage.StageId = v1.StageId
      tabStage.StarRewards = v1.StarRewards
      tabStage.Levels = {}
      for i2, v2 in pairs(v1.Levels) do
        local tabLevel = {}
        tabLevel.Id = v2.Id
        tabLevel.BuildId = v2.BuildId
        tabLevel.BuildType = v2.BuildType
        tabLevel.Score = v2.Score
        tabLevel.char = {}
        tabLevel.CostSeconds = v2.CostSeconds
        for i3, v3 in pairs(v2.Chars) do
          table.insert(tabLevel.char, {
            charId = v3.Id,
            charLv = v3.Level
          })
        end
        tabStage.Levels[v2.Id] = tabLevel
      end
      tab.Stages[v1.StageId] = tabStage
    end
    self.tabInfinityTowerSeason[v.SeasonId] = tab
  end
  self:RefreshSeasonStarRewardRedDot()
  self:RefreshSeasonStageRedDots(self:GetCurrentSeasonId())
end

function PlayerInfinityTowerData:InfinityTowerSeasonStageStarRewardReceiveReq(seasonId, stageId, cb)
  local msg = {SeasonId = seasonId, StageId = stageId}
  
  local function msgCallback(_, mapMsgData)
    self:MarkSeasonStageStarRewardsReceived(seasonId, stageId)
    local mapDecodedChangeInfo = UTILS.DecodeChangeInfo(mapMsgData)
    HttpNetHandler.ProcChangeInfo(mapDecodedChangeInfo)
    UTILS.OpenReceiveByChangeInfo(mapMsgData)
    if cb ~= nil then
      cb()
    end
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_season_stage_star_reward_receive_req, msg, nil, msgCallback)
end

function PlayerInfinityTowerData:InfinityTowerSeasonStarRewardReceiveReq(seasonId, cb)
  local msg = {SeasonId = seasonId}
  
  local function msgCallback(_, mapMsgData)
    self:MarkSeasonStarRewardsReceived(seasonId)
    local mapDecodedChangeInfo = UTILS.DecodeChangeInfo(mapMsgData)
    HttpNetHandler.ProcChangeInfo(mapDecodedChangeInfo)
    self:RefreshSeasonStarRewardRedDot()
    UTILS.OpenReceiveByChangeInfo(mapMsgData)
    if cb ~= nil then
      cb()
    end
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_season_star_reward_receive_req, msg, nil, msgCallback)
end

function PlayerInfinityTowerData:HandleSeasonControl()
  local nCurTime = CS.ClientManager.Instance.serverTimeStamp
  self.tabSeasonControl = {}
  self.openSeasonCount = 0
  self.currentSeasonId = 0
  self.tbSeasonControlList = {}
  
  local function foreach(baseData)
    local openTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(baseData.OpenTime)
    local endTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(baseData.EndTime)
    local tab = {}
    tab.isOpen = false
    tab.isEnd = false
    tab.baseData = baseData
    if openTime <= nCurTime then
      self.openSeasonCount = self.openSeasonCount + 1
      tab.isOpen = true
    end
    if endTime < nCurTime then
      tab.isEnd = true
    end
    if openTime <= nCurTime and endTime > nCurTime then
      self.currentSeasonId = baseData.Id
    end
    self.tabSeasonControl[baseData.StageGroupId] = tab
    table.insert(self.tbSeasonControlList, tab)
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonControl, foreach)
  table.sort(self.tbSeasonControlList, function(a, b)
    return a.baseData.Id < b.baseData.Id
  end)
end

function PlayerInfinityTowerData:GetOpenSeasonCount()
  return self.openSeasonCount or 0
end

function PlayerInfinityTowerData:GetSeasonControlList()
  if self.tbSeasonControlList == nil then
    self:HandleSeasonControl()
  end
  return self.tbSeasonControlList
end

function PlayerInfinityTowerData:GetSeasonStageList(seasonId)
  local tbStage = {}
  
  local function foreach(stageData)
    if stageData.GroupId == seasonId then
      table.insert(tbStage, stageData)
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonStage, foreach)
  table.sort(tbStage, function(a, b)
    return a.StageOrder < b.StageOrder
  end)
  return tbStage
end

function PlayerInfinityTowerData:GetSeasonStarRewardList(seasonId)
  local tbReward = {}
  
  local function foreach(rewardData)
    if rewardData.ControlId == seasonId then
      table.insert(tbReward, rewardData)
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonControlStarReward, foreach)
  table.sort(tbReward, function(a, b)
    return a.Index < b.Index
  end)
  return tbReward
end

function PlayerInfinityTowerData:GetSeasonTotalStar(seasonId)
  local nTotal = 0
  for _, stageData in ipairs(self:GetSeasonStageList(seasonId)) do
    nTotal = nTotal + self:GetSeasonStageStar(seasonId, stageData)
  end
  return nTotal
end

function PlayerInfinityTowerData:GetSeasonStageScore(seasonId, stageId)
  local nScore = 0
  for _, floorData in ipairs(self:GetSeasonStageFloorList(stageId)) do
    local levelRecord = self:GetSeasonLevelRecord(seasonId, stageId, floorData.Id)
    nScore = nScore + (levelRecord and levelRecord.Score or 0)
  end
  return nScore
end

function PlayerInfinityTowerData:GetSeasonStageStarRewardReceived(seasonId, stageId, nStar)
  local record = self:GetSeasonStageRecord(seasonId, stageId)
  local nStarRewards = record and tonumber(record.StarRewards) or 0
  return nStarRewards & 1 << nStar - 1 ~= 0
end

function PlayerInfinityTowerData:GetSeasonStageStarRewardCanReceive(seasonId, stageData, nStar)
  local nStarScore = stageData["StarScore" .. nStar] or 0
  if nStarScore <= 0 or nStarScore > self:GetSeasonStageScore(seasonId, stageData.Id) then
    return false
  end
  return not self:GetSeasonStageStarRewardReceived(seasonId, stageData.Id, nStar)
end

function PlayerInfinityTowerData:MarkSeasonStageStarRewardsReceived(seasonId, stageId)
  local stageData = ConfigTable.GetData("InfinityTowerSeasonStage", stageId)
  local record = self:GetSeasonStageRecord(seasonId, stageId)
  if stageData == nil or record == nil then
    return
  end
  local nScore = self:GetSeasonStageScore(seasonId, stageId)
  local nStarRewards = tonumber(record.StarRewards) or 0
  for i = 1, 4 do
    local nStarScore = stageData["StarScore" .. i] or 0
    if 0 < nStarScore and nScore >= nStarScore then
      nStarRewards = nStarRewards | 1 << i - 1
    end
  end
  record.StarRewards = nStarRewards
end

function PlayerInfinityTowerData:GetSeasonStageStar(seasonId, stageData)
  if stageData.StageType ~= GameEnum.ITSeasonStageType.Hard then
    local floorData = self:GetSeasonStageFloorList(stageData.Id)[1]
    return floorData and self:GetSeasonFloorStar(seasonId, floorData) or 0
  end
  local nScore = self:GetSeasonStageScore(seasonId, stageData.Id)
  local nStar = 0
  for i = 1, 4 do
    local nStarScore = stageData["StarScore" .. i] or 0
    if 0 < nStarScore and nScore >= nStarScore then
      nStar = nStar + 1
    end
  end
  return nStar
end

function PlayerInfinityTowerData:GetSeasonFloorStar(seasonId, floorData)
  local record = self:GetSeasonStageRecord(seasonId, floorData.GroupId)
  local levelRecord = record and record.Levels and record.Levels[floorData.Id]
  local nScore = levelRecord and levelRecord.Score or 0
  local nStar = 0
  for i = 1, 4 do
    local nStarScore = floorData["StarScore" .. i] or 0
    if 0 < nStarScore and nScore >= nStarScore then
      nStar = nStar + 1
    end
  end
  return nStar
end

function PlayerInfinityTowerData:GetSeasonMaxStar(seasonId)
  local nMax = 0
  for _, rewardData in ipairs(self:GetSeasonStarRewardList(seasonId)) do
    nMax = math.max(nMax, rewardData.StarNeed or 0)
  end
  return nMax
end

local function GetSeasonStarRewardBit(rewardData)
  return 1 << rewardData.Index - 1
end

function PlayerInfinityTowerData:GetSeasonStarRewardReceived(seasonId, rewardData)
  local seasonInfo = self.tabInfinityTowerSeason and self.tabInfinityTowerSeason[seasonId]
  local nStarRewards = seasonInfo and tonumber(seasonInfo.StarRewards) or 0
  return nStarRewards & GetSeasonStarRewardBit(rewardData) ~= 0
end

local function GetSeasonStageViewedKey(seasonId, stageId)
  return "IntinityT_Season_StageViewed_" .. seasonId .. "_" .. stageId
end

function PlayerInfinityTowerData:IsSeasonStageViewed(seasonId, stageId)
  return LocalData.GetPlayerLocalData(GetSeasonStageViewedKey(seasonId, stageId)) ~= nil
end

function PlayerInfinityTowerData:SetSeasonStageViewed(seasonId, stageId)
  if self:IsSeasonStageViewed(seasonId, stageId) then
    return
  end
  LocalData.SetPlayerLocalData(GetSeasonStageViewedKey(seasonId, stageId), "1")
  RedDotManager.SetValid(RedDotDefine.Map_InfinityTowerSeasonLevel, {seasonId, stageId}, false)
end

function PlayerInfinityTowerData:RefreshSeasonStageRedDot(seasonId, stageData)
  local bUnLock = self:GetSeasonStagePass(seasonId, stageData.PrevStageId)
  local bValid = bUnLock and not self:IsSeasonStageViewed(seasonId, stageData.Id)
  RedDotManager.SetValid(RedDotDefine.Map_InfinityTowerSeasonLevel, {
    seasonId,
    stageData.Id
  }, bValid)
end

function PlayerInfinityTowerData:RefreshSeasonStageRedDots(seasonId)
  for _, stageData in ipairs(self:GetSeasonStageList(seasonId)) do
    self:RefreshSeasonStageRedDot(seasonId, stageData)
  end
end

function PlayerInfinityTowerData:RefreshSeasonStarRewardRedDot()
  self:HandleSeasonControl()
  local nSeasonId = self:GetCurrentSeasonId()
  local bValid = 0 < nSeasonId and self:GetSeasonStarRewardCanReceive(nSeasonId)
  RedDotManager.SetValid(RedDotDefine.Map_InfinityTowerSeasonReward, nil, bValid)
end

function PlayerInfinityTowerData:GetSeasonStarRewardCanReceive(seasonId)
  local nTotalStar = self:GetSeasonTotalStar(seasonId)
  for _, rewardData in ipairs(self:GetSeasonStarRewardList(seasonId)) do
    if nTotalStar >= rewardData.StarNeed and not self:GetSeasonStarRewardReceived(seasonId, rewardData) then
      return true
    end
  end
  return false
end

function PlayerInfinityTowerData:MarkSeasonStarRewardsReceived(seasonId)
  if self.tabInfinityTowerSeason == nil then
    self.tabInfinityTowerSeason = {}
  end
  local seasonInfo = self.tabInfinityTowerSeason[seasonId]
  if seasonInfo == nil then
    seasonInfo = {
      SeasonId = seasonId,
      StarRewards = 0,
      Stages = {}
    }
    self.tabInfinityTowerSeason[seasonId] = seasonInfo
  end
  local nStarRewards = tonumber(seasonInfo.StarRewards) or 0
  local nTotalStar = self:GetSeasonTotalStar(seasonId)
  for _, rewardData in ipairs(self:GetSeasonStarRewardList(seasonId)) do
    if nTotalStar >= rewardData.StarNeed then
      nStarRewards = nStarRewards | GetSeasonStarRewardBit(rewardData)
    end
  end
  seasonInfo.StarRewards = nStarRewards
end

function PlayerInfinityTowerData:JudgeSeasonOtherBossHaveSameChar(seasonId, entryFloorId, entryBuildId, callBack)
  local function GetDataCallback(_, mapAllBuild)
    local entryBuild = mapAllBuild[entryBuildId]
    
    if entryBuild == nil then
      callBack({})
      return
    end
    local entryChar = {}
    for _, mapChar in ipairs(entryBuild.tbChar) do
      table.insert(entryChar, mapChar.nTid)
    end
    callBack(self:GetSeasonOtherBossSameCharFloors(seasonId, entryFloorId, entryChar))
  end
  
  PlayerData.Build:GetAllBuildBriefData(GetDataCallback)
end

function PlayerInfinityTowerData:GetSeasonOtherBossSameCharFloors(seasonId, entryFloorId, tbCharTid)
  local tbSameCharFloors = {}
  for _, stageData in ipairs(self:GetSeasonStageList(seasonId)) do
    if stageData.StageType == GameEnum.ITSeasonStageType.Hard then
      for _, floorData in ipairs(self:GetSeasonStageFloorList(stageData.Id)) do
        if floorData.Id ~= entryFloorId then
          local levelRecord = self:GetSeasonLevelRecord(seasonId, stageData.Id, floorData.Id)
          if levelRecord ~= nil and 0 < (levelRecord.Score or 0) and levelRecord.char ~= nil then
            for _, charInfo in ipairs(levelRecord.char) do
              if table.indexof(tbCharTid, charInfo.charId) ~= 0 then
                table.insert(tbSameCharFloors, floorData)
                break
              end
            end
          end
        end
      end
    end
  end
  return tbSameCharFloors
end

function PlayerInfinityTowerData:GetSeasonBossName(bossId)
  if bossId == nil or bossId == 0 then
    return nil
  end
  local mData = ConfigTable.GetData("Monster", bossId)
  local mSkin = mData and ConfigTable.GetData("MonsterSkin", mData.FAId)
  local mManual = mSkin and ConfigTable.GetData("MonsterManual", mSkin.MonsterManual)
  return mManual and mManual.Name
end

function PlayerInfinityTowerData:GetSeasonStageFloorList(stageId)
  local tbFloor = {}
  
  local function foreach(floorData)
    if floorData.GroupId == stageId then
      table.insert(tbFloor, floorData)
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonFloor, foreach)
  table.sort(tbFloor, function(a, b)
    return a.FloorOrder < b.FloorOrder
  end)
  return tbFloor
end

function PlayerInfinityTowerData:GetSeasonStageRecord(seasonId, stageId)
  local seasonInfo = self.tabInfinityTowerSeason and self.tabInfinityTowerSeason[seasonId]
  if seasonInfo == nil or seasonInfo.Stages == nil then
    return nil
  end
  return seasonInfo.Stages[stageId]
end

function PlayerInfinityTowerData:GetSeasonLevelRecord(seasonId, stageId, levelId)
  local record = self:GetSeasonStageRecord(seasonId, stageId)
  return record and record.Levels and record.Levels[levelId]
end

function PlayerInfinityTowerData:RemoveSeasonLevelRecord(seasonId, stageId, levelId)
  local record = self:GetSeasonStageRecord(seasonId, stageId)
  if record ~= nil and record.Levels ~= nil then
    record.Levels[levelId] = nil
  end
end

function PlayerInfinityTowerData:SetSeasonLevelRecord(seasonId, stageId, tabLevel)
  if self.tabInfinityTowerSeason == nil then
    self.tabInfinityTowerSeason = {}
  end
  local seasonInfo = self.tabInfinityTowerSeason[seasonId]
  if seasonInfo == nil then
    seasonInfo = {
      SeasonId = seasonId,
      StarRewards = 0,
      Stages = {}
    }
    self.tabInfinityTowerSeason[seasonId] = seasonInfo
  end
  local stageInfo = seasonInfo.Stages[stageId]
  if stageInfo == nil then
    stageInfo = {
      StageId = stageId,
      StarRewards = 0,
      Levels = {}
    }
    seasonInfo.Stages[stageId] = stageInfo
  end
  stageInfo.Levels[tabLevel.Id] = tabLevel
end

function PlayerInfinityTowerData:GetSeasonStagePass(seasonId, stageId)
  if stageId == 0 then
    return true
  end
  local record = self:GetSeasonStageRecord(seasonId, stageId)
  if record == nil or record.Levels == nil then
    return false
  end
  local bHasFloor = false
  local bPass = true
  
  local function foreachFloor(floorData)
    if not bPass or floorData.GroupId ~= stageId then
      return
    end
    bHasFloor = true
    if record.Levels[floorData.Id] == nil then
      bPass = false
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonFloor, foreachFloor)
  return bHasFloor and bPass
end

function PlayerInfinityTowerData:GetSeasonPassAll(seasonId)
  if self.tabInfinityTowerSeason == nil or self.tabInfinityTowerSeason[seasonId] == nil then
    return false
  end
  local tbStages = self.tabInfinityTowerSeason[seasonId].Stages
  local tbFloorGroup = {}
  
  local function foreachFloor(floorData)
    if tbFloorGroup[floorData.GroupId] == nil then
      tbFloorGroup[floorData.GroupId] = {}
    end
    table.insert(tbFloorGroup[floorData.GroupId], floorData.Id)
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonFloor, foreachFloor)
  local bHasStage = false
  local bPassAll = true
  
  local function foreachStage(stageData)
    if not bPassAll or stageData.GroupId ~= seasonId then
      return
    end
    bHasStage = true
    local stageInfo = tbStages and tbStages[stageData.Id]
    if stageInfo == nil then
      bPassAll = false
      return
    end
    for _, floorId in ipairs(tbFloorGroup[stageData.Id] or {}) do
      if stageInfo.Levels[floorId] == nil then
        bPassAll = false
        return
      end
    end
  end
  
  ForEachTableLine(DataTable.InfinityTowerSeasonStage, foreachStage)
  return bHasStage and bPassAll
end

function PlayerInfinityTowerData:GetCurrentSeasonId()
  return self.currentSeasonId or 0
end

function PlayerInfinityTowerData:SetDamageAndKillToScore(score, iskill)
  self.levelTotalScore = self.levelTotalScore + score
  if iskill then
    self.levelKillScore = self.levelKillScore + score
  else
    self.levelDamageScore = self.levelDamageScore + score
  end
  EventManager.Hit("Infinity_Season_PointChange")
end

function PlayerInfinityTowerData:GetDamageAndKillToScore()
  return self.levelTotalScore or 0
end

local function HasNewSeasonLevelChar(oldRecord, tbCharTid)
  if oldRecord == nil then
    return false
  end
  local mapOldChar = {}
  for _, charInfo in ipairs(oldRecord.char or {}) do
    mapOldChar[charInfo.charId] = true
  end
  for _, nCharId in ipairs(tbCharTid) do
    if not mapOldChar[nCharId] then
      return true
    end
  end
  return false
end

function PlayerInfinityTowerData:SeasonLevelSettleReq(nTime, nMultiplier, isSuccess)
  self.isSeasonSettleSuccess = isSuccess
  local floorData = ConfigTable.GetData("InfinityTowerFloor", self.TowerFloorId)
  local limitTime = floorData.LimitTime
  self.LevelTimeScore = isSuccess and (limitTime - nTime) * self.timeMultiplier or 0
  self.LevelUseTime = nTime
  local tmpTotalScore = math.floor(self.levelTotalScore + self.LevelTimeScore)
  local seasonFloorData = ConfigTable.GetData("InfinityTowerSeasonFloor", self.SeasonLevelFloorId)
  if isSuccess and tmpTotalScore < seasonFloorData.StarScore1 then
    self.isSeasonSettleSuccess = false
  end
  if self.isSeasonSettleSuccess == false then
    EventManager.Hit("Infinity_Tower_SeasonSettleFail")
    return
  end
  if seasonFloorData ~= nil and seasonFloorData.StageType == GameEnum.ITSeasonStageType.Hard then
    local tbSameCharFloors = self:GetSeasonOtherBossSameCharFloors(self.nSeason, self.SeasonLevelFloorId, self.cacheCharTid)
    
    local function CancelCb()
      self:QuiteLevel()
    end
    
    local function SettleCb()
      self:SendTowerSeasonLevelSettleReq(tmpTotalScore, nTime, tbSameCharFloors)
    end
    
    local function CheckClearOtherBoss()
      if 0 < #tbSameCharFloors then
        EventManager.Hit(EventId.OpenPanel, PanelId.InfinityTowerClearBDSeason, self.nSeason, tbSameCharFloors, SettleCb, CancelCb)
      else
        SettleCb()
      end
    end
    
    local oldRecord = self:GetSeasonLevelRecord(self.nSeason, seasonFloorData.GroupId, self.SeasonLevelFloorId)
    if HasNewSeasonLevelChar(oldRecord, self.cacheCharTid) then
      EventManager.Hit(EventId.OpenPanel, PanelId.InfinityTowerReplaceBDSeason, self.SeasonLevelFloorId, CheckClearOtherBoss, CancelCb)
    else
      CheckClearOtherBoss()
    end
    return
  end
  self:SendTowerSeasonLevelSettleReq(tmpTotalScore, nTime)
end

function PlayerInfinityTowerData:SendTowerSeasonLevelSettleReq(tmpTotalScore, nUseTime, tbReplaceFloor)
  local nSeasonId, nStageId, nFloorId = self.nSeason, self.currentLevel, self.SeasonLevelFloorId
  local nBuildId, tbCharTid = self._Build_id, self.cacheCharTid
  local oldRecord = self:GetSeasonLevelRecord(nSeasonId, nStageId, nFloorId)
  local nOldScore = oldRecord and oldRecord.Score or 0
  local seasonFloorData = ConfigTable.GetData("InfinityTowerSeasonFloor", nFloorId)
  local bHard = seasonFloorData ~= nil and seasonFloorData.StageType == GameEnum.ITSeasonStageType.Hard
  local bReplaceScore = bHard and (oldRecord == nil or HasNewSeasonLevelChar(oldRecord, tbCharTid))
  local nRecordScore = bReplaceScore and tmpTotalScore or math.max(tmpTotalScore, nOldScore)
  local nCostSeconds = nUseTime
  if oldRecord ~= nil and nRecordScore == nOldScore then
    nCostSeconds = oldRecord.CostSeconds
  end
  local msg = {
    SeasonId = nSeasonId,
    Score = tmpTotalScore,
    Events = {
      List = PlayerData.Achievement:GetBattleAchievement(GameEnum.levelType.InfinityTower, val == 1)
    },
    CostSeconds = nCostSeconds
  }
  
  local function msgCallback(_, mapMsgData)
    local tabItem = {}
    for k, v in pairs(mapMsgData.ItemTpls.Items) do
      table.insert(tabItem, {
        Tid = v.Tid,
        Qty = v.Qty,
        rewardType = AllEnum.RewardType.First
      })
    end
    EventManager.Hit("Infinity_Tower_SeasonSettleSuccess", tabItem, mapMsgData.ChangeInfo)
    local mapBuildData = PlayerData.Build:GetBuildData(nBuildId)
    local bTrial = mapBuildData.nBuildSource == AllEnum.BuildSource.Trial or mapBuildData.nBuildSource == AllEnum.BuildSource.LimitedTrial
    local tabLevel = {}
    tabLevel.Id = nFloorId
    tabLevel.BuildId = nBuildId
    tabLevel.BuildType = bTrial and 2 or 1
    tabLevel.Score = nRecordScore
    tabLevel.CostSeconds = nCostSeconds
    tabLevel.char = {}
    for _, nCharId in ipairs(tbCharTid) do
      table.insert(tabLevel.char, {charId = nCharId, charLv = 1})
    end
    self:SetSeasonLevelRecord(nSeasonId, nStageId, tabLevel)
    for _, floorData in ipairs(tbReplaceFloor or {}) do
      self:RemoveSeasonLevelRecord(nSeasonId, floorData.GroupId, floorData.Id)
    end
    self:RefreshSeasonStarRewardRedDot()
    self:RefreshSeasonStageRedDots(nSeasonId)
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.infinity_tower_season_level_settle_req, msg, nil, msgCallback)
end

function PlayerInfinityTowerData:GetCurrentSeasonLvStar()
  local totalCount = math.floor(self.levelTotalScore + self.LevelTimeScore)
  return self:GetSeasonLevelStarByScoreFloorId(totalCount, self.SeasonLevelFloorId)
end

function PlayerInfinityTowerData:GetSeasonLevelStarByScoreFloorId(nScore, nFloorId)
  local floorData = ConfigTable.GetData("InfinityTowerSeasonFloor", nFloorId)
  local tmpStar = 0
  if nScore >= floorData.StarScore1 and nScore < floorData.StarScore2 then
    tmpStar = 1
  elseif nScore >= floorData.StarScore2 and nScore < floorData.StarScore3 then
    tmpStar = 2
  elseif floorData.StarScore4 == 0 then
    if nScore >= floorData.StarScore3 then
      tmpStar = 3
    end
  elseif nScore >= floorData.StarScore3 and nScore < floorData.StarScore4 then
    tmpStar = 3
  elseif nScore >= floorData.StarScore4 then
    tmpStar = 4
  end
  return tmpStar
end

function PlayerInfinityTowerData:SetSeasonMultiplier(nMultiplier, nOrderTime, nPhaseOrder, isLastOrder, nTimeMultiplier)
  self.seasonMultiplier = tonumber(string.format("%.1f", nMultiplier))
  self.nOrderTime = nOrderTime
  self.nPhaseOrder = nPhaseOrder
  self.timeMultiplier = nTimeMultiplier or 5
  EventManager.Hit("Infinity_Season_MultiplierChange", isLastOrder)
end

function PlayerInfinityTowerData:GetSeasonMultiplier()
  return self.seasonMultiplier or 5
end

function PlayerInfinityTowerData:GetSeasonMultiplierOrderTime()
  return self.nOrderTime or 10
end

function PlayerInfinityTowerData:GetPhaseOrder()
  return self.nPhaseOrder or 1
end

function PlayerInfinityTowerData:GetCurrentSeasonLevelScore()
  local levelRecord = self:GetSeasonLevelRecord(self.nSeason, self.currentLevel, self.SeasonLevelFloorId)
  return levelRecord and levelRecord.Score or 0
end

function PlayerInfinityTowerData:QuiteLevel()
  self:LevelEnd()
  
  local function levelEndCallback()
    EventManager.Remove("ADVENTURE_LEVEL_UNLOAD_COMPLETE", self, levelEndCallback)
    NovaAPI.EnterModule("MainMenuModuleScene", true)
  end
  
  EventManager.Add("ADVENTURE_LEVEL_UNLOAD_COMPLETE", self, levelEndCallback)
  CS.AdventureModuleHelper.LevelStateChanged(true, 0, true)
end

return PlayerInfinityTowerData
