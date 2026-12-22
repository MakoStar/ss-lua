local BaseCtrl = require("GameCore.UI.BaseCtrl")
local XmasSuspectCtrl = class("XmasSuspectCtrl", BaseCtrl)
local ClientManager = CS.ClientManager.Instance
XmasSuspectCtrl._mapNodeConfig = {
  goBg = {sNodeName = "---Bg---"},
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  btnEntrance_ = {
    nCount = 7,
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
  txtMiniGame = {
    sComponentName = "TMP_Text",
    sLanguageId = "Baking_Cookies"
  },
  imgMiniGameEnd = {},
  txtMiniGameEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Baking_Cookies"
  },
  txtMiniGame_End = {},
  txtMiniGameEndState = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  goMiniGameEnd = {
    sNodeName = "goMiniGameTxtEnd"
  },
  imgMiniGameActivityUnlockTime = {},
  txtMiniGameActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgMiniGameActivityTime = {},
  txtMiniGameActivityTime = {sComponentName = "TMP_Text"},
  txtTask = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Task"
  },
  txtTaskProgress = {sComponentName = "TMP_Text"},
  imgTaskEnd = {},
  bgTaskTxtEnd = {},
  txtTaskEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Task"
  },
  txtTaskProgress_End = {},
  txtTaskEndState = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  txtTaskProgressEnd = {sComponentName = "TMP_Text"},
  imgTaskActivityUnlockTime = {},
  txtTaskActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgTaskActivityTime = {},
  txtTaskActivityTime = {sComponentName = "TMP_Text"},
  txtStory = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Story"
  },
  imgStoryEnd = {},
  bgtxtStory_End = {},
  txtStory_End = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Story"
  },
  goStoryEnd = {},
  txtStoryEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgStoryActivityUnlockTime = {},
  txtStoryActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgStoryActivityTime = {},
  txtStoryActivityTime = {sComponentName = "TMP_Text"},
  txtShop = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Shop"
  },
  imgShopEnd = {},
  bgShopTxtEnd = {},
  txtShopEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Shop"
  },
  txtShop_End = {},
  txtShopEndState = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgShopActivityUnlockTime = {},
  txtShopActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgShopActivityTime = {},
  txtShopActivityTime = {sComponentName = "TMP_Text"},
  txtLevel = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Level"
  },
  imgLevelEnd = {},
  bgLevelTxtEnd = {},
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
  imgLevelActivityTime = {},
  txtLevelActivityTime = {sComponentName = "TMP_Text"},
  txtFateCard = {sComponentName = "TMP_Text"},
  imgFateCardEnd = {},
  goFateCardEnd = {},
  txtFateCardEnd = {sComponentName = "TMP_Text"},
  txtFateCard_End = {},
  txtFateCardEndState = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  dbFateCardEnd = {},
  imgFateCardActivityUnlockTime = {},
  txtFateCardActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgFateCardActivityTime = {},
  txtFateCardActivityTime = {sComponentName = "TMP_Text"},
  txtShow = {
    sComponentName = "TMP_Text",
    sLanguageId = "TravelerDuel_ChallengeTitle"
  },
  imgShowEnd = {},
  bgShowTxt_End = {},
  txtShow_End = {
    sComponentName = "TMP_Text",
    sLanguageId = "TravelerDuel_ChallengeTitle"
  },
  goShowEnd = {},
  txtShowEnd = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_End"
  },
  imgShowLock = {},
  txtLock = {sComponentName = "TMP_Text"},
  imgShowActivityUnlockTime = {},
  txtShowActivityUnlockTime = {sComponentName = "TMP_Text"},
  imgShowActivityTime = {},
  txtShowActivityTime = {sComponentName = "TMP_Text"},
  miniGameRedDot = {},
  redDotEntrance2 = {},
  storyRedDot = {},
  reddotLevel = {},
  reddotFatecard = {},
  reddotShow = {}
}
XmasSuspectCtrl._mapEventConfig = {
  [EventId.ActivityDataChange] = "RefreshPanel",
  [EventId.QuestDataRefresh] = "RefreshPanel"
}
local FuncIndex = AllEnum.ActivityThemeFuncIndex
local ActivityState = {
  NotOpen = 1,
  Open = 2,
  Closed = 3
}
local ENTRANCE_COUNT = 7
local tbEntranceNames = {
  "MiniGame",
  "Task",
  "Story",
  "Shop",
  "Level",
  "FateCard",
  "Show"
}
local tbEndNodes = {
  [FuncIndex.MiniGame] = {
    "imgMiniGameEnd",
    "goMiniGameEnd",
    "txtMiniGame_End",
    "txtMiniGameEnd"
  },
  [FuncIndex.Task] = {
    "imgTaskEnd",
    "bgTaskTxtEnd",
    "txtTaskEnd",
    "txtTaskProgress_End",
    "txtTaskProgressEnd"
  },
  [FuncIndex.Story] = {
    "imgStoryEnd",
    "goStoryEnd",
    "bgtxtStory_End"
  },
  [FuncIndex.Shop] = {
    "imgShopEnd",
    "bgShopTxtEnd",
    "txtShopEnd",
    "txtShop_End"
  },
  [FuncIndex.Level] = {
    "imgLevelEnd",
    "bgLevelTxtEnd",
    "goLevelEnd",
    "txtLevel_End"
  },
  [FuncIndex.FateCard] = {
    "imgFateCardEnd",
    "goFateCardEnd",
    "txtFateCard_End",
    "txtFateCardEnd",
    "dbFateCardEnd"
  },
  [FuncIndex.TrekkerVersus] = {"goShowEnd"}
}
local mapRedDots = {
  [FuncIndex.MiniGame] = {
    sKey = RedDotDefine.Activity_Group_Gingerbread,
    sNode = "miniGameRedDot"
  },
  [FuncIndex.Task] = {
    sKey = RedDotDefine.Activity_Group_Task,
    sNode = "redDotEntrance2"
  },
  [FuncIndex.Story] = {
    sKey = RedDotDefine.Activity_GroupNew_Avg_Group,
    sNode = "storyRedDot"
  },
  [FuncIndex.Level] = {
    sKey = RedDotDefine.ActivityLevel,
    sNode = "reddotLevel"
  },
  [FuncIndex.FateCard] = {
    sKey = RedDotDefine.Activity_Group_PenguinCard_Level,
    sNode = "reddotFatecard",
    fcParam = function(nGroupId)
      return {nGroupId}
    end
  },
  [FuncIndex.TrekkerVersus] = {
    sKey = RedDotDefine.TrekkerVersus,
    sNode = "reddotShow"
  }
}
local mapPanelAnim = {}
local mapOutAnim = {
  [FuncIndex.Story] = "OutLeft",
  [FuncIndex.Level] = "OutRight"
}
local mapBackAnim = {
  [FuncIndex.MiniGame] = "FullLeft",
  [FuncIndex.Story] = "FullLeft",
  [FuncIndex.Shop] = "FullLeft",
  [FuncIndex.Task] = "FullRight",
  [FuncIndex.Level] = "FullRight",
  [FuncIndex.TrekkerVersus] = "FullRight"
}

function XmasSuspectCtrl:Awake()
  local tbParam = self:GetPanelParam()
  self._nActId = type(tbParam) == "table" and tbParam[1] or nil
  self._mapActState = {}
  self._mapRedDotBindings = {}
  self._tbBtnAnimations = {}
  self._bEntered = false
  self._nEnterIndex = nil
end

function XmasSuspectCtrl:FadeIn()
  EventManager.Hit(EventId.SetTransition)
end

function XmasSuspectCtrl:OnEnable()
  self._bActive = true
  self._animRoot = self.gameObject:GetComponent("Animator")
  self:CollectBtnAnimations()
  self:RefreshPanel()
  self:AddTimer(0, 1, "RefreshPanel", true, true, false)
  self:PlayEnterAnim()
end

function XmasSuspectCtrl:OnPreExit()
  self._bActive = false
  self._bRequesting = false
  for nIndex, tbBinding in pairs(self._mapRedDotBindings) do
    RedDotManager.UnRegisterNode(tbBinding.sKey, tbBinding.tbParam, self._mapNode[tbBinding.sNode])
    self._mapRedDotBindings[nIndex] = nil
  end
  self._mapActState = {}
end

function XmasSuspectCtrl:OnDisable()
  self._tbBtnAnimations = {}
end

function XmasSuspectCtrl:CollectBtnAnimations()
  self._tbBtnAnimations = {}
  for nIndex = 1, ENTRANCE_COUNT do
    local goButton = self._mapNode.btnEntrance_[nIndex].gameObject
    self._tbBtnAnimations[nIndex] = {
      animators = goButton:GetComponentsInChildren(typeof(CS.UnityEngine.Animator), true),
      tweens = goButton:GetComponentsInChildren(typeof(CS.DG.Tweening.DOTweenAnimation), true)
    }
  end
end

function XmasSuspectCtrl:SetBtnAnimationsEnabled(nIndex, bEnabled)
  local tbAnimations = self._tbBtnAnimations[nIndex]
  if tbAnimations == nil then
    return
  end
  for i = 0, tbAnimations.animators.Length - 1 do
    local anim = tbAnimations.animators[i]
    if anim.enabled ~= bEnabled then
      anim.enabled = bEnabled
    end
  end
  for i = 0, tbAnimations.tweens.Length - 1 do
    local tween = tbAnimations.tweens[i]
    if tween.enabled ~= bEnabled then
      tween.autoPlay = bEnabled
      tween.enabled = bEnabled
      if bEnabled then
        tween:DOPlay()
      else
        tween:DOPause()
      end
    end
  end
end

function XmasSuspectCtrl:PlayEnterAnim()
  local tbAnim, sBtnAnim
  if self._bEntered then
    tbAnim = mapPanelAnim[mapBackAnim[self._nEnterIndex] or ""]
    sBtnAnim = "btnEntrance_in"
  else
    tbAnim = mapPanelAnim.Pullback
    sBtnAnim = "btnEntrance_Full_in"
  end
  self._bEntered = true
  local nAnimLength = 0.1
  if tbAnim ~= nil and self._animRoot ~= nil then
    self._animRoot:Play(tbAnim.sState, 0, 0)
    nAnimLength = NovaAPI.GetAnimClipLength(self._animRoot, {
      tbAnim.sClip
    })
  end
  EventManager.Hit(EventId.TemporaryBlockInput, nAnimLength)
  for nIndex = 1, ENTRANCE_COUNT do
    local objAnimRoot = self._mapNode.btnEntrance_[nIndex].transform:Find("AnimRoot")
    local anim = objAnimRoot and objAnimRoot:GetComponent("Animator")
    if anim ~= nil and not anim:IsNull() and anim.enabled then
      anim:Play(sBtnAnim)
    end
  end
end

function XmasSuspectCtrl:RefreshPanel()
  self._objActData = PlayerData.Activity:GetActivityGroupDataById(self._nActId)
  if self._objActData == nil then
    return
  end
  local bOpen = self._objActData:CheckActivityGroupOpen()
  self._mapNode.imgRemaineTime:SetActive(bOpen)
  self._mapNode.imgEnd:SetActive(not bOpen)
  if bOpen then
    self:RefreshRemainTime(self._objActData:GetActGroupEndTime(), self._mapNode.txtActivityTime)
  end
  local nOpenMonth, nOpenDay, nEndMonth, nEndDay, nOpenYear, nEndYear = self._objActData:GetActGroupDate()
  NovaAPI.SetTMPText(self._mapNode.txtActivityDate, string.format("%s/%s/%s ~ %s/%s/%s", nOpenYear, nOpenMonth, nOpenDay, nEndYear, nEndMonth, nEndDay))
  local bGroupStarted = bOpen and ClientManager.serverTimeStamp >= self._objActData.nOpenTime
  for nIndex = 1, ENTRANCE_COUNT do
    local tbActivity = self._objActData:GetActivityDataByIndex(nIndex)
    self._mapNode.btnEntrance_[nIndex].gameObject:SetActive(tbActivity ~= nil)
    local bEntranceOpen = false
    if tbActivity ~= nil then
      bEntranceOpen = self:RefreshEntrance(nIndex, tbEntranceNames[nIndex], tbActivity)
    else
      self._mapActState[nIndex] = nil
      self:RefreshRedDot(nIndex, nil, ActivityState.Closed)
    end
    self:SetBtnAnimationsEnabled(nIndex, bGroupStarted and bEntranceOpen)
  end
end

function XmasSuspectCtrl:RefreshEntrance(nIndex, sName, tbActivity)
  local tbConfig = ConfigTable.GetData("Activity", tbActivity.ActivityId)
  if tbConfig == nil then
    return false
  end
  local nState, bShowCountDown, nOpenTime, nEndTime = self._objActData:GetActivityEntranceTimerData(tbActivity.ActivityId)
  local nPreviousState = self._mapActState[nIndex]
  self._mapActState[nIndex] = nState
  local bLevelLock = false
  if nIndex == FuncIndex.TrekkerVersus then
    bLevelLock = self:RefreshShowLock(tbConfig, nState)
  end
  local bNotOpen = nState == ActivityState.NotOpen and not bLevelLock
  local bShowTime = nState == ActivityState.Open and bShowCountDown and not bLevelLock
  self._mapNode["img" .. sName .. "ActivityUnlockTime"]:SetActive(bNotOpen)
  self._mapNode["img" .. sName .. "ActivityTime"]:SetActive(bShowTime)
  if bNotOpen and nOpenTime ~= nil then
    NovaAPI.SetTMPText(self._mapNode["txt" .. sName .. "ActivityUnlockTime"], self:RefreshRemainOpenTime(nOpenTime))
  elseif bShowTime and nEndTime ~= nil then
    self:RefreshRemainTime(nEndTime, self._mapNode["txt" .. sName .. "ActivityTime"])
  end
  for _, sNode in ipairs(tbEndNodes[nIndex]) do
    self._mapNode[sNode].gameObject:SetActive(nState == ActivityState.Closed)
  end
  if nIndex == FuncIndex.Task then
    local objTaskData = PlayerData.Activity:GetActivityDataById(tbActivity.ActivityId)
    local nDone, nTotal = 0, 0
    if objTaskData ~= nil then
      nDone, nTotal = objTaskData:CalcTotalProgress()
    end
    local sProgress = string.format("%d/%d", nDone, nTotal)
    NovaAPI.SetTMPText(self._mapNode.txtTaskProgress, sProgress)
    NovaAPI.SetTMPText(self._mapNode.txtTaskProgressEnd, sProgress)
  end
  if nState == ActivityState.Closed and nPreviousState ~= nil and nPreviousState ~= ActivityState.Closed then
    self:RefreshDataRedDot(nIndex, tbActivity.ActivityId)
  end
  local nEntranceState = bLevelLock and ActivityState.NotOpen or nState
  self:RefreshRedDot(nIndex, tbActivity, nEntranceState)
  if nPreviousState == ActivityState.NotOpen and nState == ActivityState.Open then
    self:RequestActivityData()
  end
  return nEntranceState == ActivityState.Open
end

function XmasSuspectCtrl:RefreshShowLock(tbConfig, nState)
  local nNeedWorldLevel = tonumber(tbConfig.LimitParam) or 0
  local bLevelLock = nNeedWorldLevel > PlayerData.Base:GetWorldClass()
  local bGray = nState == ActivityState.Closed or bLevelLock
  self._mapNode.imgShowEnd:SetActive(bGray)
  self._mapNode.bgShowTxt_End:SetActive(bGray)
  self._mapNode.txtShowEnd.gameObject:SetActive(bGray)
  self._mapNode.txtShow.gameObject:SetActive(not bGray)
  self._mapNode.imgShowLock:SetActive(bLevelLock and nState ~= ActivityState.Closed)
  NovaAPI.SetTMPText(self._mapNode.txtLock, orderedFormat(ConfigTable.GetUIText("ActivityEnter_Lock") or "", nNeedWorldLevel))
  return bLevelLock
end

function XmasSuspectCtrl:RefreshDataRedDot(nIndex, nActivityId)
  local objActIns = PlayerData.Activity:GetActivityDataById(nActivityId)
  if objActIns == nil then
    return
  end
  if nIndex == FuncIndex.MiniGame and objActIns.RefreshQuestReddot ~= nil then
    objActIns:RefreshQuestReddot()
  elseif nIndex == FuncIndex.Task and objActIns.RefreshTaskRedDot ~= nil then
    objActIns:RefreshTaskRedDot()
  elseif nIndex == FuncIndex.Level and objActIns.ChangeAllRedHot ~= nil then
    objActIns:ChangeAllRedHot()
  end
end

function XmasSuspectCtrl:RefreshRedDot(nIndex, tbActivity, nState)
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
      local tbParam
      if tbConfig.fcParam ~= nil then
        tbParam = tbConfig.fcParam(self._nActId, tbActivity.ActivityId)
      else
        tbParam = {
          self._nActId,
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

function XmasSuspectCtrl:RequestActivityData()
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

function XmasSuspectCtrl:OnBtn_ClickActivityEntrance(objButton, nIndex)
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
  self._nEnterIndex = nIndex
  
  local function OpenEntrance()
    self._objActData:OpenActivityEntrance(tbActivity.ActivityId, tbActivity.PanelId)
  end
  
  local tbOutAnim = mapPanelAnim[mapOutAnim[nIndex] or ""]
  if tbOutAnim ~= nil and self._animRoot ~= nil then
    self._animRoot:Play(tbOutAnim.sState, 0, 0)
    EventManager.Hit(EventId.TemporaryBlockInput, NovaAPI.GetAnimClipLength(self._animRoot, {
      tbOutAnim.sClip
    }))
    self:SetAnimationCallback(self._animRoot, OpenEntrance)
  else
    OpenEntrance()
  end
end

function XmasSuspectCtrl:RefreshRemainTime(nEndTime, objText)
  local nCurTime = ClientManager.serverTimeStamp
  local nRemainTime = math.max(0, nEndTime - nCurTime)
  local sTimeStr = ""
  if nRemainTime <= 60 then
    local nSecond = math.floor(nRemainTime)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Sec") or "", nSecond)
  elseif nRemainTime <= 3600 then
    local nMinute = math.floor(nRemainTime / 60)
    local nSecond = math.floor(nRemainTime - nMinute * 60)
    if nSecond == 0 then
      nMinute = nMinute - 1
      nSecond = 60
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Min") or "", nMinute, nSecond)
  elseif nRemainTime <= 86400 then
    local nHour = math.floor(nRemainTime / 3600)
    local nMinute = math.floor((nRemainTime - nHour * 3600) / 60)
    if nMinute == 0 then
      nHour = nHour - 1
      nMinute = 60
    end
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Hour") or "", nHour, nMinute)
  else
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

function XmasSuspectCtrl:RefreshRemainOpenTime(nOpenTime)
  local nCurTime = ClientManager.serverTimeStamp
  local nRemainTime = math.max(0, nOpenTime - nCurTime)
  local sTimeStr = ""
  if nRemainTime <= 60 then
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time_Sec") or "", math.floor(nRemainTime))
  elseif nRemainTime <= 3600 then
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time_Min") or "", math.floor(nRemainTime / 60))
  elseif nRemainTime <= 86400 then
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time") or "", math.floor(nRemainTime / 3600))
  else
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Open_Time_Day") or "", math.floor(nRemainTime / 86400))
  end
  return sTimeStr
end

return XmasSuspectCtrl
