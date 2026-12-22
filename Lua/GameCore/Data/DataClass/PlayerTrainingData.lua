local PlayerTrainingData = class("PlayerTrainingData")
local LocalData = require("GameCore.Data.LocalData")
local RapidJson = require("rapidjson")
local SETTINGS_KEY = "TrainingSettings"
local mapEventConfig = {
  AdventureModuleEnter = "OnEvent_AdventureModuleEnter",
  LoadLevelRefresh = "OnEvent_LoadLevelRefresh"
}
local TrainingSetId = {
  Level = 1,
  Time = 2,
  AutoEnergy = 3,
  AutoCooldown = 4
}

function PlayerTrainingData:FormatStat(nValue)
  if 999999999999 < nValue then
    return "999,999,999,999"
  end
  if 1000000000 <= nValue then
    return FormatWithCommas(string.format("%.1f", nValue / 1000000)) .. "M"
  end
  return FormatWithCommas(nValue)
end

function PlayerTrainingData:FormatDps(nDamage, nTime)
  return self:FormatStat(0 < nTime and nDamage // nTime or 0)
end

function PlayerTrainingData:FormatBattleTime(nSeconds)
  nSeconds = math.min(nSeconds, 3600)
  return string.format("%02d:%02d", nSeconds // 60, nSeconds % 60)
end

function PlayerTrainingData:GetTrainingSettingDefault(nSettingId)
  return ConfigTable.GetData("TrainingSet", nSettingId).DefaultParam[1]
end

function PlayerTrainingData:GetDefaultTrainingData()
  local nTime = self:GetTrainingSettingDefault(TrainingSetId.Time)
  return {
    nLevelId = self:GetTrainingSettingDefault(TrainingSetId.Level),
    nTimeType = nTime == 0 and AllEnum.TrainingTimeType.Unlimited or AllEnum.TrainingTimeType.Limited,
    bAutoSkill = self:GetTrainingSettingDefault(TrainingSetId.AutoCooldown) == 1,
    bMaxEnergy = self:GetTrainingSettingDefault(TrainingSetId.AutoEnergy) == 1
  }
end

function PlayerTrainingData:GetTrainingTimeLimit()
  return ConfigTable.GetData("TrainingSet", TrainingSetId.Time).Param[2]
end

function PlayerTrainingData:GetTrainingSetParam()
  local data = self:GetTrainingData()
  local nTime = data.nTimeType == AllEnum.TrainingTimeType.Unlimited and 0 or self:GetTrainingTimeLimit()
  return string.format("{\"1\":%d,\"2\":%d,\"3\":%d,\"4\":%d}", data.nLevelId, nTime, data.bMaxEnergy and 1 or 0, data.bAutoSkill and 1 or 0)
end

function PlayerTrainingData:UploadTrainingEvent(sAction)
  local tab = {}
  table.insert(tab, {
    "training_set",
    self:GetTrainingSetParam()
  })
  table.insert(tab, {
    "action",
    tostring(sAction)
  })
  table.insert(tab, {
    "build_id",
    tostring(self:GetBuildId())
  })
  table.insert(tab, {
    "battle_id",
    tostring(self:GetTrainingData().nLevelId)
  })
  table.insert(tab, {
    "role_id",
    tostring(PlayerData.Base._nPlayerId)
  })
  NovaAPI.UserEventUpload("training", tab)
end

function PlayerTrainingData:ctor()
  self.nBuildId = 0
  self.settingData = nil
end

function PlayerTrainingData:Init()
  self.nBuildId = 0
  self.settingData = nil
end

function PlayerTrainingData:UnInit()
  self.nBuildId = 0
  self.settingData = nil
end

function PlayerTrainingData:BindEvent()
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

function PlayerTrainingData:UnBindEvent()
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

function PlayerTrainingData:SetSelBuildId(nBuildId)
  self.nBuildId = nBuildId
end

function PlayerTrainingData:ConfigureLevel()
  local settingData = self:GetTrainingData()
  local levelCfg = ConfigTable.GetData("TrainingLevel", settingData.nLevelId)
  if not levelCfg then
    return false
  end
  local param = {
    settingData.bMaxEnergy and 1 or 0,
    settingData.bAutoSkill and 1 or 0,
    settingData.nTimeType == AllEnum.TrainingTimeType.Unlimited and 0 or self:GetTrainingTimeLimit()
  }
  CS.AdventureModuleHelper.EnterDynamic(levelCfg.FloorId, self.tbCharId, GameEnum.dynamicLevelType.TrainingDummy, param)
  return true
end

function PlayerTrainingData:TrainingEnter(nBuildId)
  self.nBuildId = nBuildId
  self.tbCharId = {}
  self.tbDiscId = {}
  
  local function GetBuildCallback(data)
    if data == nil then
      return
    end
    self.mapBuildData = data
    for _, v in ipairs(data.tbChar) do
      table.insert(self.tbCharId, v.nTid)
    end
    for _, v in ipairs(data.tbDisc) do
      table.insert(self.tbDiscId, v)
    end
    if not self:ConfigureLevel() then
      return
    end
    self:UploadTrainingEvent("1")
    self:BindEvent()
    NovaAPI.EnterModule("AdventureModuleScene", true, 17)
  end
  
  PlayerData.Build:GetBuildDetailData(GetBuildCallback, nBuildId)
end

function PlayerTrainingData:GetBuildId()
  return self.nBuildId or 0
end

function PlayerTrainingData:SetTrainingData(nLevelId, nTimeType, bAutoSkill, bMaxEnergy)
  self.settingData = {
    nLevelId = nLevelId,
    nTimeType = nTimeType,
    bAutoSkill = bAutoSkill,
    bMaxEnergy = bMaxEnergy
  }
  LocalData.SetPlayerLocalData(SETTINGS_KEY, RapidJson.encode(self.settingData))
end

function PlayerTrainingData:GetTrainingData()
  if self.settingData then
    return self.settingData
  end
  local data = self:GetDefaultTrainingData()
  local saved = decodeJson(LocalData.GetPlayerLocalData(SETTINGS_KEY))
  if type(saved) == "table" then
    if type(saved.nLevelId) == "number" and ConfigTable.GetData("TrainingLevel", saved.nLevelId) then
      data.nLevelId = saved.nLevelId
    end
    local timeType = AllEnum.TrainingTimeType
    if saved.nTimeType == timeType.Unlimited or saved.nTimeType == timeType.Limited then
      data.nTimeType = saved.nTimeType
    end
    if type(saved.bAutoSkill) == "boolean" then
      data.bAutoSkill = saved.bAutoSkill
    end
    if type(saved.bMaxEnergy) == "boolean" then
      data.bMaxEnergy = saved.bMaxEnergy
    end
  end
  self.settingData = data
  return data
end

function PlayerTrainingData:FinishLevel()
  self:UnBindEvent()
  self.mapBuildData = nil
  self.tbCharId = nil
  self.tbDiscId = nil
end

function PlayerTrainingData:SetPersonalPerk()
  if self.mapBuildData ~= nil then
    for nCharId, tbPerk in pairs(self.mapBuildData.tbPotentials) do
      local mapAddLevel = PlayerData.Build:GetBuildEnhancedPotential(self.mapBuildData.nBuildId, nCharId)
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

function PlayerTrainingData:SetDiscInfo()
  local tbDiscInfo = {}
  for k, nDiscId in ipairs(self.mapBuildData.tbDisc) do
    if k <= 3 then
      local discInfo = PlayerData.Build:GetBuildDiscInfoInBuild(self.mapBuildData.nBuildId, nDiscId, self.mapBuildData.tbSecondarySkill)
      table.insert(tbDiscInfo, discInfo)
    end
  end
  safe_call_cs_func(CS.AdventureModuleHelper.SetDiscInfo, tbDiscInfo)
end

function PlayerTrainingData:OnEvent_AdventureModuleEnter()
  EventManager.Hit(EventId.OpenPanel, PanelId.Training, self.tbCharId, self.settingData)
  self:ApplyBattleBuild()
end

function PlayerTrainingData:OnEvent_LoadLevelRefresh()
  local mapAllEft, mapDiscEft, mapNoteEffect, tbNoteInfo = PlayerData.Build:GetBuildAllEft(self.mapBuildData.nBuildId)
  safe_call_cs_func(CS.AdventureModuleHelper.SetNoteInfo, tbNoteInfo)
  UTILS.AddBuildEffect(mapAllEft, mapDiscEft, mapNoteEffect)
end

function PlayerTrainingData:ApplyBattleBuild()
  self:SetPersonalPerk()
  self:SetDiscInfo()
  for idx, nCharId in ipairs(self.tbCharId) do
    local stActorInfo = self:CalCharFixedEffect(nCharId, idx == 1, self.tbDiscId)
    safe_call_cs_func(CS.AdventureModuleHelper.SetActorAttribute, nCharId, stActorInfo)
  end
end

function PlayerTrainingData:CalCharFixedEffect(nCharId, bMainChar, tbDiscId)
  local stActorInfo = CS.Lua2CSharpInfo_CharAttribute()
  PlayerData.Build:CalBuildCharacterAttrBattle(self.mapBuildData.nBuildId, nCharId, nil, stActorInfo, bMainChar, tbDiscId)
  return stActorInfo
end

return PlayerTrainingData
