local ActivityDataBase = require("GameCore.Data.DataClass.Activity.ActivityDataBase")
local LocalData = require("GameCore.Data.LocalData")
local GingerbreadData = class("GingerbreadData", ActivityDataBase)

function GingerbreadData:Init()
  self.bIsFirst = true
  self:AddListeners()
end

function GingerbreadData:AddListeners()
end

function GingerbreadData:RefreshGingerbreadActData(actId, msgData)
  self:Init()
  self.nActId = actId
  local sKey = tostring(self.nActId) .. "IsFirst"
  self.bIsFirst = LocalData.GetPlayerLocalData(sKey)
  if self.bIsFirst == nil then
    self.bIsFirst = true
  end
  self.config = ConfigTable.GetData("GingerbreadControl", self.nActId)
  self.nItemId = self.config.ItemId
  self.nScore = 0
end

function GingerbreadData:UpdateGingerbreadData(nPos, nState, nCookieId)
  self.tbCookieData[nPos] = {nState = nState, nCookieId = nCookieId}
end

function GingerbreadData:GetGingerbreadData()
  return self.tbCookieData
end

function GingerbreadData:GetIsFirstIn()
  return self.bIsFirst
end

function GingerbreadData:SetIsFirstIn()
  self.bIsFirst = false
  local sKey = tostring(self.nActId) .. "IsFirst"
  LocalData.SetPlayerLocalData(sKey, self.bIsFirst)
end

function GingerbreadData:AddScore(addValue)
  self.nScore = self.nScore + addValue
  self:UpdateTargetScore()
  EventManager.Hit("GingerbreadUpdateScore", self.nScore)
end

function GingerbreadData:UpdateTargetScore()
  local tbTargetScore = self.config.TargetScoreList
  for i = 1, #tbTargetScore do
    if self.nScore < tbTargetScore[i] then
      self.nTargetScore = tbTargetScore[i]
      break
    end
    if i == #tbTargetScore and self.nScore >= tbTargetScore[i] then
      self.nTargetScore = 0
      break
    end
  end
end

function GingerbreadData:GetTargetScore()
  return self.nTargetScore
end

function GingerbreadData:GetScore()
  return self.nScore
end

function GingerbreadData:GetItemId()
  return self.nItemId
end

function GingerbreadData:GetItemCount(...)
  return PlayerData.Item:GetItemCountByID(self.nItemId)
end

function GingerbreadData:UpdateItem(...)
  EventManager.Hit("GingerbreadItemUpdate", PlayerData.Item:GetItemCountByID(self.nItemId))
end

function GingerbreadData:UseItem(nDataIndex)
  local nItemCount = PlayerData.Item:GetItemCountByID(self.nItemId)
  if nItemCount <= 0 then
    return false
  end
  local data = self.tbCookieData[nDataIndex]
  if data ~= nil then
    if data.nState ~= AllEnum.GingerbreadState.Empty then
      return false
    else
      self:RequestUseItem(nDataIndex)
      return true
    end
  end
  return false
end

function GingerbreadData:GetCookieCount(nId)
  if self.tbHandbookCookie[nId] == nil then
    return 0
  end
  return self.tbHandbookCookie[nId]
end

function GingerbreadData:EnterGame(callback)
  local function msgCb(_, msgData)
    self.nScore = msgData.Score
    
    self:UpdateTargetScore()
    self.tbCookieData = {}
    for _, v in ipairs(msgData.Plate) do
      for j, w in ipairs(v.BreadItem) do
        local nState = w.State == 0 and AllEnum.GingerbreadState.Empty or AllEnum.GingerbreadState.Cooked
        self:UpdateGingerbreadData((v.Id - 1) * 9 + j, nState, w.State)
      end
    end
    self.tbHandbookCookie = {}
    for _, v in ipairs(msgData.Book) do
      self.tbHandbookCookie[v.Id] = v.Count
    end
    callback()
  end
end

function GingerbreadData:RequestUseItem(nDataIndex)
  local nIndex = (nDataIndex - 1) // 9 + 1
  local nIndexInPlate = (nDataIndex - 1) % 9 + 1
  
  local function callback(_, msgData)
    if nIndex ~= msgData.Plate then
      print("GingerbreadData: nIndex ~= msgData.Plate", nIndex, msgData.Plate)
    end
    if msgData.BreadItem.Idx ~= nIndexInPlate then
      print("GingerbreadData: msgData.BreadItem.Idx ~= nIndexInPlate", msgData.BreadItem.Idx, nIndexInPlate)
    end
    local nCookieId = msgData.BreadItem.State
    if nCookieId == 0 then
      print("GingerbreadData: nCookieId == 0", nDataIndex, nIndexInPlate)
    end
    self:UpdateGingerbreadData(nDataIndex, AllEnum.GingerbreadState.Cooked, nCookieId)
    EventManager.Hit("Gingerbread_UseItemSuccess", nDataIndex, nCookieId)
  end
end

function GingerbreadData:GetCookie(nDataIndex, tbList)
  local data = self.tbCookieData[nDataIndex]
  if data ~= nil then
    if data.nState ~= AllEnum.GingerbreadState.Cooked then
      return
    end
    self:RequestGetCookie(nDataIndex, tbList)
  end
end

function GingerbreadData:RequestGetCookie(nDataIndex, tbList)
  local nIndex = (nDataIndex - 1) // 9 + 1
  local tbIndexInPlate = {}
  for i, v in ipairs(tbList) do
    tbIndexInPlate[i] = (v - 1) % 9 + 1
  end
  
  local function callback(_, msgData)
    for _, v in ipairs(msgData.Plate.BreadItem) do
      local nState = v.State == 0 and AllEnum.GingerbreadState.Empty or AllEnum.GingerbreadState.Cooked
      self:UpdateGingerbreadData((msgData.Plate.Id - 1) * 9 + v.Idx, nState, v.State)
    end
    for _, v in ipairs(msgData.Book) do
      self.tbHandbookCookie[v.Id] = v.Count
    end
    local nBaseScore = msgData.BasicScore
    local sFac = msgData.MultNum
    EventManager.Hit("Gingerbread_GetCookieSuccess", nBaseScore, sFac, tbList)
    self:AddScore(msgData.TotalScore)
  end
end

return GingerbreadData
