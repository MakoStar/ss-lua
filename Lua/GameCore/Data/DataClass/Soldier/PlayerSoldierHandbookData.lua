local ConfigData = require("GameCore.Data.ConfigData")
local PlayerSoldierHandbookData = class("PlayerSoldierHandbookData")
local nHandbookType = {
  End = 1,
  Equip = 2,
  Item = 3
}

function PlayerSoldierHandbookData:ctor()
end

function PlayerSoldierHandbookData:InitData()
  self.tbEndingData = {}
  self.tbEquipData = {}
  self.tbItemData = {}
  self.tbHandbookConfigData = {}
  self.tbHandbookMsgData = {}
end

function PlayerSoldierHandbookData:CacheHandbookConfig(nSeasonId)
  nSeasonId = nSeasonId or PlayerData.SoldierData:GetCurSelectSeasonId()
  local seasonConfig = ConfigTable.GetData("SoldierSeason", nSeasonId)
  if seasonConfig == nil then
    return
  end
  self.tbHandbookConfigData[nHandbookType.Equip] = {}
  
  local function func_ForEach_SoldierEquipment(mapLine)
    if seasonConfig.EquipGroupId == mapLine.GroupId then
      self.tbHandbookConfigData[nHandbookType.Equip][mapLine.Index] = mapLine.Id
    end
  end
  
  ForEachTableLine(DataTable.SoldierEquipment, func_ForEach_SoldierEquipment)
  self.tbHandbookConfigData[nHandbookType.Item] = {}
  
  local function func_ForEach_SoldierItem(mapLine)
    if seasonConfig.SpecialItemGroupId == mapLine.GroupId then
      self.tbHandbookConfigData[nHandbookType.Item][mapLine.Index] = mapLine.Id
    end
  end
  
  ForEachTableLine(DataTable.SoldierSpecialItem, func_ForEach_SoldierItem)
  self.tbHandbookConfigData[nHandbookType.End] = {}
  
  local function func_ForEach_SoldierEnding(mapLine)
    if mapLine.SeasonId == nSeasonId then
      self.tbHandbookConfigData[nHandbookType.End][mapLine.Index] = mapLine.Id
    end
  end
  
  ForEachTableLine(DataTable.SoldierEndingPlan, func_ForEach_SoldierEnding)
end

function PlayerSoldierHandbookData:UpdateHandbookData(nType, dataBytes)
  if type(dataBytes) ~= "string" then
    return
  end
  local tbLastData = self.tbHandbookMsgData[nType] or {}
  local tbData = UTILS.ParseByteString(dataBytes)
  local nByteTableLength = #tbData
  local n64Count = math.ceil(nByteTableLength / 8)
  for j = 1, n64Count do
    for i = 1, 64 do
      local nIndex = (j - 1) * 64 + i
      local lastResult = UTILS.IsBitSet(tbLastData, nIndex)
      local curResult = UTILS.IsBitSet(tbData, nIndex)
      if lastResult ~= curResult then
        local nId = self.tbHandbookConfigData[nType][nIndex]
        if nId ~= nil then
          if nType == nHandbookType.Equip then
            self.tbEquipData[nId] = true
          elseif nType == nHandbookType.Item then
            self.tbItemData[nId] = true
          elseif nType == nHandbookType.End then
            self.tbEndingData[nId] = true
          end
        end
      end
    end
  end
  self.tbHandbookMsgData[nType] = tbData
end

function PlayerSoldierHandbookData:CheckEquipUnlock(nEquipId)
  if self.tbEquipData[nEquipId] == nil then
    return false
  end
  return true
end

function PlayerSoldierHandbookData:UnlockEquip(tbEquipId)
  for _, nEquipId in ipairs(tbEquipId) do
    self.tbEquipData[nEquipId] = true
  end
end

function PlayerSoldierHandbookData:CheckItemUnlock(nItemId)
  if self.tbItemData[nItemId] == nil then
    return false
  end
  return true
end

function PlayerSoldierHandbookData:UnlockItem(tbItemId)
  for _, nItemId in ipairs(tbItemId) do
    self.tbItemData[nItemId] = true
  end
end

function PlayerSoldierHandbookData:CheckEndingUnlock(nEndingId)
  local cfg = ConfigTable.GetData("SoldierEndingPlan", nEndingId)
  if cfg == nil then
    return false
  end
  local nSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  if nSeasonId ~= cfg.SeasonId then
    return false
  end
  if self.tbEndingData[nEndingId] == nil then
    return false
  end
  return true
end

function PlayerSoldierHandbookData:UnlockEnding(nEndingId)
  if nEndingId == 0 then
    return
  end
  if self.tbEndingData[nEndingId] == true then
    return
  end
  self.tbEndingData[nEndingId] = true
end

return PlayerSoldierHandbookData
