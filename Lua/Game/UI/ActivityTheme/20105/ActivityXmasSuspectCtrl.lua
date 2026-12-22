local BaseCtrl = require("GameCore.UI.BaseCtrl")
local ActivityXmasSuspectCtrl = class("ActivityXmasSuspectCtrl", BaseCtrl)
local TimerManager = require("GameCore.Timer.TimerManager")
local ClientManager = CS.ClientManager.Instance
ActivityXmasSuspectCtrl._mapNodeConfig = {
  btnGo = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Go"
  },
  txtTime = {sComponentName = "TMP_Text"},
  svReward = {
    sNodeName = "PreviewUpgradeMaterial",
    sComponentName = "LoopScrollView"
  },
  txtAdvanceMat = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Reward"
  },
  txtDate = {sComponentName = "TMP_Text"},
  imgLock = {},
  txtLock = {sComponentName = "TMP_Text"},
  imgEnd = {},
  txtActivityEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgRemaineTime = {},
  txtBtnGo = {
    sComponentName = "TMP_Text",
    sLanguageId = "TowerDef_EnterActivity"
  },
  txtBtnActDetail = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Btn_Detail"
  },
  btnActDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Detail"
  }
}

function ActivityXmasSuspectCtrl:Awake()
  self._mapGridCtrl = {}
end

function ActivityXmasSuspectCtrl:OnPreExit()
  self._objRemainTimer = nil
  self:UnbindCtrl()
end

function ActivityXmasSuspectCtrl:InitActData(objActData)
  self._objActData = objActData
  self:RefreshLockState()
  self:RefreshDate()
  self:RefreshTimeout()
  self:RefreshReward()
  if self._objRemainTimer ~= nil then
    TimerManager.Remove(self._objRemainTimer)
  end
  self._objRemainTimer = self:AddTimer(0, 1, "RefreshTimeout", true, true, false)
end

function ActivityXmasSuspectCtrl:UnInit()
  if self._objRemainTimer ~= nil then
    TimerManager.Remove(self._objRemainTimer)
    self._objRemainTimer = nil
  end
  self:UnbindCtrl()
end

function ActivityXmasSuspectCtrl:UnbindCtrl()
  for nInstanceId, objCtrl in pairs(self._mapGridCtrl) do
    self:UnbindCtrlByNode(objCtrl)
    self._mapGridCtrl[nInstanceId] = nil
  end
  self._mapGridCtrl = {}
end

function ActivityXmasSuspectCtrl:RefreshLockState()
  local bUnlock, sLockTip = self._objActData:IsUnlock()
  self._mapNode.imgLock.gameObject:SetActive(not bUnlock)
  self._mapNode.btnGo.gameObject:SetActive(bUnlock)
  if not bUnlock then
    NovaAPI.SetTMPText(self._mapNode.txtLock, sLockTip)
  end
end

function ActivityXmasSuspectCtrl:RefreshTimeout()
  local nEndTime = self._objActData:GetActGroupEndTime()
  local nCurTime = ClientManager.serverTimeStamp
  local nRemainTime = nEndTime - nCurTime
  self._mapNode.imgRemaineTime:SetActive(0 < nRemainTime)
  self._mapNode.imgEnd:SetActive(nRemainTime <= 0)
  if nRemainTime <= 0 and self._objRemainTimer ~= nil then
    TimerManager.Remove(self._objRemainTimer)
    self._objRemainTimer = nil
    return
  end
  nRemainTime = math.max(0, nRemainTime)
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

function ActivityXmasSuspectCtrl:RefreshDate()
  local nOpenMonth, nOpenDay, nEndMonth, nEndDay, nOpenYear, nEndYear = self._objActData:GetActGroupDate()
  local sOpenDay = string.format("%d", nOpenDay)
  local sEndDay = string.format("%d", nEndDay)
  local sDate = string.format("%s/%s/%s ~ %s/%s/%s", nOpenYear, nOpenMonth, sOpenDay, nEndYear, nEndMonth, sEndDay)
  NovaAPI.SetTMPText(self._mapNode.txtDate, sDate)
end

function ActivityXmasSuspectCtrl:RefreshReward()
  local tbActGroupConfig = self._objActData:GetActGroupCfgData()
  local tbRewards = tbActGroupConfig.RewardsShow
  for nInstanceId, objCtrl in pairs(self._mapGridCtrl) do
    self:UnbindCtrlByNode(objCtrl)
    self._mapGridCtrl[nInstanceId] = nil
  end
  self._mapNode.svReward:Init(#tbRewards, self, self.RefreshRewardGridItem, self.BtnRewardGridClick)
end

function ActivityXmasSuspectCtrl:RefreshRewardGridItem(goItem, nIndex)
  local tbActGroupConfig = self._objActData:GetActGroupCfgData()
  local tbRewards = tbActGroupConfig.RewardsShow
  local nRewardId = tbRewards[nIndex + 1]
  local nInstanceId = goItem:GetInstanceID()
  if not self._mapGridCtrl[nInstanceId] then
    self._mapGridCtrl[nInstanceId] = self:BindCtrlByNode(goItem, "Game.UI.TemplateEx.TemplateItemCtrl")
  end
  self._mapGridCtrl[nInstanceId]:SetItem(nRewardId)
end

function ActivityXmasSuspectCtrl:BtnRewardGridClick(goItem, nGridIndex)
  local nIndex = nGridIndex + 1
  local tbActGroupConfig = self._objActData:GetActGroupCfgData()
  local tbRewards = tbActGroupConfig.RewardsShow
  local trItem = goItem.transform:Find("AnimRoot/item")
  UTILS.ClickItemGridWithTips(tbRewards[nIndex], trItem.transform, true, true, false)
end

function ActivityXmasSuspectCtrl:OnBtnClick_Go()
  local bUnlock, sLockTip = self._objActData:IsUnlock()
  if not bUnlock then
    EventManager.Hit(EventId.OpenMessageBox, sLockTip)
    return
  end
  if not self._objActData:CheckActivityGroupOpen() then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Activity_End_Notice"))
    return
  end
  PlayerData.Activity:SendActivityDetailMsg()
  local tbActGroupConfig = self._objActData:GetActGroupCfgData()
  if tbActGroupConfig ~= nil and tbActGroupConfig ~= nil and tbActGroupConfig.PanelId ~= nil and tbActGroupConfig.PanelId > 0 then
    if tbActGroupConfig.TransitionId ~= nil and 0 < tbActGroupConfig.TransitionId then
      local function callback()
        EventManager.Hit(EventId.OpenPanel, tbActGroupConfig.PanelId, tbActGroupConfig.Id, true)
      end
      
      EventManager.Hit(EventId.SetTransition, tbActGroupConfig.TransitionId, callback)
    else
      EventManager.Hit(EventId.OpenPanel, tbActGroupConfig.PanelId, tbActGroupConfig.Id, true)
    end
  end
end

function ActivityXmasSuspectCtrl:OnBtnClick_Detail()
  local tbActGroupConfig = self._objActData:GetActGroupCfgData()
  if tbActGroupConfig == nil then
    return
  end
  local tbMessage = {
    nType = AllEnum.MessageBox.Desc,
    sContent = tbActGroupConfig.DesText,
    sTitle = ConfigTable.GetUIText("Activity_Btn_Detail")
  }
  EventManager.Hit(EventId.OpenMessageBox, tbMessage)
end

function ActivityXmasSuspectCtrl:ClearActivity()
  self:UnInit()
end

return ActivityXmasSuspectCtrl
