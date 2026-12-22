local PlayerHandbookData = class("PlayerHandbookData")
local GameResourceLoader = require("Game.Common.Resource.GameResourceLoader")
local femaleSurfix = "_FP"
local maleSurfix = "_MP"
local HandbookSkinData = require("GameCore.Data.DataClass.HandBookData.HandbookSkinData")
local HandbookDiscData = require("GameCore.Data.DataClass.HandBookData.HandbookDiscData")
local HandbookPlotData = require("GameCore.Data.DataClass.HandBookData.HandbookPlotData")
local HandbookStorySetData = require("GameCore.Data.DataClass.HandBookData.HandbookStorySetData")
local HandbookDormFurnitureData = require("GameCore.Data.DataClass.HandBookData.HandbookDormFurnitureData")
local HandbookDormSkinData = require("GameCore.Data.DataClass.HandBookData.HandbookDormSkinData")
local HandbookDormSceneData = require("GameCore.Data.DataClass.HandBookData.HandbookDormSceneData")
local HandbookStoryReviewData = require("GameCore.Data.DataClass.HandBookData.HandbookStoryReviewData")
local HandbookBGMPlayerData = require("GameCore.Data.DataClass.HandBookData.HandbookBGMPlayerData")

function PlayerHandbookData:ParseBitMapData(bitMap)
  local bitMapData = {}
  for k, v in ipairs(bitMap) do
    for i = 1, 64 do
      bitMapData[(k - 1) * 64 + i] = v & 1 << i - 1 ~= 0 and 1 or 0
    end
  end
  return bitMapData
end

function PlayerHandbookData:Init()
  self.tbHandbookMsgData = {}
  self.tbHandbookData = {}
  self.tbHandbookCfgData = {}
  self:InitHandbookTableData()
end

function PlayerHandbookData:InitHandbookTableData()
  local function func_ForEach(line)
    local handbookData = self:CreateHandbook(line.Type, line.Id, 0)
    
    self.tbHandbookData[line.Id] = handbookData
    if nil == self.tbHandbookCfgData[line.Type] then
      self.tbHandbookCfgData[line.Type] = {}
    end
    self.tbHandbookCfgData[line.Type][line.Index] = line.Id
  end
  
  ForEachTableLine(DataTable.Handbook, func_ForEach)
end

function PlayerHandbookData:CreateHandbook(type, id, unlock)
  local handbookData
  if type == GameEnum.handbookType.SKIN then
    handbookData = HandbookSkinData.new(id, unlock)
  elseif type == GameEnum.handbookType.OUTFIT then
    handbookData = HandbookDiscData.new(id, unlock)
  elseif type == GameEnum.handbookType.PLOT then
    handbookData = HandbookPlotData.new(id, unlock)
  elseif type == GameEnum.handbookType.CG then
  elseif type == GameEnum.handbookType.StorySet then
    handbookData = HandbookStorySetData.new(id, unlock)
  elseif type == GameEnum.handbookType.DormFurniture then
    handbookData = HandbookDormFurnitureData.new(id, unlock)
  elseif type == GameEnum.handbookType.DormSkin then
    handbookData = HandbookDormSkinData.new(id, unlock)
  elseif type == GameEnum.handbookType.DormScene then
    handbookData = HandbookDormSceneData.new(id, unlock)
  elseif type == GameEnum.handbookType.StoryReview then
    handbookData = HandbookStoryReviewData.new(id, unlock)
  elseif type == GameEnum.handbookType.BGMPlayer then
    handbookData = HandbookBGMPlayerData.new(id, unlock)
  end
  return handbookData
end

function PlayerHandbookData:UpdateHandbook(msgData)
  local tbLastData = self.tbHandbookMsgData[msgData.Type] or {}
  local tbData = UTILS.ParseByteString(msgData.Data)
  local tbUpdateType = {}
  local nByteTableLength = #tbData
  local n64Count = math.ceil(nByteTableLength / 8)
  for j = 1, n64Count do
    for i = 1, 64 do
      local nIndex = (j - 1) * 64 + i
      local lastResult = UTILS.IsBitSet(tbLastData, nIndex)
      local curResult = UTILS.IsBitSet(tbData, nIndex)
      if lastResult ~= curResult and nil ~= self.tbHandbookCfgData[msgData.Type] then
        local id = self.tbHandbookCfgData[msgData.Type][nIndex]
        if id ~= nil then
          table.insert(tbUpdateType, msgData.Type)
          if nil == self.tbHandbookData[id] then
            local handbookData = self:CreateHandbook(msgData.Type, id, 1)
            self.tbHandbookData[id] = handbookData
          else
            self.tbHandbookData[id]:UpdateUnlockState(1)
          end
        end
      end
    end
  end
  self.tbHandbookMsgData[msgData.Type] = tbData
  return tbUpdateType
end

function PlayerHandbookData:CacheHandbookData(mapMsgData)
  for _, v in pairs(mapMsgData) do
    self:UpdateHandbook(v)
  end
  self:UpdateSkinData()
  self:UpdateDormSkinData()
  self:UpdateDormSceneData()
end

function PlayerHandbookData:UpdateHandbookData(msgData)
  local tbUpdateType = self:UpdateHandbook(msgData)
  self:UpdateSkinData()
  if table.indexof(tbUpdateType, GameEnum.handbookType.DormSkin) > 0 then
    self:UpdateDormSkinData()
  end
  if 0 < table.indexof(tbUpdateType, GameEnum.handbookType.DormScene) then
    self:UpdateDormSceneData()
  end
end

function PlayerHandbookData:UpdateSkinData()
  local tbSkinHandbook = self:GetUnlockHandbookByType(GameEnum.handbookType.SKIN)
  local tbSkinCfgData = self.tbHandbookCfgData[GameEnum.handbookType.SKIN]
  if nil ~= tbSkinCfgData then
    for idx, id in pairs(tbSkinCfgData) do
      local cfgData = ConfigTable.GetData("Handbook", id)
      local nUnlock = nil ~= tbSkinHandbook[id] and 1 or 0
      PlayerData.CharSkin:UpdateSkinData(cfgData.SkinId, id, nUnlock)
    end
  end
end

function PlayerHandbookData:UpdateDormSkinData()
  local tbSkinHandbook = self:GetUnlockHandbookByType(GameEnum.handbookType.DormSkin)
  local tbSkinCfgData = self.tbHandbookCfgData[GameEnum.handbookType.DormSkin]
  if nil ~= tbSkinCfgData then
    for idx, id in pairs(tbSkinCfgData) do
      local cfgData = ConfigTable.GetData("Handbook", id)
      local nUnlock = nil ~= tbSkinHandbook[id] and 1 or 0
      PlayerData.PlayerDormData:UpdateSkinData(cfgData.SkinId, nUnlock)
    end
  end
end

function PlayerHandbookData:UpdateDormSceneData()
  local tbSkinHandbook = self:GetUnlockHandbookByType(GameEnum.handbookType.DormScene)
  local tbSkinCfgData = self.tbHandbookCfgData[GameEnum.handbookType.DormScene]
  if nil ~= tbSkinCfgData then
    for idx, id in pairs(tbSkinCfgData) do
      local cfgData = ConfigTable.GetData("Handbook", id)
      local nUnlock = nil ~= tbSkinHandbook[id] and tbSkinHandbook[id].nUnlock or 0
      PlayerData.PlayerDormData:UpdateSceneData(cfgData.Id, nUnlock)
    end
  end
end

function PlayerHandbookData:GetUnlockHandbookByType(typeParam)
  local tbType = {}
  if type(typeParam) ~= "table" then
    table.insert(tbType, typeParam)
  else
    tbType = typeParam
  end
  local tbDataList = {}
  for _, v in pairs(self.tbHandbookData) do
    for _, nType in ipairs(tbType) do
      if v:GetType() == nType and v:CheckUnlock() then
        tbDataList[v:GetId()] = v
      end
    end
  end
  return tbDataList
end

function PlayerHandbookData:GetHandbookDataById(id)
  return self.tbHandbookData[id]
end

function PlayerHandbookData:GetAllHandbookData()
  return self.tbHandbookData
end

function PlayerHandbookData:CheckHandbookUnlock(id)
  local handbookData = self:GetHandbookDataById(id)
  if nil == handbookData then
    return false
  end
  return handbookData:CheckUnlock()
end

function PlayerHandbookData:GetTempHandbookDataById(id)
  local cfgData = ConfigTable.GetData("Handbook", id)
  if nil == cfgData then
    printError("Get Handbook data fail!!! id = " .. id)
    return self:GetTempHandbookDataById(410301)
  end
  local data = self:CreateHandbook(cfgData.Type, id, 1)
  return data
end

function PlayerHandbookData:GetBoardCharList()
  local tbCharList = {}
  local tbUnlockSkinList = self:GetUnlockHandbookByType(GameEnum.handbookType.SKIN)
  if nil ~= tbUnlockSkinList then
    for id, data in pairs(tbUnlockSkinList) do
      local charId = data:GetCharId()
      if nil == tbCharList[charId] then
        tbCharList[charId] = {}
      end
      table.insert(tbCharList[charId], data)
    end
  end
  return tbCharList
end

function PlayerHandbookData:GetPlotResourcePath(nId)
  local bSecDiff = false
  local mapCfg = ConfigTable.GetData("MainScreenCG", nId)
  if mapCfg ~= nil then
    local sFemale = Settings.AB_ROOT_PATH .. mapCfg.FullScreenImg .. femaleSurfix .. ".png"
    local sMale = Settings.AB_ROOT_PATH .. mapCfg.FullScreenImg .. maleSurfix .. ".png"
    if GameResourceLoader.ExistsAsset(sFemale) or GameResourceLoader.ExistsAsset(sMale) then
      bSecDiff = true
    end
  end
  local sSurfix = ""
  if bSecDiff then
    local bIsMale = PlayerData.Base:GetPlayerSex()
    sSurfix = bIsMale and maleSurfix or femaleSurfix
  end
  local tbResourcePath = {
    FullScreenImg = mapCfg.FullScreenImg .. sSurfix,
    ListImg = mapCfg.ListImg .. sSurfix,
    Icon = mapCfg.Icon .. sSurfix
  }
  return tbResourcePath
end

function PlayerHandbookData:GetBGM()
  local mapData = {}
  local nHandbookType = GameEnum.handbookType.BGMPlayer
  local map_Index_Id = self.tbHandbookCfgData[nHandbookType]
  if type(map_Index_Id) == "table" then
    for nIndex, nId in pairs(map_Index_Id) do
      local handbookData = self.tbHandbookData[nId]
      if type(handbookData) == "table" then
        mapData[nId] = handbookData
      end
    end
  end
  return mapData
end

return PlayerHandbookData
