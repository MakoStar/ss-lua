local InfinitySeasonTowerActCtrl = class("InfinitySeasonTowerActCtrl", BaseCtrl)
local ClientManager = CS.ClientManager.Instance
InfinitySeasonTowerActCtrl._mapNodeConfig = {
  txtTime = {sComponentName = "TMP_Text"},
  btnActDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Detail"
  },
  txtBtnActDetail = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Btn_Detail"
  },
  txtDetail = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_SeaonTower_Des"
  },
  txtTips = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_SeasonTower_Tip"
  },
  btnGo = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Go"
  },
  txtBtnGo = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_TowerAllOpen_Go"
  },
  imgRemaineTime = {}
}
InfinitySeasonTowerActCtrl._mapEventConfig = {}

function InfinitySeasonTowerActCtrl:InitActData(actData)
  self.actData = actData
  self.nActId = actData:GetActId()
  self:StartActTimer()
end

function InfinitySeasonTowerActCtrl:ClearActivity()
end

function InfinitySeasonTowerActCtrl:GetTimeStr(nRemainTime)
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

function InfinitySeasonTowerActCtrl:StartActTimer()
  if self.timer ~= nil then
    self.timer:Cancel()
    self.timer = nil
  end
  local nStartTime = self.actData:GetActOpenTime()
  local nEndTime = self.actData:GetActEndTime()
  self.isTimeVisible = self._mapNode.imgRemaineTime.gameObject.activeSelf
  
  local function refreshTime()
    local nCurTime = ClientManager.serverTimeStamp
    local sTime = ""
    local IsTimeVisible = true
    local nRemainTime = 0
    if nCurTime >= nStartTime and nCurTime < nEndTime then
      nRemainTime = math.max(nEndTime - nCurTime, 0)
      sTime = self:GetTimeStr(nRemainTime)
    else
      nRemainTime = math.max(nEndTime - nCurTime, 0)
      sTime = self:GetTimeStr(nRemainTime)
    end
    if nRemainTime <= 0 then
      IsTimeVisible = false
      if self.timer ~= nil then
        self.timer:Cancel()
        self.timer = nil
      end
    end
    if self.isTimeVisible ~= IsTimeVisible then
      self._mapNode.imgRemaineTime.gameObject:SetActive(IsTimeVisible)
    end
    NovaAPI.SetTMPText(self._mapNode.txtTime, sTime)
  end
  
  refreshTime()
  self.timer = self:AddTimer(0, 1, refreshTime, true, true, true)
end

function InfinitySeasonTowerActCtrl:OnBtnClick_Detail()
  local msg = {
    nType = AllEnum.MessageBox.Desc,
    sContent = ConfigTable.GetUIText("Activity_InfinitySeasonTower_Des"),
    sTitle = ConfigTable.GetUIText("Activity_Btn_Detail")
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function InfinitySeasonTowerActCtrl:OnBtnClick_Go()
  local nEndTime = self.actData:GetActEndTime()
  local nCurTime = ClientManager.serverTimeStamp
  if nEndTime < nCurTime then
    return
  end
  local bPlayCond = self.actData:CheckActJumpCond(true)
  if not bPlayCond then
    return
  end
  
  local function callback()
    if PlayerData.InfinityTower:CheckTowerUnLock(8, ConfigTable.GetConfigNumber("InfinityTowerSeasonPrevLevelId")) then
      EventManager.Hit(EventId.OpenPanel, PanelId.InfinityTowerSelectTower, 8)
    else
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("InfinityTower_Season_Not_Unlock"))
    end
  end
  
  PlayerData.InfinityTower:GetITInfoReq(callback)
end

return InfinitySeasonTowerActCtrl
