local InfinityTowerSelectTowerSeasonItem = class("InfinityTowerSelectTowerSeasonItem", BaseCtrl)
local texNameColor = {
  Color(0.8901960784313725, 0.8901960784313725, 0.8901960784313725, 1),
  Color(0.611764705882353, 0.611764705882353, 0.611764705882353, 1)
}
local SEASON_TOWER_ID = 8
InfinityTowerSelectTowerSeasonItem._mapNodeConfig = {
  tex_Name = {sComponentName = "TMP_Text"},
  bg_1 = {sComponentName = "Image"},
  obj_UnLock = {},
  tex_UnLock = {sComponentName = "TMP_Text"},
  obj_New = {},
  obj_LastTime = {},
  redDotSeason = {},
  tex_New = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_SeasonNew"
  }
}
InfinityTowerSelectTowerSeasonItem._mapEventConfig = {}

function InfinityTowerSelectTowerSeasonItem:InitSeasonMsg()
  self._mapNode.obj_UnLock:SetActive(false)
  self.towerId = SEASON_TOWER_ID
  local sPath = "Icon/MapChallenge/zs_infinitytower_lspic_0" .. self.towerId - 1
  NovaAPI.SetImageSprite(self._mapNode.bg_1, Settings.AB_ROOT_PATH .. sPath .. ".png")
  local seasonData = ConfigTable.GetData("InfinityTower", self.towerId)
  NovaAPI.SetTMPText(self._mapNode.tex_Name, seasonData.Name)
  PlayerData.InfinityTower:HandleSeasonControl()
  self.seasonId = PlayerData.InfinityTower:GetCurrentSeasonId()
  local seasonControlData = self.seasonId > 0 and ConfigTable.GetData("InfinityTowerSeasonControl", self.seasonId) or nil
  local bShowLastTime = false
  if seasonControlData ~= nil then
    local nRemindSec = ConfigTable.GetConfigNumber("InfinityTowerSeasonEndRemindTime") * 3600
    local nEndTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(seasonControlData.EndTime)
    bShowLastTime = nEndTime < CS.ClientManager.Instance.serverTimeStamp + nRemindSec
  end
  self._mapNode.obj_LastTime:SetActive(bShowLastTime)
  local prevLevelId = ConfigTable.GetConfigNumber("InfinityTowerSeasonPrevLevelId")
  local isUnLock = PlayerData.InfinityTower:CheckTowerUnLock(self.towerId, prevLevelId)
  local isOpen = isUnLock and 0 < PlayerData.InfinityTower:GetOpenSeasonCount()
  self._mapNode.obj_New:SetActive(self.seasonId ~= 0 and isUnLock)
  self._mapNode.tex_Name.gameObject:SetActive(isUnLock)
  if isOpen then
    NovaAPI.SetTMPColor(self._mapNode.tex_Name, texNameColor[1])
    NovaAPI.SetImageColor(self._mapNode.bg_1, Color(1, 1, 1, 1))
  else
    self._mapNode.obj_UnLock:SetActive(true)
    if not isUnLock then
      local prevLvData = ConfigTable.GetData("InfinityTowerLevel", prevLevelId)
      NovaAPI.SetTMPText(self._mapNode.tex_UnLock, orderedFormat(ConfigTable.GetUIText("InfinityTower_Lock"), prevLvData.Name))
    else
      NovaAPI.SetTMPText(self._mapNode.tex_UnLock, ConfigTable.GetUIText("InfinityTower_OpenNone"))
    end
    NovaAPI.SetTMPColor(self._mapNode.tex_Name, texNameColor[2])
    NovaAPI.SetImageColor(self._mapNode.bg_1, Color(1, 1, 1, 0.5))
  end
  local btn = self.gameObject:GetComponent("UIButton")
  btn.onClick:RemoveAllListeners()
  
  local function clickCb()
    if not isUnLock then
      local strTips = orderedFormat(ConfigTable.GetUIText("InfinityTower_LockTips"), seasonData.Name)
      EventManager.Hit(EventId.OpenMessageBox, strTips)
      return
    elseif not isOpen then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("InfinityTower_OpenNone"))
      return
    end
    EventManager.Hit("Infinity_Select_Tower", self.towerId, true, true)
  end
  
  btn.onClick:AddListener(clickCb)
end

function InfinityTowerSelectTowerSeasonItem:OnDisable()
end

return InfinityTowerSelectTowerSeasonItem
