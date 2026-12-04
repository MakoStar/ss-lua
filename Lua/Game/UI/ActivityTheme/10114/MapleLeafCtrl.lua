local BaseCtrl = require("GameCore.UI.BaseCtrl")
local MapleLeafCtrl = class("MapleLeafCtrl", BaseCtrl)
local ClientManager = CS.ClientManager.Instance
MapleLeafCtrl._mapNodeConfig = {
  goBg = {sNodeName = "---Bg---"},
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  btnEntrance_ = {
    nCount = 5,
    sComponentName = "UIButton",
    callback = "OnBtn_ClickActivityEntrance"
  },
  imgRemaineTime = {},
  txtActivityTime = {sComponentName = "TMP_Text"},
  txtActivityDate = {sComponentName = "TMP_Text"},
  imgEnd = {},
  txtActivityEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  txtMiniGame = {sComponentName = "TMP_Text"},
  imgMiniGameEnd = {},
  dbMiniGameEnd = {},
  txtMiniGameEnd = {sComponentName = "TMP_Text"},
  txtMiniGame_End = {},
  txtMiniGameEndState = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgMiniGameActivityUnlockTime = {},
  txtMiniGameActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgMiniGameActivityTime = {},
  txtMiniGameActivityTime = {sComponentName = "TMP_Text"},
  goMiniGameEnd = {},
  txtTask = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Task"
  },
  txtTaskProgress = {sComponentName = "TMP_Text"},
  imgTaskActivityTime = {},
  txtTaskActivityTime = {sComponentName = "TMP_Text"},
  dbTaskEnd = {},
  txtTaskEndState = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgTaskEnd = {},
  txtTaskEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Task"
  },
  txtTaskProgress_End = {},
  imgTaskActivityUnlockTime = {},
  txtTaskActivityUnlockTime = {sComponentName = "TMP_Text"},
  txtTaskProgressEnd = {sComponentName = "TMP_Text"},
  txtStory1 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Story"
  },
  txtStory1_End = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Story"
  },
  txtStory2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Story"
  },
  txtStory2_End = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Story"
  },
  goStoryEnd = {},
  txtStoryEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgStoryActivityTime = {},
  txtStoryActivityTime = {sComponentName = "TMP_Text"},
  imgStoryActivityUnlockTime = {},
  txtStoryActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgStoryEnd = {},
  imgStoryTxtEnd = {},
  txtShopEndState = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  txtShop = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Shop"
  },
  imgShopActivityTime = {},
  txtShopActivityTime = {sComponentName = "TMP_Text"},
  imgShopActivityUnlockTime = {},
  txtShopActivityUnlockTime = {sComponentName = "TMP_Text"},
  txtShopEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Shop"
  },
  imgShopTxtEnd = {},
  imgShopEnd = {},
  txtShop_End = {},
  dbShopEnd = {},
  txtLevel = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Level"
  },
  txtLevel_End = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Level"
  },
  goLevelEnd = {},
  txtLevelEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgLevelActivityUnlockTime = {},
  txtLevelActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgLevelEnd = {},
  imgLevelTxtEnd = {},
  imgLevelActivityTime = {},
  txtLevelActivityTime = {sComponentName = "TMP_Text"},
  miniGameRedDot = {},
  shopRedDot = {},
  redDotEntrance2 = {},
  storyRedDot = {},
  reddotLevel = {}
}
MapleLeafCtrl._mapEventConfig = {
  [EventId.ActivityDataChange] = "RefreshPanel",
  [EventId.QuestDataRefresh] = "RefreshPanel"
}
local ActivityState = {
  NotOpen = 1,
  Open = 2,
  Closed = 3
}
local tbEntranceNames = {
  "MiniGame",
  "Task",
  "Story",
  "Shop",
  "Level"
}
local tbEndNodes = {
  {
    "imgMiniGameEnd",
    "dbMiniGameEnd",
    "txtMiniGame_End",
    "txtMiniGameEnd",
    "goMiniGameEnd"
  },
  {
    "txtTaskProgress_End",
    "imgTaskEnd",
    "dbTaskEnd",
    "txtTaskEnd"
  },
  {
    "imgStoryEnd",
    "goStoryEnd",
    "txtStory1_End",
    "txtStory2_End",
    "imgStoryTxtEnd"
  },
  {
    "txtShopEnd",
    "dbShopEnd",
    "imgShopEnd",
    "txtShop_End",
    "imgShopTxtEnd"
  },
  {
    "imgLevelEnd",
    "goLevelEnd",
    "txtLevel_End",
    "imgLevelTxtEnd"
  }
}
local mapRedDots = {
  [AllEnum.ActivityThemeFuncIndex.MiniGame] = {
    sKey = RedDotDefine.Activity_Tab,
    sNode = "miniGameRedDot"
  },
  [AllEnum.ActivityThemeFuncIndex.Task] = {
    sKey = RedDotDefine.Activity_Group_Task,
    sNode = "redDotEntrance2"
  },
  [AllEnum.ActivityThemeFuncIndex.Story] = {
    sKey = RedDotDefine.Activity_GroupNew_Avg_Group,
    sNode = "storyRedDot"
  },
  [AllEnum.ActivityThemeFuncIndex.Level] = {
    sKey = RedDotDefine.ActivityLevel,
    sNode = "reddotLevel"
  }
}

function MapleLeafCtrl:Awake()
  local tbParam = self:GetPanelParam()
  self._nActId = type(tbParam) == "table" and tbParam[1] or nil
  self._mapActState = {}
  self._mapRedDotBindings = {}
end

function MapleLeafCtrl:OnEnable()
  self._bActive = true
  self:RefreshPanel()
  self:AddTimer(0, 1, "RefreshPanel", true, true, false)
  local objAnimator = self.gameObject:GetComponent("Animator")
  if objAnimator ~= nil then
    local sAnimName = self._bEntered and "MapleLeafPanel_Pullback" or "MapleLeafPanel_Full"
    objAnimator:Play(sAnimName, 0, 0)
    EventManager.Hit(EventId.TemporaryBlockInput, NovaAPI.GetAnimClipLength(objAnimator, {sAnimName}))
  end
  self._bEntered = true
end

function MapleLeafCtrl:FadeIn()
  EventManager.Hit(EventId.SetTransition)
end

function MapleLeafCtrl:OnPreExit()
  self._bActive = false
  self._bRequesting = false
  for nIndex, tbBinding in pairs(self._mapRedDotBindings) do
    RedDotManager.UnRegisterNode(tbBinding.sKey, tbBinding.tbParam, self._mapNode[tbBinding.sNode])
    self._mapRedDotBindings[nIndex] = nil
  end
  self._mapActState = {}
end

function MapleLeafCtrl:RefreshPanel()
  self._objActData = PlayerData.Activity:GetActivityGroupDataById(self._nActId)
  if self._objActData == nil then
    return
  end
  local bOpen = self._objActData:CheckActivityGroupOpen()
  self._mapNode.imgRemaineTime:SetActive(bOpen)
  self._mapNode.imgEnd:SetActive(not bOpen)
  self:RefreshRemainTime(self._objActData:GetActGroupEndTime(), self._mapNode.txtActivityTime)
  local nOpenMonth, nOpenDay, nEndMonth, nEndDay, nOpenYear, nEndYear = self._objActData:GetActGroupDate()
  NovaAPI.SetTMPText(self._mapNode.txtActivityDate, string.format("%s/%s/%s ~ %s/%s/%s", nOpenYear, nOpenMonth, nOpenDay, nEndYear, nEndMonth, nEndDay))
  self._mapNode.shopRedDot:SetActive(false)
  for nIndex, sName in ipairs(tbEntranceNames) do
    local tbActivity = self._objActData:GetActivityDataByIndex(nIndex)
    self._mapNode.btnEntrance_[nIndex].gameObject:SetActive(tbActivity ~= nil)
    if tbActivity ~= nil then
      self:RefreshEntrance(nIndex, sName, tbActivity)
    else
      self:RefreshEntranceAnimator(nIndex, false)
      self:RefreshRedDot(nIndex, nil, ActivityState.Closed)
    end
  end
end

function MapleLeafCtrl:RefreshEntranceAnimator(nIndex, bActive)
  local objButton = self._mapNode.btnEntrance_[nIndex]
  if objButton == nil then
    return
  end
  local objAnimRoot = objButton.transform:Find("AnimRoot")
  if objAnimRoot == nil then
    return
  end
  local objAnimator = objAnimRoot:GetComponent("Animator")
  if objAnimator == nil then
    return
  end
  if bActive then
    objAnimator.enabled = true
  else
    objAnimator:Rebind()
    objAnimator:Update(0)
    objAnimator.enabled = false
  end
end

function MapleLeafCtrl:RefreshEntrance(nIndex, sName, tbActivity)
  if nIndex == AllEnum.ActivityThemeFuncIndex.MiniGame then
    local tbConfig = ConfigTable.GetData("Activity", tbActivity.ActivityId)
    if tbConfig ~= nil then
      NovaAPI.SetTMPText(self._mapNode.txtMiniGame, tbConfig.Name)
      NovaAPI.SetTMPText(self._mapNode.txtMiniGameEnd, tbConfig.Name)
    end
  end
  local nState, bShowCountDown, nOpenTime, nEndTime = self._objActData:GetActivityEntranceTimerData(tbActivity.ActivityId)
  local nPreviousState = self._mapActState[nIndex]
  self._mapActState[nIndex] = nState
  self:RefreshEntranceAnimator(nIndex, nState == ActivityState.Open)
  self._mapNode["img" .. sName .. "ActivityUnlockTime"]:SetActive(nState == ActivityState.NotOpen)
  self._mapNode["img" .. sName .. "ActivityTime"]:SetActive(nState == ActivityState.Open and bShowCountDown)
  if nState == ActivityState.NotOpen and nOpenTime ~= nil then
    NovaAPI.SetTMPText(self._mapNode["txt" .. sName .. "ActivityUnlockTime"], self:RefreshRemainOpenTime(nOpenTime))
  elseif nState == ActivityState.Open and bShowCountDown and nEndTime ~= nil then
    self:RefreshRemainTime(nEndTime, self._mapNode["txt" .. sName .. "ActivityTime"])
  end
  for _, sNode in ipairs(tbEndNodes[nIndex]) do
    self._mapNode[sNode].gameObject:SetActive(nState == ActivityState.Closed)
  end
  if nIndex == AllEnum.ActivityThemeFuncIndex.Task then
    local objTaskData = PlayerData.Activity:GetActivityDataById(tbActivity.ActivityId)
    local nDone, nTotal = 0, 0
    if objTaskData ~= nil then
      nDone, nTotal = objTaskData:CalcTotalProgress()
    end
    local sProgress = string.format("%d/%d", nDone, nTotal)
    NovaAPI.SetTMPText(self._mapNode.txtTaskProgress, sProgress)
    NovaAPI.SetTMPText(self._mapNode.txtTaskProgressEnd, sProgress)
  end
  self:RefreshRedDot(nIndex, tbActivity, nState)
  if nPreviousState == ActivityState.NotOpen and nState == ActivityState.Open then
    self:RequestActivityData()
  end
end

function MapleLeafCtrl:RefreshRedDot(nIndex, tbActivity, nState)
  local tbConfig = mapRedDots[nIndex]
  if tbConfig == nil then
    return
  end
  local tbBinding = self._mapRedDotBindings[nIndex]
  if tbBinding ~= nil and (tbActivity == nil or tbBinding.nActivityId ~= tbActivity.ActivityId or nState ~= ActivityState.Open) then
    RedDotManager.UnRegisterNode(tbBinding.sKey, tbBinding.tbParam, self._mapNode[tbBinding.sNode])
    self._mapRedDotBindings[nIndex] = nil
    tbBinding = nil
  end
  if tbActivity ~= nil and nState == ActivityState.Open then
    if tbBinding == nil then
      local tbParam = {
        self._nActId,
        tbActivity.ActivityId
      }
      if nIndex == AllEnum.ActivityThemeFuncIndex.MiniGame then
        tbParam = {
          tbActivity.ActivityId
        }
      end
      RedDotManager.RegisterNode(tbConfig.sKey, tbParam, self._mapNode[tbConfig.sNode])
      self._mapRedDotBindings[nIndex] = {
        sKey = tbConfig.sKey,
        sNode = tbConfig.sNode,
        tbParam = tbParam,
        nActivityId = tbActivity.ActivityId
      }
    end
  else
    self._mapNode[tbConfig.sNode]:SetActive(false)
  end
end

function MapleLeafCtrl:RequestActivityData()
  if self._bRequesting then
    return
  end
  self._bRequesting = true
  self:AddTimer(1, 3, function()
    self._bRequesting = false
  end, true, true, false)
  HttpNetHandler.SendMsg(NetMsgId.Id.activity_detail_req, {}, nil, function()
    if self._bActive then
      self._bRequesting = false
      self:RefreshPanel()
    end
  end)
end

function MapleLeafCtrl:OnBtn_ClickActivityEntrance(objButton, nIndex)
  if self._objActData == nil then
    return
  end
  local tbActivity = self._objActData:GetActivityDataByIndex(nIndex)
  if tbActivity == nil then
    return
  end
  local bCanOpen, _, _, bNeedRequest = self._objActData:CheckActivityEntranceOpen(tbActivity.ActivityId, tbActivity.PanelId, true, self._bRequesting)
  if bNeedRequest then
    self:RequestActivityData()
  end
  if not bCanOpen then
    return
  end
  local tbPanelDefine = require("GameCore.UI.PanelDefine")
  if tbActivity.PanelId == nil or tbPanelDefine[tbActivity.PanelId] == nil then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Activity_Not_Open"))
    return
  end
  self._objActData:OpenActivityEntrance(tbActivity.ActivityId, tbActivity.PanelId)
end

function MapleLeafCtrl:RefreshRemainTime(nEndTime, objText)
  local nCurTime = ClientManager.serverTimeStamp
  local nRemainTime = math.max(0, nEndTime - nCurTime)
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
  NovaAPI.SetTMPText(objText, sTimeStr)
  return nRemainTime
end

function MapleLeafCtrl:RefreshRemainOpenTime(nOpenTime)
  local nCurTime = ClientManager.serverTimeStamp
  local nRemainTime = math.max(0, nOpenTime - nCurTime)
  local sTimeStr = ""
  if nRemainTime <= 60 then
    local nSecond = math.floor(nRemainTime)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time_Sec") or "", nSecond)
  elseif 60 < nRemainTime and nRemainTime <= 3600 then
    local nMinute = math.floor(nRemainTime / 60)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time_Min") or "", nMinute)
  elseif 3600 < nRemainTime and nRemainTime <= 86400 then
    local nHour = math.floor(nRemainTime / 3600)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time") or "", nHour)
  elseif 86400 < nRemainTime then
    local nDay = math.floor(nRemainTime / 86400)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time_Day") or "", nDay)
  end
  return sTimeStr
end

return MapleLeafCtrl
