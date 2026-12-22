local BaseCtrl = require("GameCore.UI.BaseCtrl")
local ActivityXmasSuspect_20105PopUpCtrl = class("ActivityXmasSuspect_20105PopUpCtrl", BaseCtrl)
local TimerManager = require("GameCore.Timer.TimerManager")
local LocalData = require("GameCore.Data.LocalData")
local ClientManager = CS.ClientManager.Instance
ActivityXmasSuspect_20105PopUpCtrl._mapNodeConfig = {
  goContent = {
    sNodeName = "---Common---"
  },
  btnGo = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Goto"
  },
  txtBtnGo = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_PopUp_Goto"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnCloseFullscreen = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  txtDate = {sComponentName = "TMP_Text"},
  txtTime = {sComponentName = "TMP_Text"},
  btnDontShow = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_DontShowAgain"
  },
  imgDontShow1 = {},
  imgDontShow2 = {},
  txtDontShow = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_DontShow_PopUp_Again"
  }
}
ActivityXmasSuspect_20105PopUpCtrl._mapEventConfig = {}

function ActivityXmasSuspect_20105PopUpCtrl:ShowPopUp(nActId, callback, nIndex)
  self._nPopUpIndex = nIndex
  self._bDontShowAgain = LocalData.GetPlayerLocalData("Act_PopUp_DontShow" .. nActId) == true
  self._bClosing = false
  self._nCurActId = nActId
  self._fnCallback = callback
  self._tbActGroupConfig = ConfigTable.GetData("ActivityGroup", self._nCurActId)
  self._nOpenTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(self._tbActGroupConfig.StartTime)
  self._nEndTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(self._tbActGroupConfig.EndTime)
  self:RefreshTimeout()
  self:RefreshDate()
  if nil == self._objRemainTimer then
    self._objRemainTimer = self:AddTimer(0, 1, "RefreshTimeout", true, true, true)
  end
  self._mapNode.imgDontShow1:SetActive(not self._bDontShowAgain)
  self._mapNode.imgDontShow2:SetActive(self._bDontShowAgain)
  self._objAnimator = self.gameObject:GetComponent("Animator")
  self:PlayOpenAnim()
end

function ActivityXmasSuspect_20105PopUpCtrl:PlayOpenAnim()
  if self._objAnimator then
    self._objAnimator:Play("open", 0, 0)
  end
end

function ActivityXmasSuspect_20105PopUpCtrl:RefreshDate()
  local nOpenMonth = tonumber(os.date("%m", self._nOpenTime))
  local nOpenDay = tonumber(os.date("%d", self._nOpenTime))
  local nEndMonth = tonumber(os.date("%m", self._nEndTime))
  local nEndDay = tonumber(os.date("%d", self._nEndTime))
  local sOpenDay = string.format("%d", nOpenDay)
  local sEndDay = string.format("%d", nEndDay)
  local sDate = string.format("%s/%s ~ %s/%s", nOpenMonth, sOpenDay, nEndMonth, sEndDay)
  NovaAPI.SetTMPText(self._mapNode.txtDate, sDate)
end

function ActivityXmasSuspect_20105PopUpCtrl:RefreshTimeout()
  local _nEndTime = self._nEndTime
  local nCurTime = ClientManager.serverTimeStamp
  local nRemainTime = _nEndTime - nCurTime
  if nRemainTime <= 0 then
    if self._objRemainTimer ~= nil then
      TimerManager.Remove(self._objRemainTimer)
      self._objRemainTimer = nil
    end
    NovaAPI.SetTMPText(self._mapNode.txtTime, ConfigTable.GetUIText("Activity_End"))
    return
  end
  local sTimeStr = ""
  if nRemainTime <= 60 then
    local nSecond = math.floor(nRemainTime)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Sec") or "", nSecond)
  elseif 60 < nRemainTime and nRemainTime <= 3600 then
    local nMinute = math.floor(nRemainTime / 60)
    local nSecond = math.floor(nRemainTime - nMinute * 60)
    if nSecond == 0 then
      nMinute = nMinute - 1
      nSecond = 60
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Min") or "", nMinute, nSecond)
  elseif 3600 < nRemainTime and nRemainTime <= 86400 then
    local nHour = math.floor(nRemainTime / 3600)
    local nMinute = math.floor((nRemainTime - nHour * 3600) / 60)
    if nMinute == 0 then
      nHour = nHour - 1
      nMinute = 60
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Hour") or "", nHour, nMinute)
  elseif 86400 < nRemainTime then
    local nDay = math.floor(nRemainTime / 86400)
    local nHour = math.floor((nRemainTime - nDay * 86400) / 3600)
    if nHour == 0 then
      nDay = nDay - 1
      nHour = 24
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Day") or "", nDay, nHour)
  end
  NovaAPI.SetTMPText(self._mapNode.txtTime, sTimeStr)
end

function ActivityXmasSuspect_20105PopUpCtrl:OnBtnClick_DontShowAgain()
  self._bDontShowAgain = not self._bDontShowAgain
  self._mapNode.imgDontShow1:SetActive(not self._bDontShowAgain)
  self._mapNode.imgDontShow2:SetActive(self._bDontShowAgain)
  LocalData.SetPlayerLocalData("Act_PopUp_DontShow" .. self._nCurActId, self._bDontShowAgain)
end

function ActivityXmasSuspect_20105PopUpCtrl:OnPreExit()
  self._objRemainTimer = nil
  self._bClosing = false
end

function ActivityXmasSuspect_20105PopUpCtrl:OnBtnClick_Close()
  if self._bClosing then
    return
  end
  self._bClosing = true
  if self._objAnimator ~= nil then
    self._objAnimator:Play("close")
  end
  self:AddTimer(1, 0.2, function()
    if self._fnCallback ~= nil then
      self._fnCallback()
    end
  end, true, true, true)
end

function ActivityXmasSuspect_20105PopUpCtrl:OnBtnClick_Goto()
  if self._bClosing or self._nCurActId == nil then
    return
  end
  self._bClosing = true
  if self._objAnimator ~= nil then
    self._objAnimator:Play("close")
  end
  self:AddTimer(1, 0.2, function()
    local objActData = PlayerData.Activity:GetActivityGroupDataById(self._nCurActId)
    if self._nEndTime <= ClientManager.serverTimeStamp or objActData == nil then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Activity_Invalid_Tip_3"))
      if self._fnCallback ~= nil then
        self._fnCallback()
      end
      return
    end
    local bUnlock, sLockTip = objActData:IsUnlock()
    if not bUnlock then
      self._bClosing = false
      EventManager.Hit(EventId.OpenMessageBox, sLockTip)
      self:PlayOpenAnim()
      return
    end
    PopUpManager.InterruptPopUp(self._nPopUpIndex)
    PlayerData.Activity:SendActivityDetailMsg()
    local tbConfig = self._tbActGroupConfig
    EventManager.Hit(EventId.ClosePanel, PanelId.ActivityPopUp)
    
    local function openPanel()
      EventManager.Hit(EventId.OpenPanel, tbConfig.PanelId, tbConfig.Id, true)
    end
    
    if tbConfig.TransitionId ~= nil and tbConfig.TransitionId > 0 then
      EventManager.Hit(EventId.SetTransition, tbConfig.TransitionId, openPanel)
    else
      openPanel()
    end
  end, true, true, true)
end

return ActivityXmasSuspect_20105PopUpCtrl
