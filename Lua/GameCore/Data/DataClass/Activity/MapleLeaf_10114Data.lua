local ActivityGroupDataBase = require("GameCore.Data.DataClass.Activity.ActivityGroupDataBase")
local MapleLeaf_10114Data = class("MapleLeaf_10114Data", ActivityGroupDataBase)

function MapleLeaf_10114Data:Init()
  self._bPlayedCG = false
  self:ParseActivity()
end

function MapleLeaf_10114Data:RefreshActivityData(mapActGroupData)
  ActivityGroupDataBase.RefreshActivityData(self, mapActGroupData)
  self:ParseActivity()
end

function MapleLeaf_10114Data:ParseActivity()
  self.tbAllActivity = {}
  self.actGroupConfig = self:GetActGroupCfgData()
  self._nCGActivityId = 0
  self._sCGPath = ""
  local tbEntrance = decodeJson(self.actGroupConfig.Enter)
  if tbEntrance == nil then
    printError("ActivityGroup Enter json is nil for id: " .. tostring(self.nActGroupId))
    return
  end
  for _, tbActivity in pairs(tbEntrance) do
    table.insert(self.tbAllActivity, {
      ActivityId = tbActivity[1],
      Index = tbActivity[2],
      PanelId = tbActivity[3]
    })
  end
  local sCG = self.actGroupConfig.CG
  if sCG ~= nil and sCG ~= "" then
    local tbCG = decodeJson(sCG)
    if tbCG ~= nil and 2 <= #tbCG then
      self._nCGActivityId = tonumber(tbCG[1]) or 0
      self._sCGPath = tbCG[2]
    end
  end
end

function MapleLeaf_10114Data:GetActivityDataByIndex(nIndex)
  for _, tbActivity in pairs(self.tbAllActivity) do
    if tbActivity.Index == nIndex then
      return tbActivity
    end
  end
end

function MapleLeaf_10114Data:IsActivityInActivityGroup(nActivityId)
  if self:GetActivityDataByActivityId(nActivityId) ~= nil then
    return true, self.nActGroupId
  end
  return false
end

function MapleLeaf_10114Data:GetActivityGroupCGPlayed()
  return self._nCGActivityId <= 0 or self._bPlayedCG or PlayerData.Activity:IsCGPlayed(self._nCGActivityId)
end

function MapleLeaf_10114Data:PlayCG()
  if not self:GetActivityGroupCGPlayed() then
    self:SendMsg_CG_READ(self._nCGActivityId)
  end
end

function MapleLeaf_10114Data:SendMsg_CG_READ(nActivityId)
  HttpNetHandler.SendMsg(NetMsgId.Id.activity_cg_read_req, {nActivityId}, nil, function()
    self._bPlayedCG = true
  end)
end

return MapleLeaf_10114Data
